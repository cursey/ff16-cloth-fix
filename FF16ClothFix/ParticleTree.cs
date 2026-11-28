using FF16ClothFix.Bonamik;

namespace FF16ClothFix;

/// <summary>
/// Which chain each particle belongs to: the solver's particles hang in trees from root particles,
/// whose animated pose follows the body part the cloth is attached to.
/// </summary>
public static unsafe class ParticleTree
{
    /// <summary>
    /// For every particle, the index of the root of its chain, or -1 when it isn't reached from a root.
    /// Links that don't point at a particle of this solver are ignored.
    /// </summary>
    public static int[] FindChainRoots(BonamikSolver* solver)
    {
        var particles = solver->Particles;
        var roots = new int[particles.Length];
        roots.AsSpan().Fill(-1);

        var pending = new Stack<int>();
        foreach (var root in solver->RootIndices)
        {
            if (root >= particles.Length || roots[root] >= 0)
                continue;

            roots[root] = (int)root;
            pending.Push((int)root);
            while (pending.TryPop(out var parent))
            {
                ref readonly var particle = ref particles[parent];
                var childCount = Math.Min(particle.ChildCount, (uint)BonamikParticle.MaxChildren);
                for (var c = 0; c < childCount; c++)
                {
                    var child = IndexOf(solver, particle.ChildLinks[c]);
                    if (child < 0 || roots[child] >= 0)
                        continue;

                    roots[child] = (int)root;
                    pending.Push(child);
                }
            }
        }

        return roots;
    }

    /// <summary>The index of the particle a child link points at, or -1.</summary>
    private static int IndexOf(BonamikSolver* solver, ulong link)
    {
        if (link == 0)
            return -1;

        var child = *(BonamikParticle**)(link + 8);
        var offset = (byte*)child - (byte*)solver->ParticleArray;
        var stride = sizeof(BonamikParticle);
        if (child is null || offset < 0 || offset % stride != 0)
            return -1;

        var index = offset / stride;
        return index < solver->ParticleCount ? (int)index : -1;
    }
}

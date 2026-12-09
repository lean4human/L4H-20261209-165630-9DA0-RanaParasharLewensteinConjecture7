-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Divergence.CoherenceL1RelativeEntropyBound

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, ranaIsState, ranaRelativeEntropyCoherence,
    ranaVonNeumann2, ranaL1Coherence, D5.S3.Divergence.CoherenceL1RelativeEntropyBound.claim,
    D5.S3.Divergence.CoherenceL1RelativeEntropyBound.IsState, D5.S3.Divergence.CoherenceL1RelativeEntropyBound.coherenceRel,
    D5.S3.Divergence.CoherenceL1RelativeEntropyBound.vonNeumann2,
    D5.S3.Quantum.Information.CorrelatedCoherenceMonogamyRefutation.l1Coherence,
    ite_not]
    using D5.S3.Divergence.CoherenceL1RelativeEntropyBound.result

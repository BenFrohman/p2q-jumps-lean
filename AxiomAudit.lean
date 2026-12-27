/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

-- Axiom audit: prints the axioms of every theorem/lemma in the project.
-- CI fails unless each depends only on propext, Classical.choice, Quot.sound (or none).
import P2qJumps
import P2qJumps.LeadingForm
import P2qJumps.Statement
import P2qJumps.ClosedShapes
import P2qJumps.Q_neg_positivity
import P2qJumps.Semantics
import P2qJumps.Semantics2
import P2qJumps.SemanticsH2K
import Curve3936b1.ArithmeticCore
import Curve3936b1.FiniteExclusion
import P2qJumps.Curve3936Torsion
import P2qJumps.Curve3936DupHeight
import P2qJumps.Curve3936Box
import P2qJumps.Curve3936TorsionTrivial

/-!
# AxiomAudit

Machine-checked Lean 4 module.
-/

#print axioms P2qJumps.g_ge_six
#print axioms P2qJumps.g_sub_six_eq
#print axioms P2qJumps.quad_sos
#print axioms P2qJumps.theorem28_from_paper
#print axioms P2qJumps.discriminant_ratio_bound
#print axioms P2qJumps.theorem28_discriminant
#print axioms P2qJumps.theorem28_holds
#print axioms P2qJumps.H_positive_on_region
#print axioms P2qJumps.theorem28_jumps_hypothesis_needed

-- v1.4: shape reductions, kernel certificates, main results, semantics lock
#print axioms P2qJumps.sigma_one_prime'
#print axioms P2qJumps.sigma_one_prime_sq
#print axioms P2qJumps.sigma_one_prime_cube
#print axioms P2qJumps.totient_sigma_p2q
#print axioms P2qJumps.totient_sigma_r2st
#print axioms P2qJumps.totient_sigma_r3s
#print axioms P2qJumps.jumps_p2q_int
#print axioms P2qJumps.p_ge_five_of_dvd
#print axioms P2qJumps.prime_ge_five_not_dvd
#print axioms P2qJumps.discriminant_identity
#print axioms P2qJumps.H_line_p4
#print axioms P2qJumps.A_pos_of_gt
#print axioms P2qJumps.Q_pos_of_gt
#print axioms P2qJumps.A_pos_line_p2
#print axioms P2qJumps.r2st_linear
#print axioms P2qJumps.r2st_disc
#print axioms P2qJumps.r2st_reduction
#print axioms P2qJumps.r3s_reduction
#print axioms P2qJumps.Cert.allBelow_spec
#print axioms P2qJumps.Cert.notSquareB_spec
#print axioms P2qJumps.Cert.notSquareB_spec_int
#print axioms P2qJumps.Cert.F8nat_cast
#print axioms P2qJumps.Cert.lineCheck_sound
#print axioms P2qJumps.Cert.strip_zero
#print axioms P2qJumps.Cert.strip_succ
#print axioms P2qJumps.Cert.strip_spec
#print axioms P2qJumps.Cert.Lnat_cast
#print axioms P2qJumps.Cert.primeFilter_of_prime
#print axioms P2qJumps.Cert.stripB_sound
#print axioms P2qJumps.Cert.stripCheck_sound
#print axioms P2qJumps.Cert.sigAux_eq
#print axioms P2qJumps.Cert.sigLoop_eq
#print axioms P2qJumps.Cert.pairCheck_sound
#print axioms P2qJumps.Cert.pairChunk_sound
#print axioms P2qJumps.Cert.Covered.trans
#print axioms P2qJumps.Cert.Covered.of_not_prime
#print axioms P2qJumps.Cert.Covered.mono
#print axioms P2qJumps.Cert.gstrip_succ
#print axioms P2qJumps.Cert.gstrip_spec
#print axioms P2qJumps.Cert.gstripB_sound
#print axioms P2qJumps.Cert.gstripLoop_succ
#print axioms P2qJumps.Cert.gstripLoop_sound
#print axioms P2qJumps.Cert.sigSAux_eq
#print axioms P2qJumps.Cert.sigSAux_eq_sigma
#print axioms P2qJumps.Cert.sigFast_eq
#print axioms P2qJumps.Cert.pairFastChunk_sound
#print axioms P2qJumps.Cert.cert_line
#print axioms P2qJumps.Cert.cert_strip_0
#print axioms P2qJumps.Cert.cert_strip_1
#print axioms P2qJumps.Cert.cert_strip_2
#print axioms P2qJumps.Cert.cert_strip_3
#print axioms P2qJumps.Cert.cert_strip_4
#print axioms P2qJumps.Cert.cert_strip_5
#print axioms P2qJumps.Cert.cert_strip_6
#print axioms P2qJumps.Cert.cert_strip_7
#print axioms P2qJumps.Cert.strip_le_10000
#print axioms P2qJumps.Cert.cert_pair_2
#print axioms P2qJumps.Cert.cert_pair_3
#print axioms P2qJumps.Cert.cert_pair_5
#print axioms P2qJumps.Cert.cert_pair_7
#print axioms P2qJumps.Cert.cert_pair_11
#print axioms P2qJumps.Cert.cert_pair_13
#print axioms P2qJumps.Cert.cert_pair_17
#print axioms P2qJumps.Cert.cert_pair_19
#print axioms P2qJumps.Cert.cert_pair_23
#print axioms P2qJumps.Cert.cert_pair_29
#print axioms P2qJumps.Cert.cert_pair_31
#print axioms P2qJumps.Cert.cert_pair_37
#print axioms P2qJumps.Cert.cert_pair_41
#print axioms P2qJumps.Cert.cert_pair_43
#print axioms P2qJumps.Cert.cert_pair_47
#print axioms P2qJumps.Cert.cert_pair_53
#print axioms P2qJumps.Cert.cert_pair_59
#print axioms P2qJumps.Cert.cert_pair_61
#print axioms P2qJumps.Cert.cert_pair_67
#print axioms P2qJumps.Cert.cert_pair_71
#print axioms P2qJumps.Cert.cert_pair_73
#print axioms P2qJumps.Cert.cert_pair_79
#print axioms P2qJumps.Cert.cert_pair_83
#print axioms P2qJumps.Cert.cert_pair_89
#print axioms P2qJumps.Cert.cert_pair_97
#print axioms P2qJumps.Cert.no_jumps_p2q_le_10000
#print axioms P2qJumps.N_not_prime
#print axioms P2qJumps.N_ne_rs
#print axioms P2qJumps.r2st_bound
#print axioms P2qJumps.r2st_empty
#print axioms P2qJumps.totient_sigma_r3st
#print axioms P2qJumps.NQr3st_pos
#print axioms P2qJumps.Gr3st_neg
#print axioms P2qJumps.Dlt_not_sq
#print axioms P2qJumps.cert_r3st
#print axioms P2qJumps.r3stCheck_sound
#print axioms P2qJumps.r3st_exceptions
#print axioms P2qJumps.r3st_empty
#print axioms P2qJumps.jump_of_jumps
#print axioms P2qJumps.two_le_omega
#print axioms P2qJumps.theoremB
#print axioms P2qJumps.N_not_powerful
#print axioms P2qJumps.theoremE_i
#print axioms P2qJumps.theoremE_ii
#print axioms P2qJumps.theoremE_iii
#print axioms P2qJumps.theoremE_iv
#print axioms P2qJumps.pow_dvd_K
#print axioms P2qJumps.lemmaK
#print axioms P2qJumps.theoremE_v
#print axioms P2qJumps.theoremE_iv_dvd
#print axioms P2qJumps.theoremE_iv_size
#print axioms P2qJumps.E_iv_companion
#print axioms P2qJumps.theoremD
#print axioms P2qJumps.theoremD_four
#print axioms P2qJumps.corollaryF1
#print axioms P2qJumps.omega4_five_not_dvd
#print axioms P2qJumps.lemmaQ_formula
#print axioms P2qJumps.theoremE_iv_sqrt
#print axioms P2qJumps.cube_excludes_second_square
#print axioms P2qStructural.lemmaG
#print axioms P2qStructural.theoremF
#print axioms P2qStructural.lemmaR
#print axioms P2qExtensions.lemmaL1
#print axioms P2qExtensions.lemmaQ
#print axioms P2qExtensions.sigma_mul_totient_prod
#print axioms P2qExtensions.repeated_prime_bound
#print axioms P2qExclusions.setupK
#print axioms P2qExclusions.delta_ge_pairs
#print axioms P2qExclusions.lemmaL3
#print axioms P2qJumps.r3s_bound
#print axioms P2qJumps.Semantics.formal_claim_holds
#print axioms P2qJumps.Semantics.intended_correspondence
#print axioms P2qJumps.Semantics.theorem_L
#print axioms P2qJumps.totient_add_div_le
#print axioms P2qJumps.composite_small_A
#print axioms P2qJumps.sigma_odd_of_odd_square
#print axioms P2qJumps.p_ne_two
#print axioms P2qJumps.q_ne_two
#print axioms P2qJumps.p_ne_three
#print axioms P2qJumps.q_ne_three
#print axioms P2qJumps.preamble
#print axioms P2qJumps.two_mul_le_sigma_add_totient
#print axioms P2qJumps.sigma_prime_pow_succ_ge
#print axioms P2qJumps.delta_pair_core
#print axioms P2qJumps.delta_pair
#print axioms P2qJumps.four_primes_delta_sq
#print axioms P2qJumps.q_ge_three_p_sq_core
#print axioms P2qJumps.omega4_constraints
#print axioms P2qJumps.Gr3s_neg
#print axioms P2qJumps.Gr3s_at_c_pos
#print axioms P2qJumps.Gr3s_pos
#print axioms P2qJumps.Gr3s_ne_zero
#print axioms P2qJumps.r3s_empty
#print axioms P2qJumps.N_ne_prime_pow
#print axioms P2qJumps.sigma_prime_pow_mul_sub_one
#print axioms P2qJumps.N_ne_ras
#print axioms P2qJumps.Semantics2.exists_four_primes_of_omega
#print axioms P2qJumps.Semantics2.omega_ge_four_of_primes
#print axioms P2qJumps.Semantics2.formal_claim2_holds
#print axioms P2qJumps.Semantics2.intended_correspondence2
#print axioms P2qJumps.Semantics2.theorem_L2
#print axioms P2qJumps.jumps_iff_AB
#print axioms P2qJumps.jumps_delta
#print axioms P2qJumps.AB_p2q
#print axioms P2qJumps.A_prime_pow
#print axioms P2qJumps.cot_le
#print axioms P2qJumps.cot_eq_iff
#print axioms P2qJumps.radical_scaling
#print axioms P2qJumps.lemmaG_gcd
#print axioms P2qJumps.T_pos
#print axioms P2qJumps.twist_link_congr
#print axioms P2qJumps.div_gcd_totient_dvd_rad
#print axioms P2qJumps.rad_ne_div_gcd_totient
#print axioms P2qJumps.twist_point
#print axioms P2qJumps.twist_r_bound
#print axioms P2qJumps.lemmaL1
#print axioms P2qJumps.lemmaG
#print axioms P2qJumps.theoremF
#print axioms P2qJumps.T_explicit
#print axioms P2qJumps.two_pow_gt_fourth
#print axioms P2qJumps.cor_gcd
#print axioms P2qJumps.prop_23
#print axioms P2qJumps.prop_square
#print axioms P2qJumps.prop_primepower
#print axioms P2qJumps.prop_rs
#print axioms P2qJumps.prop_r2s
#print axioms P2qJumps.theoremA
#print axioms P2qJumps.theorem_closed
#print axioms P2qJumps.prop_balanced
#print axioms P2qJumps.prop_pm2
#print axioms P2qJumps.N_ne_r2st
#print axioms P2qJumps.omega4_size
#print axioms P2qJumps.classification_ledger
#print axioms P2qJumps.Nfar_neg
#print axioms P2qJumps.Phi_neg
#print axioms P2qJumps.pow_gt_T
#print axioms P2qJumps.quadruplet_jumps
#print axioms P2qJumps.curve_disc
#print axioms P2qJumps.curve_j
#print axioms P2qJumps.curve_points
#print axioms P2qJumps.curve_factorizations
#print axioms P2qJumps.rst_false
#print axioms P2qJumps.lem_e123
#print axioms P2qJumps.lem_qform_C_Phi
#print axioms P2qJumps.rst_balanced
#print axioms P2qJumps.rst_off
#print axioms P2qJumps.rst_far
#print axioms P2qJumps.r3s_statements
#print axioms P2qJumps.four_false
#print axioms P2qJumps.r2st_false
#print axioms P2qJumps.r2st_statements
#print axioms P2qJumps.four_statements
#print axioms P2qJumps.four_vacuous
#print axioms P2qJumps.T_values
#print axioms P2qJumps.F1_tail
#print axioms P2qJumps.D_pos
#print axioms P2qJumps.C_identity
#print axioms P2qJumps.F_mod16
#print axioms P2qJumps.sq_mod16
#print axioms P2qJumps.F_even
#print axioms P2qJumps.quartic_gt_six
#print axioms P2qJumps.p7_identities
#print axioms P2qJumps.p7_mod
#print axioms P2qJumps.p7_omega4_ge11
#print axioms P2qJumps.p7_prefix_bound
#print axioms P2qJumps.p7_prune_threshold
#print axioms P2qJumps.theoremE_shapes
#print axioms P2qJumps.propC_K
#print axioms P2qJumps.propC_j1
#print axioms P2qJumps.propC_j2
#print axioms P2qJumps.prop_implies_corrected
#print axioms P2qJumps.implies_corrected_of_H1
#print axioms P2qJumps.omega4_or_r2s2t
#print axioms P2qJumps.card_pf_r2s2t
#print axioms P2qJumps.threeRegimes_iff_r2s2t
#print axioms P2qJumps.P7Cert.cert7
#print axioms P2qJumps.P7Cert.cert8
#print axioms P2qJumps.P7Cert.cert9
#print axioms P2qJumps.P7Cert.desc_sound
#print axioms P2qJumps.p7_squarefree_empty
#print axioms P2qJumps.p7_squarefree_7_8_9
#print axioms P2qJumps.H1_holds
#print axioms P2qJumps.no_squarefree
#print axioms P2qJumps.conjecture_iff_H2_H3
#print axioms P2qJumps.totient_sigma_r2s2t
#print axioms P2qJumps.r2s2t_combo
#print axioms P2qJumps.Lpoly_pos
#print axioms P2qJumps.r2s2t_rs_dvd_L
#print axioms P2qJumps.r2s2t_jumps_hypothesis_needed

-- H2 reduction to the shapes r²s²t and r²s²tu; H3 two-adic necessary condition
#print axioms P2qJumps.H2_of_shapes
#print axioms P2qJumps.H3_twoAdic
#print axioms P2qJumps.H3_of_mod4
#print axioms P2qJumps.Hensel.scan_sound
#print axioms P2qJumps.Hensel.good_upto
#print axioms P2qJumps.hensel_r_le_1e6
#print axioms P2qJumps.r3s_r_le_1e6


-- ω(N) ≥ 4 with q ≤ 10^6 (kernel certificates, P2qJumps/Omega4Q)
#print axioms P2qJumps.Omega4Q.chkQ_sound
#print axioms P2qJumps.Omega4Q.chkP_sound
#print axioms P2qJumps.Omega4Q.chkQ_all
#print axioms P2qJumps.omega4_q_le_1e6

-- H2 for p < 10^6 (kernel certificates, P2qJumps/H2K)
#print axioms P2qJumps.H2K.run_sound
#print axioms P2qJumps.H2K.ref_sound_j1
#print axioms P2qJumps.H2K.ref_sound_j2
#print axioms P2qJumps.H2K.scan_sound
#print axioms P2qJumps.H2K.good_upto
#print axioms P2qJumps.h2_p_lt_1e6
#print axioms P2qJumps.propC_p_lt_1e6

-- Conjecture 3 ↔ (H2 for p ≥ 10^6) ∧ (H3 for p ≡ 3 mod 4) (P2qJumps/Conjecture3Tail)
#print axioms P2qJumps.conjecture3_iff_tail

-- Curve y^2 = x^3 - x^2 - 12, finite facts only (P2qJumps/Curve3936; no jump theorem uses it)
#print axioms P2qJumps.Curve3936.E3936_disc
#print axioms P2qJumps.Curve3936.disc_factor
#print axioms P2qJumps.Curve3936.sq_dvd_disc_lt
#print axioms P2qJumps.Curve3936.sq_dvd_disc
#print axioms P2qJumps.Curve3936.no_point_of_small_sq
#print axioms P2qJumps.Curve3936.no_point_sq_dvd_disc
#print axioms P2qJumps.Curve3936.no_point_y_zero
#print axioms P2qJumps.Curve3936.point_4_6
#print axioms P2qJumps.Curve3936.point_4_6_not_sq_dvd
#print axioms P2qJumps.Curve3936.affineCount_5
#print axioms P2qJumps.Curve3936.affineCount_7
#print axioms P2qJumps.Curve3936.affineCount_13
#print axioms P2qJumps.Curve3936.good_primes
#print axioms P2qJumps.Curve3936.count_gcds

-- H2 for p < 10^6 (kernel certificates, P2qJumps/H2K)
#print axioms P2qJumps.H2K.run_sound
#print axioms P2qJumps.H2K.ref_sound_j1
#print axioms P2qJumps.H2K.ref_sound_j2
#print axioms P2qJumps.H2K.scan_sound
#print axioms P2qJumps.H2K.good_upto
#print axioms P2qJumps.h2_p_lt_1e6
#print axioms P2qJumps.propC_p_lt_1e6

-- v1.4.1 Part A truth-gate locks (SemanticsPartA)
#print axioms P2qJumps.SemanticsPartA.theorem_theorem28
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_theorem28
#print axioms P2qJumps.SemanticsPartA.theorem_preamble
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_preamble
#print axioms P2qJumps.SemanticsPartA.theorem_r2st
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_r2st
#print axioms P2qJumps.SemanticsPartA.theorem_omega4
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_omega4
#print axioms P2qJumps.SemanticsPartA.theorem_omega4_constraints
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_omega4_constraints
#print axioms P2qJumps.SemanticsPartA.theorem_r3s
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_r3s
#print axioms P2qJumps.SemanticsPartA.theorem_theoremA
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_theoremA
#print axioms P2qJumps.SemanticsPartA.theorem_prime_pow
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_prime_pow
#print axioms P2qJumps.SemanticsPartA.theorem_r3st
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_r3st
#print axioms P2qJumps.SemanticsPartA.theorem_theoremB
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_theoremB
#print axioms P2qJumps.SemanticsPartA.theorem_theoremE
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_theoremE
#print axioms P2qJumps.SemanticsPartA.theorem_E_shapes
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_E_shapes
#print axioms P2qJumps.SemanticsPartA.theorem_theoremD
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_theoremD
#print axioms P2qJumps.SemanticsPartA.theorem_F1
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_F1
#print axioms P2qJumps.SemanticsPartA.theorem_p7
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_p7
#print axioms P2qJumps.SemanticsPartA.theorem_H1
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_H1
#print axioms P2qJumps.SemanticsPartA.theorem_implies
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_implies
#print axioms P2qJumps.SemanticsPartA.theorem_classification
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_classification
#print axioms P2qJumps.SemanticsPartA.theorem_r2s2t_dvd
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_r2s2t_dvd
#print axioms P2qJumps.SemanticsPartA.theorem_H2_shapes
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_H2_shapes
#print axioms P2qJumps.SemanticsPartA.theorem_H3
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_H3
#print axioms P2qJumps.SemanticsPartA.theorem_hensel
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_hensel
#print axioms P2qJumps.SemanticsPartA.theorem_propC_K
#print axioms P2qJumps.SemanticsPartA.intended_correspondence_propC_K

-- 4-sort drift formalization (2026-11-23)
#print axioms P2qJumps.coprime_of_prime_ge_five
#print axioms P2qJumps.coprime6_r2st
#print axioms P2qJumps.coprime6_r3s
#print axioms P2qJumps.omega4_N_gt_p4
#print axioms P2qJumps.lemmaK_param
#print axioms P2qJumps.totient_mul_sigma_prod_primes_le
#print axioms P2qJumps.p7_prefix_no_completion
#print axioms P2qJumps.lemmaL1_terms_nonneg
#print axioms P2qJumps.sq_mod16_exact
#print axioms P2qJumps.rigid_finite_candidates
#print axioms P2qJumps.r2st_offset_sigma_neg
#print axioms P2qJumps.p_not_dvd_K
#print axioms P2qJumps.theoremE_v_lt
#print axioms P2qJumps.lemmaQ_ratio
#print axioms P2qJumps.two_pow_dvd_two_mul_iff
#print axioms P2qJumps.theoremF_v2
#print axioms P2qJumps.delta_eq_not_jumps_63
#print axioms P2qJumps.hypR1_data_gives_jumps
#print axioms P2qJumps.hypR1_holds
-- Curve 3936.b1, Nagell-Lutz finite step (P2qJumps/Curve3936Finite)
#print axioms P2qJumps.Curve3936.bezout_identity
#print axioms P2qJumps.Curve3936.sketch_identity_false
#print axioms P2qJumps.Curve3936.dvd_1968_of_dvd_deriv
#print axioms P2qJumps.Curve3936.validYList_eq
#print axioms P2qJumps.Curve3936.point_4_6_in_validYList
#print axioms P2qJumps.Curve3936.noIntegralPointsWithDivisorY_false
#print axioms P2qJumps.Curve3936.no_point_y_zero_or_sq_dvd
#print axioms P2qJumps.Curve3936.sq_dvd_delta_iff
#print axioms P2qJumps.Curve3936.no_point_delta_table
#print axioms P2qJumps.Curve3936.no_point_y_zero_or_sq_dvd_delta
#print axioms P2qJumps.Curve3936.doubling_numerator
#print axioms P2qJumps.Curve3936.dvd_1968_mem
#print axioms P2qJumps.Curve3936.divisor_table_1968
#print axioms P2qJumps.Curve3936.integral_point_y_dvd_1968
#print axioms P2qJumps.Curve3936.doubling_4_6_not_integral
#print axioms P2qJumps.Curve3936.no_point_integral_doubling
#print axioms P2qJumps.Curve3936.dup_bezout_n
#print axioms P2qJumps.Curve3936.dup_bezout_m

-- v1.5: Theorem E file, r^2 s^2 t elimination, squarefree omega >= 4, r^3 V reduction, p-adic ideal
#print axioms P2qJumps.r2s2tEliminant
#print axioms P2qJumps.r2s2t_equations
#print axioms P2qJumps.r2s2t_det_vanishes
#print axioms P2qJumps.r2s2t_cubic_lock
#print axioms P2qJumps.r2s2t_two_adic_lock
#print axioms P2qJumps.r2s2tReduced
#print axioms P2qJumps.r2s2tEliminant_split
#print axioms P2qJumps.r2s2t_reduced_cubic
#print axioms P2qJumps.omega4_sqfree_empty
#print axioms P2qJumps.SqfreeSymmPolyBounds
#print axioms P2qJumps.sqfreeSymmPolyBounds_vacuous
#print axioms P2qJumps.r3V_core_equations
#print axioms P2qJumps.r3V_cubic_lock
#print axioms P2qJumps.R3VSqfreeCoreEmpty
#print axioms P2qJumps.r3V_empty_of_core
#print axioms P2qJumps.symE1
#print axioms P2qJumps.symE2
#print axioms P2qJumps.symQ2
#print axioms P2qJumps.symE1_sq_sub_two_symE2
#print axioms P2qJumps.symE2_le_symE1_sq
#print axioms P2qJumps.sqfree_symm_pairing
#print axioms P2qJumps.finset_sum_pairs_bounds
#print axioms P2qJumps.sqfreeSymmPolyBounds_holds
#print axioms P2qJumps.r3V_core_strip_bound
#print axioms P2qJumps.r3V_finite_range_empty
#print axioms P2qJumps.R3VHenselStrip
#print axioms P2qJumps.R3VHenselStripWide
#print axioms P2qJumps.r3VHenselStrip_of_wide
#print axioms P2qJumps.r3VSqfreeCoreEmpty_of_wide
#print axioms P2qJumps.r3VSqfreeCoreEmpty_of_strip
#print axioms P2qJumps.r3V_empty_of_strip
#print axioms P2qJumps.HenselRunge.no_sq_between
#print axioms P2qJumps.HenselRunge.narrow_hensel_strip_empty
#print axioms P2qJumps.HenselRunge.narrow_hensel_strip_empty_nat
#print axioms P2qJumps.HenselRunge.tail_1
#print axioms P2qJumps.HenselRunge.tail_2
#print axioms P2qJumps.HenselRunge.tail_3
#print axioms P2qJumps.HenselRunge.tail_4
#print axioms P2qJumps.HenselRunge.tail_5
#print axioms P2qJumps.HenselRunge.tail_6
#print axioms P2qJumps.HenselRunge.tail_7
#print axioms P2qJumps.HenselRunge.tail_8
#print axioms P2qJumps.HenselRunge.tail_9
#print axioms P2qJumps.HenselRunge.tail_10
#print axioms P2qJumps.HenselRunge.tail_11
#print axioms P2qJumps.HenselRunge.tail_12
#print axioms P2qJumps.HenselRunge.tail_13
#print axioms P2qJumps.HenselRunge.tail_14
#print axioms P2qJumps.HenselRunge.tail_15
#print axioms P2qJumps.HenselRunge.tail_16
#print axioms P2qJumps.HenselRunge.tail_17
#print axioms P2qJumps.HenselRunge.tail_18
#print axioms P2qJumps.HenselRunge.tail_19
#print axioms P2qJumps.HenselRunge.tail_20
#print axioms P2qJumps.HenselRunge.tail_21
#print axioms P2qJumps.HenselRunge.tail_22
#print axioms P2qJumps.HenselRunge.tail_23
#print axioms P2qJumps.HenselRunge.tail_24
#print axioms P2qJumps.HenselRunge.tail_25
#print axioms P2qJumps.HenselRunge.tail_26
#print axioms P2qJumps.HenselRunge.tail_27
#print axioms P2qJumps.HenselRunge.tail_28
#print axioms P2qJumps.HenselRunge.tail_29
#print axioms P2qJumps.HenselRunge.tail_30
#print axioms P2qJumps.HenselRunge.tail_31
#print axioms P2qJumps.HenselRunge.tail_32
#print axioms P2qJumps.HenselRunge.tail_33
#print axioms P2qJumps.HenselRunge.tail_34
#print axioms P2qJumps.HenselRunge.tail_35
#print axioms P2qJumps.HenselRunge.tail_36
#print axioms P2qJumps.HenselRunge.tail_37
#print axioms P2qJumps.HenselRunge.tail_38
-- Sharp H3 2-adic, mod-4, mod-16, and cubic r^3 V obstructions.
#print axioms P2qJumps.simpleCount_succ_le_omegaOdd
#print axioms P2qJumps.H3_twoAdic_sharp
#print axioms P2qJumps.H3_of_mod8_eq3
#print axioms P2qJumps.H3_of_mod8_ne7
#print axioms P2qJumps.two_pow_omegaOdd_succ_dvd_totient
#print axioms P2qJumps.four_dvd_sigma_prime_pow
#print axioms P2qJumps.two_pow_oddExpCount_succ_dvd_sigma
#print axioms P2qJumps.H3_mod4_congruences
#print axioms P2qJumps.H3_mod16_eq15_shape
#print axioms P2qJumps.omega4_constraints_of_r_pow_V
#print axioms P2qJumps.H3_mass_budget_r_pow
#print axioms P2qJumps.H3_of_mod16_eq15
#print axioms P2qJumps.H3_of_mod16_ne7
#print axioms P2qJumps.H3_r3V_twoAdic_ge15_of_r_gt
#print axioms P2qJumps.conjecture3_iff_tail8
#print axioms P2qJumps.conjecture3_iff_tail16
#print axioms P2qJumps.H3_r3V_twoAdic_ge15

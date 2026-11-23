program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_verl_types
    use m_verl_core
    use m_verl_conc
    use m_verl_inv
    implicit none
block
        real(dp) :: e1, e2
        e1 = verlet_harmonic_energy(2.0_dp, 0.0_dp, 0.01_dp, 100)
        e2 = verlet_harmonic_energy(2.0_dp, 0.0_dp, 0.01_dp, 500)
        call assert_close_dp(e1, e2, 1.0e-4_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

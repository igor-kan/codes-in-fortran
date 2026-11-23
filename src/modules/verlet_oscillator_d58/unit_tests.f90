program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_verl_types
    use m_verl_core
    use m_verl_inv
    use m_verl_val
    implicit none
block
        real(dp) :: e0, ef
        e0 = 0.5_dp
        ef = verlet_harmonic_energy(1.0_dp, 0.0_dp, 0.02_dp, 200)
        call assert_close_dp(ef, e0, 1.0e-4_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

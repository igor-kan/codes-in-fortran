program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rk4h_types
    use m_rk4h_core
    use m_rk4h_inv
    use m_rk4h_val
    implicit none
block
        real(dp) :: n2
        n2 = rk4_harmonic_rad(1.0_dp, 0.0_dp, 0.05_dp, 125)
        call assert_close_dp(n2, 1.0_dp, 1.0e-6_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

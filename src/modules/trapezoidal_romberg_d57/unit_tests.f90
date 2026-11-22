program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_romb_types
    use m_romb_core
    use m_romb_inv
    use m_romb_val
    implicit none
block
        real(dp) :: got, exact
        got = romberg_exp01(0.0_dp, 1.0_dp, 5)
        exact = exp(1.0_dp) - 1.0_dp
        call assert_close_dp(got, exact, 1.0e-10_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

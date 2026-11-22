program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gl3_types
    use m_gl3_core
    use m_gl3_inv
    use m_gl3_val
    implicit none
block
        real(dp) :: got, exact
        got = gl3_integrate_p4(0.0_dp, 2.0_dp)
        exact = (32.0_dp / 5.0_dp) + 8.0_dp + 4.0_dp
        call assert_close_dp(got, exact, 1.0e-11_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

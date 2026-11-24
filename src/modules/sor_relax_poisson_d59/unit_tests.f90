program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sor1d_types
    use m_sor1d_core
    use m_sor1d_inv
    use m_sor1d_val
    implicit none
block
        real(dp) :: u(5)
        call sor_laplace_1d(u, 5, 0.0_dp, 4.0_dp, 1.3_dp, 80)
        call assert_close_dp(u(2), 1.0_dp, 1.0e-7_dp)
        call assert_close_dp(u(3), 2.0_dp, 1.0e-7_dp)
        call assert_close_dp(u(4), 3.0_dp, 1.0e-7_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

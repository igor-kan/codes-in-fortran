program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_tdma_types
    use m_tdma_core
    use m_tdma_inv
    use m_tdma_val
    implicit none
block
        real(dp) :: a(4), b(4), c(4), d(4), x(4)
        a = [0.0_dp, -1.0_dp, -1.0_dp, -1.0_dp]
        b = [4.0_dp, 4.0_dp, 4.0_dp, 4.0_dp]
        c = [-1.0_dp, -1.0_dp, -1.0_dp, 0.0_dp]
        d = [3.0_dp, 2.0_dp, 2.0_dp, 3.0_dp]
        call solve_tridiag(4, a, b, c, d, x)
        call assert_close_dp(x(1), 1.0_dp, 1.0e-12_dp)
        call assert_close_dp(x(4), 1.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

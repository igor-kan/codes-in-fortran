program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_clens_types
    use m_clens_core
    use m_clens_inv
    use m_clens_val
    implicit none
block
        real(dp) :: c(4), x, exact, got
        c = [1.0_dp, 0.0_dp, 0.0_dp, 1.0_dp]
        x = 0.5_dp
        exact = 1.0_dp + (4.0_dp*x*x*x - 3.0_dp*x)
        got = clenshaw_eval(4, c, x)
        call assert_close_dp(got, exact, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

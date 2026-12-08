program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hl66_types
    use m_hl66_core
    use m_hl66_inv
    use m_hl66_val
    implicit none
block
        type(halley_res_t) :: r
        real(dp) :: x1
        r = halley_solve(1, 0.5_dp, 1.0e-13_dp, 60)
        if (.not. r%converged) error stop 'halley exponential failed'
        call assert_close_dp(r%root, log(2.0_dp), 1.0e-11_dp)
        call assert_close_dp(r%resid, 0.0_dp, 1.0e-12_dp)
        r = halley_solve(2, 2.0_dp, 1.0e-13_dp, 60)
        if (.not. r%converged) error stop 'halley cubic failed'
        call assert_close_dp(r%root, 2.0945514815423265_dp, 1.0e-11_dp)
        r = halley_solve(3, 0.5_dp, 1.0e-13_dp, 60)
        if (.not. r%converged) error stop 'halley cosine failed'
        call assert_close_dp(r%root, 0.7390851332151607_dp, 1.0e-11_dp)
        r = halley_solve(4, 2.0_dp, 1.0e-30_dp, 1)
        x1 = 10.0_dp / 7.0_dp
        call assert_close_dp(r%root, x1, 1.0e-13_dp)
        call assert_close_dp(r%step, 4.0_dp / 7.0_dp, 1.0e-13_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

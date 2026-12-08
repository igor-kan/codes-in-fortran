program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pw67_types
    use m_pw67_core
    use m_pw67_inv
    use m_pw67_val
    implicit none
block
        real(dp) :: a(2, 2), b(2, 2), c(2, 2)
        type(power_res_t) :: r
        a = reshape([2.0_dp, 0.0_dp, 0.0_dp, 1.0_dp], [2, 2])
        r = power_iteration(a, 1.0e-13_dp, 500)
        if (.not. r%converged) error stop 'power diagonal failed'
        call assert_close_dp(r%lambda, 2.0_dp, 1.0e-10_dp)
        call assert_close_dp(abs(r%v(1)), 1.0_dp, 1.0e-10_dp)
        call assert_close_dp(r%v(2), 0.0_dp, 1.0e-10_dp)
        b = reshape([2.0_dp, 1.0_dp, 1.0_dp, 2.0_dp], [2, 2])
        r = power_iteration(b, 1.0e-13_dp, 500)
        if (.not. r%converged) error stop 'power symmetric failed'
        call assert_close_dp(r%lambda, 3.0_dp, 1.0e-10_dp)
        call assert_close_dp(abs(r%v(1)), sqrt(0.5_dp), 1.0e-9_dp)
        call assert_close_dp(abs(r%v(2)), sqrt(0.5_dp), 1.0e-9_dp)
        c = reshape([4.0_dp, 1.0_dp, 2.0_dp, 3.0_dp], [2, 2])
        r = power_iteration(c, 1.0e-13_dp, 500)
        call assert_close_dp(r%lambda, 5.0_dp, 1.0e-9_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

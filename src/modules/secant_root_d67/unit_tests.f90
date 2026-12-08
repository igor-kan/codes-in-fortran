program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_se67_types
    use m_se67_core
    use m_se67_inv
    use m_se67_val
    implicit none
block
        type(secant_res_t) :: r
        r = secant(1, 1.0_dp, 2.0_dp, 1.0e-13_dp, 60)
        if (.not. r%converged) error stop 'secant sqrt2 failed'
        call assert_close_dp(r%root, sqrt(2.0_dp), 1.0e-11_dp)
        r = secant(2, 0.0_dp, 1.0_dp, 1.0e-13_dp, 60)
        if (.not. r%converged) error stop 'secant log2 failed'
        call assert_close_dp(r%root, log(2.0_dp), 1.0e-11_dp)
        r = secant(3, 0.5_dp, 1.0_dp, 1.0e-13_dp, 60)
        if (.not. r%converged) error stop 'secant cosine failed'
        call assert_close_dp(r%root, 0.7390851332151607_dp, 1.0e-11_dp)
        r = secant(4, 1.0_dp, 3.0_dp, 1.0e-13_dp, 80)
        if (.not. r%converged) error stop 'secant cubic failed'
        call assert_close_dp(r%root, 2.0945514815423265_dp, 1.0e-10_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

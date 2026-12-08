program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bi67_types
    use m_bi67_core
    use m_bi67_inv
    use m_bi67_val
    implicit none
block
        type(bisect_res_t) :: r
        r = bisection(1, 0.0_dp, 2.0_dp, 1.0e-12_dp, 80)
        if (.not. r%converged) error stop 'bisection sqrt2 failed'
        call assert_close_dp(r%root, sqrt(2.0_dp), 1.0e-11_dp)
        r = bisection(2, 0.0_dp, 1.0_dp, 1.0e-12_dp, 80)
        if (.not. r%converged) error stop 'bisection cosine failed'
        call assert_close_dp(r%root, 0.7390851332151607_dp, 1.0e-10_dp)
        r = bisection(3, 1.0_dp, 2.0_dp, 1.0e-12_dp, 80)
        if (.not. r%converged) error stop 'bisection cubic failed'
        call assert_close_dp(r%root, 1.5213797068045676_dp, 1.0e-10_dp)
        r = bisection(1, 2.0_dp, 3.0_dp, 1.0e-12_dp, 80)
        if (r%converged) error stop 'bisection accepted an unbracketed interval'
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

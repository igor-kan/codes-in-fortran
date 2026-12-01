program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gs64_types
    use m_gs64_core
    use m_gs64_inv
    use m_gs64_val
    implicit none
block
        type(golden_res_t) :: r
        r = golden_minimize(bowl, -10.0_dp, 10.0_dp, 1.0e-10_dp, 200)
        call assert_close_dp(r%xmin, 2.5_dp, 1.0e-7_dp)
        call assert_close_dp(r%fmin, 1.0_dp, 1.0e-9_dp)
        if (r%iters < 1) error stop 'no golden-section iterations'
        r = golden_minimize(bowl, 2.5_dp, 2.5_dp, 1.0e-8_dp, 10)
        call assert_close_dp(r%xmin, 2.5_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

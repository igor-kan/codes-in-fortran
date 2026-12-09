program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_fwd68_types
    use m_fwd68_core
    use m_fwd68_inv
    use m_fwd68_val
    implicit none
type(forward_res_t) :: r
    real(dp) :: ys3(3), ys4(4)
    ys3 = [0.0_dp, 1.0_dp, 4.0_dp]
    r = forward_eval(0.0_dp, 1.0_dp, ys3, 3.0_dp)
    call assert_close_dp(r%value, 9.0_dp, 1.0e-10_dp)
    r = forward_eval(0.0_dp, 1.0_dp, ys3, 0.5_dp)
    call assert_close_dp(r%value, 0.25_dp, 1.0e-10_dp)
    ys4 = [0.0_dp, 1.0_dp, 8.0_dp, 27.0_dp]
    r = forward_eval(0.0_dp, 1.0_dp, ys4, 1.5_dp)
    call assert_close_dp(r%value, 3.375_dp, 1.0e-10_dp)
    ys3 = [1.0_dp, 3.0_dp, 5.0_dp]
    r = forward_eval(0.0_dp, 1.0_dp, ys3, 4.0_dp)
    call assert_close_dp(r%value, 9.0_dp, 1.0e-10_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bez72_types
    use m_bez72_core
    use m_bez72_inv
    use m_bez72_val
    implicit none
real(dp) :: ctrl(2, 3), lin(2, 2)
    type(bezier_res_t) :: r
    ctrl(:, 1) = [0.0_dp, 0.0_dp]
    ctrl(:, 2) = [1.0_dp, 2.0_dp]
    ctrl(:, 3) = [2.0_dp, 0.0_dp]
    r = bezier_eval(ctrl, 0.5_dp)
    if (r%degree /= 2) error stop 'bezier degree'
    call assert_close_dp(r%p(1), 1.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%p(2), 1.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%d(1), 2.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%d(2), 0.0_dp, 1.0e-12_dp)
    r = bezier_eval(ctrl, 0.0_dp)
    call assert_close_dp(r%p(1), 0.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%d(2), 4.0_dp, 1.0e-12_dp)
    r = bezier_eval(ctrl, 1.0_dp)
    call assert_close_dp(r%p(1), 2.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%d(2), -4.0_dp, 1.0e-12_dp)
    lin(:, 1) = [0.0_dp, 1.0_dp]
    lin(:, 2) = [2.0_dp, 5.0_dp]
    r = bezier_eval(lin, 0.25_dp)
    call assert_close_dp(r%p(1), 0.5_dp, 1.0e-12_dp)
    call assert_close_dp(r%p(2), 2.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%d(2), 4.0_dp, 1.0e-12_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

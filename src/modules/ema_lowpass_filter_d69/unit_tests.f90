program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ema69_types
    use m_ema69_core
    use m_ema69_inv
    use m_ema69_val
    implicit none
type(ema_res_t) :: r
    r = ema_filter([5.0_dp, 5.0_dp, 5.0_dp], 0.3_dp)
    call assert_close_dp(r%last, 5.0_dp, 1.0e-12_dp)
    r = ema_filter([2.0_dp, 4.0_dp, 6.0_dp], 1.0_dp)
    call assert_close_dp(r%last, 6.0_dp, 1.0e-12_dp)
    r = ema_filter([0.0_dp, 0.0_dp, 0.0_dp, 1.0_dp], 0.25_dp)
    call assert_close_dp(r%last, 0.25_dp, 1.0e-12_dp)
    r = ema_filter([0.0_dp, 1.0_dp], 0.5_dp)
    call assert_close_dp(r%last, 0.5_dp, 1.0e-12_dp)
    r = ema_filter([7.0_dp], 0.9_dp)
    call assert_close_dp(r%last, 7.0_dp, 1.0e-12_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

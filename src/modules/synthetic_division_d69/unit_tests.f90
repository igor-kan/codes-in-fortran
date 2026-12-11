program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_syn69_types
    use m_syn69_core
    use m_syn69_inv
    use m_syn69_val
    implicit none
type(synth_res_t) :: r
    r = synth_divide([1.0_dp, -3.0_dp, 2.0_dp], 1.0_dp)
    call assert_close_dp(r%remainder, 0.0_dp, 1.0e-12_dp)
    call assert_close_dp(real(r%degree, dp), 1.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%quotient(1), 1.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%quotient(2), -2.0_dp, 1.0e-12_dp)
    r = synth_divide([1.0_dp, -3.0_dp, 2.0_dp], 3.0_dp)
    call assert_close_dp(r%remainder, 2.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%quotient(2), 0.0_dp, 1.0e-12_dp)
    r = synth_divide([2.0_dp, 0.0_dp, -1.0_dp, 5.0_dp], 2.0_dp)
    call assert_close_dp(r%remainder, 19.0_dp, 1.0e-11_dp)
    call assert_close_dp(r%quotient(1), 2.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%quotient(2), 4.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%quotient(3), 7.0_dp, 1.0e-12_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

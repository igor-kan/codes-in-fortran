program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ber72_types
    use m_ber72_core
    use m_ber72_inv
    use m_ber72_val
    implicit none
type(bern_res_t) :: r
    r = bernoulli_number(0)
    call assert_close_dp(r%b, 1.0_dp, 1.0e-12_dp)
    r = bernoulli_number(1)
    call assert_close_dp(r%b, 0.5_dp, 1.0e-12_dp)
    r = bernoulli_number(2)
    call assert_close_dp(r%b, 1.0_dp / 6.0_dp, 1.0e-12_dp)
    r = bernoulli_number(4)
    call assert_close_dp(r%b, -1.0_dp / 30.0_dp, 1.0e-8_dp)
    r = bernoulli_number(6)
    call assert_close_dp(r%b, 1.0_dp / 42.0_dp, 1.0e-8_dp)
    r = bernoulli_number(8)
    call assert_close_dp(r%b, -1.0_dp / 30.0_dp, 1.0e-8_dp)
    r = bernoulli_number(10)
    call assert_close_dp(r%b, 5.0_dp / 66.0_dp, 1.0e-8_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

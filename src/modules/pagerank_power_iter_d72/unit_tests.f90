program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_prk72_types
    use m_prk72_core
    use m_prk72_inv
    use m_prk72_val
    implicit none
real(dp) :: adj2(2, 2), adj3(3, 3)
    type(pr_res_t) :: r
    adj2 = 0.0_dp
    adj2(1, 2) = 1.0_dp
    adj2(2, 2) = 1.0_dp
    r = pagerank_power(adj2, 0.85_dp, 1.0e-14_dp, 200)
    if (r%n /= 2) error stop 'pagerank n'
    call assert_close_dp(r%ranks(1), 0.075_dp, 1.0e-10_dp)
    call assert_close_dp(r%ranks(2), 0.925_dp, 1.0e-10_dp)
    call assert_close_dp(r%ranks(1) + r%ranks(2), 1.0_dp, 1.0e-10_dp)
    adj3 = 0.0_dp
    adj3(1, 2) = 1.0_dp
    adj3(2, 3) = 1.0_dp
    adj3(3, 1) = 1.0_dp
    r = pagerank_power(adj3, 0.85_dp, 1.0e-14_dp, 200)
    call assert_close_dp(r%ranks(1), 1.0_dp / 3.0_dp, 1.0e-10_dp)
    call assert_close_dp(r%ranks(2), 1.0_dp / 3.0_dp, 1.0e-10_dp)
    call assert_close_dp(r%ranks(3), 1.0_dp / 3.0_dp, 1.0e-10_dp)
    adj3 = 0.0_dp
    r = pagerank_power(adj3, 0.85_dp, 1.0e-14_dp, 200)
    call assert_close_dp(r%ranks(1), 1.0_dp / 3.0_dp, 1.0e-12_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

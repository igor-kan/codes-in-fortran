program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_cks69_types
    use m_cks69_core
    use m_cks69_inv
    use m_cks69_val
    implicit none
type(ksum_res_t) :: r
    real(dp) :: xs5(5)
    r = neumaier_sum([1.0e16_dp, 1.0_dp, -1.0e16_dp])
    call assert_close_dp(r%total, 1.0_dp, 1.0e-6_dp)
    r = neumaier_sum([0.1_dp, 0.1_dp, 0.1_dp, 0.1_dp, 0.1_dp, 0.1_dp, 0.1_dp, 0.1_dp, 0.1_dp, 0.1_dp])
    call assert_close_dp(r%total, 1.0_dp, 1.0e-12_dp)
    xs5 = [1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp, 5.0_dp]
    r = neumaier_sum(xs5)
    call assert_close_dp(r%total, 15.0_dp, 1.0e-12_dp)
    call assert_close_dp(real(r%n, dp), 5.0_dp, 1.0e-12_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ni7_types
    use m_ni7_core
    use m_ni7_inv
    use m_ni7_val
    implicit none
type(elem_sym_res_t) :: r
    r = power_sums_elem([10.0_dp, 30.0_dp, 100.0_dp, 354.0_dp])
    if (.not. r%ok) error stop 'newton unit ok'
    if (r%order /= 4) error stop 'newton unit order'
    call assert_close_dp(r%e(1), 10.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%e(2), 35.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%e(3), 50.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%e(4), 24.0_dp, 1.0e-12_dp)
    r = power_sums_elem([3.0_dp, 3.0_dp, 3.0_dp, 3.0_dp])
    call assert_close_dp(r%e(1), 3.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%e(2), 3.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%e(3), 1.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%e(4), 0.0_dp, 1.0e-12_dp)
    r = power_sums_elem([8.0_dp, 16.0_dp, 32.0_dp, 64.0_dp])
    call assert_close_dp(r%e(1), 8.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%e(2), 24.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%e(3), 32.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%e(4), 16.0_dp, 1.0e-12_dp)
    r = power_sums_elem([1.0_dp, 2.0_dp])
    if (r%ok) error stop 'newton unit short reject'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

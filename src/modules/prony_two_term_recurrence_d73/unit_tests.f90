program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pr7_types
    use m_pr7_core
    use m_pr7_inv
    use m_pr7_val
    implicit none
type(prony_res_t) :: r
    r = prony_fit2([2.0_dp, 5.0_dp, 13.0_dp, 35.0_dp, 97.0_dp])
    if (.not. r%ok) error stop 'prony ok'
    call assert_close_dp(r%a1, 5.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%a2, -6.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%next_val, 97.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%residual, 0.0_dp, 1.0e-12_dp)
    r = prony_fit2([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp, 5.0_dp])
    if (.not. r%ok) error stop 'prony linear ok'
    call assert_close_dp(r%a1, 2.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%a2, -1.0_dp, 1.0e-12_dp)
    r = prony_fit2([1.0_dp, 1.0_dp, 1.0_dp, 1.0_dp, 1.0_dp])
    if (r%ok) error stop 'prony degenerate reject'
    r = prony_fit2([1.0_dp, 1.0_dp, 2.0_dp, 3.0_dp, 5.0_dp])
    call assert_close_dp(r%next_val, 5.0_dp, 1.0e-12_dp)
    r = prony_fit2([1.0_dp, 2.0_dp, 3.0_dp])
    if (r%ok) error stop 'prony short reject'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

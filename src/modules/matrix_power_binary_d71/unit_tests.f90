program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_mpw71_types
    use m_mpw71_core
    use m_mpw71_inv
    use m_mpw71_val
    implicit none
type(mat2_t) :: A, R
    A%a = reshape([1.0_dp, 1.0_dp, 1.0_dp, 0.0_dp], [2, 2])
    R = mat2_power(A, 0)
    call assert_close_dp(R%a(1, 1), 1.0_dp, 1.0e-12_dp)
    call assert_close_dp(R%a(1, 2), 0.0_dp, 1.0e-12_dp)
    call assert_close_dp(R%a(2, 2), 1.0_dp, 1.0e-12_dp)
    R = mat2_power(A, 10)
    call assert_close_dp(R%a(1, 1), 89.0_dp, 1.0e-9_dp)
    call assert_close_dp(R%a(1, 2), 55.0_dp, 1.0e-9_dp)
    call assert_close_dp(R%a(2, 1), 55.0_dp, 1.0e-9_dp)
    call assert_close_dp(R%a(2, 2), 34.0_dp, 1.0e-9_dp)
    A%a = reshape([2.0_dp, 0.0_dp, 0.0_dp, 3.0_dp], [2, 2])
    R = mat2_power(A, 5)
    call assert_close_dp(R%a(1, 1), 32.0_dp, 1.0e-9_dp)
    call assert_close_dp(R%a(2, 2), 243.0_dp, 1.0e-9_dp)
    call assert_close_dp(R%a(1, 2), 0.0_dp, 1.0e-12_dp)
    R = mat2_power(A, 1)
    call assert_close_dp(R%a(2, 2), 3.0_dp, 1.0e-12_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_tdd71_types
    use m_tdd71_core
    use m_tdd71_inv
    use m_tdd71_val
    implicit none
type(tridiag_res_t) :: r
    r = tridiag_det([1.0_dp, 1.0_dp], [2.0_dp, 2.0_dp, 2.0_dp], [1.0_dp, 1.0_dp])
    call assert_close_dp(r%determinant, 4.0_dp, 1.0e-12_dp)
    if (r%n /= 3) error stop 'tridiag n mismatch'
    if (r%empty) error stop 'tridiag flagged empty'
    r = tridiag_det([2.0_dp], [3.0_dp, 7.0_dp], [5.0_dp])
    call assert_close_dp(r%determinant, 11.0_dp, 1.0e-12_dp)
    r = tridiag_det([0.0_dp, 0.0_dp], [2.0_dp, 3.0_dp, 4.0_dp], [0.0_dp, 0.0_dp])
    call assert_close_dp(r%determinant, 24.0_dp, 1.0e-12_dp)
    r = tridiag_det([0.0_dp], [5.0_dp], [0.0_dp])
    call assert_close_dp(r%determinant, 5.0_dp, 1.0e-12_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

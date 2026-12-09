program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_thm68_types
    use m_thm68_core
    use m_thm68_inv
    use m_thm68_val
    implicit none
type(thomas_res_t) :: r
    real(dp) :: lo2(1), di2(2), up2(1), rhs2(2)
    real(dp) :: lo3(2), di3(3), up3(2), rhs3(3)
    lo2 = [-1.0_dp]
    di2 = [2.0_dp, 2.0_dp]
    up2 = [-1.0_dp]
    rhs2 = [1.0_dp, 1.0_dp]
    r = thomas_solve(lo2, di2, up2, rhs2)
    if (.not. r%ok) error stop 'thomas 2x2 failed'
    call assert_close_dp(r%x(1), 1.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%x(2), 1.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%resid, 0.0_dp, 1.0e-12_dp)
    lo3 = [-1.0_dp, -1.0_dp]
    di3 = [4.0_dp, 4.0_dp, 4.0_dp]
    up3 = [-1.0_dp, -1.0_dp]
    rhs3 = [2.0_dp, 4.0_dp, 10.0_dp]
    r = thomas_solve(lo3, di3, up3, rhs3)
    if (.not. r%ok) error stop 'thomas 3x3 failed'
    call assert_close_dp(r%x(1), 1.0_dp, 1.0e-11_dp)
    call assert_close_dp(r%x(2), 2.0_dp, 1.0e-11_dp)
    call assert_close_dp(r%x(3), 3.0_dp, 1.0e-11_dp)
    di2 = [1.0_dp, 1.0_dp]
    rhs2 = [0.0_dp, 0.0_dp]
    r = thomas_solve(lo2, di2, up2, rhs2)
    if (r%ok) error stop 'thomas accepted singular system'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

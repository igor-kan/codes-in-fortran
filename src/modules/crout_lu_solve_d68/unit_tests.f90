program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_crt68_types
    use m_crt68_core
    use m_crt68_inv
    use m_crt68_val
    implicit none
real(dp) :: a2(2, 2), b2(2), a3(3, 3), b3(3), sing(2, 2), bs(2)
    type(crout_res_t) :: r
    a2 = reshape([2.0_dp, 1.0_dp, 1.0_dp, 3.0_dp], [2, 2])
    b2 = [5.0_dp, 10.0_dp]
    r = crout_solve(a2, b2)
    if (.not. r%ok) error stop 'crout 2x2 failed'
    call assert_close_dp(r%x(1), 1.0_dp, 1.0e-11_dp)
    call assert_close_dp(r%x(2), 3.0_dp, 1.0e-11_dp)
    call assert_close_dp(r%resid, 0.0_dp, 1.0e-11_dp)
    a3 = reshape([4.0_dp, -1.0_dp, 0.0_dp, -1.0_dp, 4.0_dp, -1.0_dp, &
                  0.0_dp, -1.0_dp, 3.0_dp], [3, 3])
    b3 = [15.0_dp, 10.0_dp, 10.0_dp]
    r = crout_solve(a3, b3)
    if (.not. r%ok) error stop 'crout 3x3 failed'
    call assert_close_dp(r%x(1), 5.0_dp, 1.0e-9_dp)
    call assert_close_dp(r%x(2), 5.0_dp, 1.0e-9_dp)
    call assert_close_dp(r%x(3), 5.0_dp, 1.0e-9_dp)
    sing = reshape([1.0_dp, 2.0_dp, 2.0_dp, 4.0_dp], [2, 2])
    bs = [1.0_dp, 2.0_dp]
    r = crout_solve(sing, bs)
    if (r%ok) error stop 'crout accepted singular matrix'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

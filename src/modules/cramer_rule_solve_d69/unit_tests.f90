program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_crs69_types
    use m_crs69_core
    use m_crs69_inv
    use m_crs69_val
    implicit none
type(cramer_res_t) :: r
    real(dp) :: a(3, 3), b(3), ax(3)
    a = reshape([1.0_dp, 0.0_dp, 0.0_dp, 0.0_dp, 1.0_dp, 0.0_dp, &
                 0.0_dp, 0.0_dp, 1.0_dp], [3, 3])
    b = [2.0_dp, 3.0_dp, 4.0_dp]
    r = cramer_solve(a, b)
    if (.not. r%ok) error stop 'cramer identity failed'
    call assert_close_dp(r%det, 1.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%x(1), 2.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%x(2), 3.0_dp, 1.0e-12_dp)
    call assert_close_dp(r%x(3), 4.0_dp, 1.0e-12_dp)
    a = reshape([4.0_dp, 1.0_dp, 0.0_dp, 1.0_dp, 3.0_dp, 1.0_dp, &
                 0.0_dp, 1.0_dp, 2.0_dp], [3, 3])
    b = [6.0_dp, 10.0_dp, 8.0_dp]
    r = cramer_solve(a, b)
    ax = matmul(a, r%x)
    call assert_close_dp(maxval(abs(ax - b)), 0.0_dp, 1.0e-11_dp)
    call assert_close_dp(r%x(1), 1.0_dp, 1.0e-11_dp)
    call assert_close_dp(r%x(2), 2.0_dp, 1.0e-11_dp)
    call assert_close_dp(r%x(3), 3.0_dp, 1.0e-11_dp)
    a = reshape([1.0_dp, 2.0_dp, 1.0_dp, 2.0_dp, 4.0_dp, 1.0_dp, &
                 3.0_dp, 6.0_dp, 1.0_dp], [3, 3])
    b = [1.0_dp, 1.0_dp, 1.0_dp]
    r = cramer_solve(a, b)
    if (r%ok) error stop 'cramer accepted singular matrix'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

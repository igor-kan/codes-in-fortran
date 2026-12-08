program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ja67_types
    use m_ja67_core
    use m_ja67_inv
    use m_ja67_val
    implicit none
block
        real(dp) :: a(3, 3), b(3), ident(3, 3)
        type(jacobi_res_t) :: r
        a = reshape([4.0_dp, -1.0_dp, 0.0_dp, -1.0_dp, 4.0_dp, -1.0_dp, &
                     0.0_dp, -1.0_dp, 3.0_dp], [3, 3])
        b = [15.0_dp, 10.0_dp, 10.0_dp]
        r = jacobi_solve(a, b, 1.0e-12_dp, 500)
        if (.not. r%converged) error stop 'jacobi 3x3 failed'
        call assert_close_dp(r%x(1), 5.0_dp, 1.0e-9_dp)
        call assert_close_dp(r%x(2), 5.0_dp, 1.0e-9_dp)
        call assert_close_dp(r%x(3), 5.0_dp, 1.0e-9_dp)
        call assert_close_dp(r%resid, 0.0_dp, 1.0e-9_dp)
        ident = 0.0_dp
        ident(1, 1) = 1.0_dp
        ident(2, 2) = 1.0_dp
        ident(3, 3) = 1.0_dp
        b = [1.0_dp, 2.0_dp, 3.0_dp]
        r = jacobi_solve(ident, b, 1.0e-14_dp, 50)
        if (.not. r%converged) error stop 'jacobi identity failed'
        call assert_close_dp(r%x(1), 1.0_dp, 1.0e-13_dp)
        call assert_close_dp(r%x(2), 2.0_dp, 1.0e-13_dp)
        call assert_close_dp(r%x(3), 3.0_dp, 1.0e-13_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

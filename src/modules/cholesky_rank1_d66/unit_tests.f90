program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ck66_types
    use m_ck66_core
    use m_ck66_inv
    use m_ck66_val
    implicit none
block
        real(dp) :: a(3, 3), v(3), diff, b(2, 2)
        type(chol_res_t) :: f, u, d
        a = reshape([4.0_dp, 12.0_dp, -16.0_dp, 12.0_dp, 37.0_dp, -43.0_dp, &
                     -16.0_dp, -43.0_dp, 98.0_dp], [3, 3])
        f = chol_factor(a)
        if (.not. f%ok) error stop 'cholesky factor failed'
        call assert_close_dp(f%L(1, 1), 2.0_dp, 1.0e-13_dp)
        call assert_close_dp(f%L(2, 1), 6.0_dp, 1.0e-13_dp)
        call assert_close_dp(f%L(2, 2), 1.0_dp, 1.0e-13_dp)
        call assert_close_dp(f%L(3, 1), -8.0_dp, 1.0e-13_dp)
        call assert_close_dp(f%L(3, 2), 5.0_dp, 1.0e-13_dp)
        call assert_close_dp(f%L(3, 3), 3.0_dp, 1.0e-13_dp)
        v = [1.0_dp, 0.0_dp, 0.0_dp]
        u = chol_update(a, f%L, v, 1.0_dp)
        if (.not. u%ok) error stop 'cholesky update failed'
        call assert_close_dp(u%resid, 0.0_dp, 1.0e-10_dp)
        d = chol_update(a, u%L, v, -1.0_dp)
        if (.not. d%ok) error stop 'cholesky downdate failed'
        diff = maxval(abs(d%L - f%L))
        call assert_close_dp(diff, 0.0_dp, 1.0e-10_dp)
        b = reshape([1.0_dp, 2.0_dp, 2.0_dp, 1.0_dp], [2, 2])
        f = chol_factor(b)
        if (f%ok) error stop 'indefinite matrix accepted'
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

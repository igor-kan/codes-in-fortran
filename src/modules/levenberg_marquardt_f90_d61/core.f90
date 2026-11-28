module m_lmexp_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lmexp_types
    use m_lmexp_err
    use m_lmexp_ifc
    implicit none
contains
pure function exp_sse(x, y, a, b) result(s)
        real(dp), intent(in) :: x(:), y(:), a, b
        real(dp) :: s
        s = sum((a * exp(b * x) - y) ** 2)
    end function exp_sse

    pure subroutine lm_exp_fit(x, y, a0, b0, fit)
        real(dp), intent(in) :: x(:), y(:), a0, b0
        type(lm_fit_t), intent(out) :: fit
        real(dp) :: a, b, lambda, sse, sse_new, da, db, d1, d2, det, ex, rres
        real(dp) :: jtj(2, 2), jtr(2), jac(2)
        integer :: n, it, trial, i
        logical :: accepted
        n = size(x)
        a = a0
        b = b0
        lambda = 1.0e-3_dp
        sse = exp_sse(x, y, a, b)
        da = 0.0_dp
        db = 0.0_dp
        do it = 1, 200
            jtj = 0.0_dp
            jtr = 0.0_dp
            do i = 1, n
                ex = exp(b * x(i))
                rres = a * ex - y(i)
                jac(1) = ex
                jac(2) = a * x(i) * ex
                jtj(1, 1) = jtj(1, 1) + jac(1) * jac(1)
                jtj(1, 2) = jtj(1, 2) + jac(1) * jac(2)
                jtj(2, 2) = jtj(2, 2) + jac(2) * jac(2)
                jtr(1) = jtr(1) + jac(1) * rres
                jtr(2) = jtr(2) + jac(2) * rres
            end do
            jtj(2, 1) = jtj(1, 2)
            accepted = .false.
            do trial = 1, 24
                d1 = jtj(1, 1) * (1.0_dp + lambda) + 1.0e-12_dp
                d2 = jtj(2, 2) * (1.0_dp + lambda) + 1.0e-12_dp
                det = d1 * d2 - jtj(1, 2) * jtj(2, 1)
                if (abs(det) < 1.0e-30_dp) then
                    lambda = lambda * 10.0_dp
                    cycle
                end if
                da = (-jtr(1) * d2 + jtr(2) * jtj(1, 2)) / det
                db = (jtr(1) * jtj(2, 1) - jtr(2) * d1) / det
                sse_new = exp_sse(x, y, a + da, b + db)
                if (sse_new < sse) then
                    a = a + da
                    b = b + db
                    sse = sse_new
                    lambda = max(lambda * 0.3_dp, 1.0e-12_dp)
                    accepted = .true.
                    exit
                end if
                lambda = lambda * 10.0_dp
            end do
            if (.not. accepted) exit
            if (abs(da) + abs(db) < 1.0e-13_dp) exit
        end do
        fit = lm_fit_t(a, b, sse, min(it, 200))
    end subroutine lm_exp_fit
end module m_lmexp_core

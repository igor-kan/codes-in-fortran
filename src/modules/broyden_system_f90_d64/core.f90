module m_br64_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_br64_types
    use m_br64_err
    use m_br64_ifc
    implicit none
contains
pure subroutine broyden_f(x, f)
        real(dp), intent(in) :: x(2)
        real(dp), intent(out) :: f(2)
        f(1) = x(1) * x(1) - x(2)
        f(2) = x(1) + x(2) - 6.0_dp
    end subroutine broyden_f

    pure subroutine solve2(a, b, x)
        real(dp), intent(in) :: a(2, 2), b(2)
        real(dp), intent(out) :: x(2)
        real(dp) :: det
        det = a(1, 1) * a(2, 2) - a(1, 2) * a(2, 1)
        x(1) = (b(1) * a(2, 2) - a(1, 2) * b(2)) / det
        x(2) = (a(1, 1) * b(2) - b(1) * a(2, 1)) / det
    end subroutine solve2

    pure function broyden_solve(x0, tol, max_it) result(res)
        real(dp), intent(in) :: x0(2), tol
        integer, intent(in) :: max_it
        type(broyden_res_t) :: res
        real(dp) :: x(2), xnew(2), f(2), fnew(2), df(2), dx(2)
        real(dp) :: jac(2, 2), denom
        integer :: it, i, j
        x = x0
        jac(1, 1) = 2.0_dp * x(1)
        jac(1, 2) = -1.0_dp
        jac(2, 1) = 1.0_dp
        jac(2, 2) = 1.0_dp
        call broyden_f(x, f)
        res%iters = 0
        res%resid = maxval(abs(f))
        do it = 1, max_it
            call solve2(jac, -f, dx)
            xnew = x + dx
            call broyden_f(xnew, fnew)
            df = fnew - f
            denom = dot_product(dx, dx)
            if (denom > 1.0e-30_dp) then
                do i = 1, 2
                    do j = 1, 2
                        jac(i, j) = jac(i, j) + &
                            (df(i) - dot_product(jac(i, :), dx)) * dx(j) / denom
                    end do
                end do
            end if
            x = xnew
            f = fnew
            res%iters = it
            res%resid = maxval(abs(f))
            if (res%resid <= tol) exit
        end do
        res%x = x
    end function broyden_solve

    pure function broyden_demo() result(s)
        real(dp) :: s
        type(broyden_res_t) :: r
        r = broyden_solve([1.5_dp, 2.0_dp], 1.0e-12_dp, 50)
        s = r%x(1) + r%x(2)
    end function broyden_demo
end module m_br64_core

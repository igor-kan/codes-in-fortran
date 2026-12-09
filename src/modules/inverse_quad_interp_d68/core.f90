module m_iqi68_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_iqi68_types
    use m_iqi68_err
    use m_iqi68_ifc
    implicit none
contains
pure function iqi_f(fid, x) result(v)
        integer, intent(in) :: fid
        real(dp), intent(in) :: x
        real(dp) :: v
        select case (fid)
        case (1)
            v = x * x - 2.0_dp
        case (2)
            v = cos(x) - x
        case (3)
            v = x ** 3 - 2.0_dp * x - 5.0_dp
        case default
            v = x - 1.0_dp
        end select
    end function iqi_f

    pure function inverse_quadratic(fid, x0, x1, x2, tol, max_it) result(res)
        integer, intent(in) :: fid, max_it
        real(dp), intent(in) :: x0, x1, x2, tol
        type(iqi_res_t) :: res
        real(dp) :: a, b, c, fa, fb, fc, xn, fn, d
        integer :: it
        a = x0
        b = x1
        c = x2
        fa = iqi_f(fid, a)
        fb = iqi_f(fid, b)
        fc = iqi_f(fid, c)
        res%root = c
        res%resid = abs(fc)
        res%iters = 0
        res%converged = .false.
        do it = 1, max_it
            d = (fa - fb) * (fa - fc) * (fb - fc)
            if (abs(d) < 1.0e-300_dp) exit
            xn = a * fb * fc / ((fa - fb) * (fa - fc)) &
               + b * fa * fc / ((fb - fa) * (fb - fc)) &
               + c * fa * fb / ((fc - fa) * (fc - fb))
            fn = iqi_f(fid, xn)
            res%root = xn
            res%resid = abs(fn)
            res%iters = it
            if (res%resid <= tol .or. abs(xn - c) <= tol) then
                res%converged = .true.
                exit
            end if
            a = b
            fa = fb
            b = c
            fb = fc
            c = xn
            fc = fn
        end do
    end function inverse_quadratic

    pure function iqi_demo() result(s)
        real(dp) :: s
        type(iqi_res_t) :: r
        r = inverse_quadratic(1, 1.0_dp, 2.0_dp, 1.5_dp, 1.0e-12_dp, 100)
        s = r%root + r%resid + real(r%iters, dp)
    end function iqi_demo
end module m_iqi68_core

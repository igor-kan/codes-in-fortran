module m_se67_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_se67_types
    use m_se67_err
    use m_se67_ifc
    implicit none
contains
pure function sec_f(fid, x) result(v)
        integer, intent(in) :: fid
        real(dp), intent(in) :: x
        real(dp) :: v
        select case (fid)
        case (1)
            v = x * x - 2.0_dp
        case (2)
            v = exp(x) - 2.0_dp
        case (3)
            v = cos(x) - x
        case default
            v = x ** 3 - 2.0_dp * x - 5.0_dp
        end select
    end function sec_f

    pure function secant(fid, x0, x1, tol, max_it) result(res)
        integer, intent(in) :: fid, max_it
        real(dp), intent(in) :: x0, x1, tol
        type(secant_res_t) :: res
        real(dp) :: a, b, c, fa, fb, fc
        integer :: it
        a = x0
        b = x1
        fa = sec_f(fid, a)
        fb = sec_f(fid, b)
        res%root = b
        res%resid = abs(fb)
        res%iters = 0
        res%converged = .false.
        do it = 1, max_it
            if (abs(fb - fa) < 1.0e-300_dp) exit
            c = b - fb * (b - a) / (fb - fa)
            fc = sec_f(fid, c)
            a = b
            fa = fb
            b = c
            fb = fc
            res%root = b
            res%resid = abs(fb)
            res%iters = it
            if (res%resid <= tol .or. abs(b - a) <= tol) then
                res%converged = .true.
                exit
            end if
        end do
    end function secant

    pure function secant_demo() result(s)
        real(dp) :: s
        type(secant_res_t) :: r
        r = secant(1, 1.0_dp, 2.0_dp, 1.0e-13_dp, 60)
        s = r%root + r%resid
    end function secant_demo
end module m_se67_core

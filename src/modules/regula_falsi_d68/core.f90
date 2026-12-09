module m_rf68_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rf68_types
    use m_rf68_err
    use m_rf68_ifc
    implicit none
contains
pure function falsi_f(fid, x) result(v)
        integer, intent(in) :: fid
        real(dp), intent(in) :: x
        real(dp) :: v
        select case (fid)
        case (1)
            v = x * x - 2.0_dp
        case (2)
            v = cos(x) - x
        case (3)
            v = x ** 3 - x - 2.0_dp
        case default
            v = x - 1.0_dp
        end select
    end function falsi_f

    pure function regula_falsi(fid, a, b, tol, max_it) result(res)
        integer, intent(in) :: fid, max_it
        real(dp), intent(in) :: a, b, tol
        type(falsi_res_t) :: res
        real(dp) :: lo, hi, flo, fhi, c, fc, den
        integer :: it
        lo = a
        hi = b
        flo = falsi_f(fid, lo)
        fhi = falsi_f(fid, hi)
        res%root = 0.0_dp
        res%resid = abs(flo) + abs(fhi)
        res%iters = 0
        res%converged = .false.
        if (flo * fhi > 0.0_dp) return
        do it = 1, max_it
            den = fhi - flo
            if (abs(den) < 1.0e-300_dp) exit
            c = (lo * fhi - hi * flo) / den
            fc = falsi_f(fid, c)
            res%root = c
            res%resid = abs(fc)
            res%iters = it
            if (res%resid <= tol .or. abs(hi - lo) <= tol) then
                res%converged = .true.
                exit
            end if
            if (flo * fc <= 0.0_dp) then
                hi = c
                fhi = fc
            else
                lo = c
                flo = fc
            end if
        end do
    end function regula_falsi

    pure function falsi_demo() result(s)
        real(dp) :: s
        type(falsi_res_t) :: r
        r = regula_falsi(1, 0.0_dp, 2.0_dp, 1.0e-10_dp, 5000)
        s = r%root + r%resid + real(r%iters, dp)
    end function falsi_demo
end module m_rf68_core

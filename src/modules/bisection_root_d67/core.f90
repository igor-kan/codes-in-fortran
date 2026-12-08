module m_bi67_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bi67_types
    use m_bi67_err
    use m_bi67_ifc
    implicit none
contains
pure function bisect_f(fid, x) result(v)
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
    end function bisect_f

    pure function bisection(fid, a, b, tol, max_it) result(res)
        integer, intent(in) :: fid, max_it
        real(dp), intent(in) :: a, b, tol
        type(bisect_res_t) :: res
        real(dp) :: lo, hi, mid, fmid
        integer :: it
        lo = a
        hi = b
        res%root = 0.0_dp
        res%converged = .false.
        res%iters = 0
        res%width = abs(hi - lo)
        res%resid = abs(bisect_f(fid, lo) * bisect_f(fid, hi))
        if (bisect_f(fid, lo) * bisect_f(fid, hi) > 0.0_dp) return
        do it = 1, max_it
            mid = 0.5_dp * (lo + hi)
            fmid = bisect_f(fid, mid)
            res%root = mid
            res%resid = abs(fmid)
            res%iters = it
            res%width = abs(hi - lo)
            if (res%resid <= tol .or. res%width <= tol) then
                res%converged = .true.
                exit
            end if
            if (bisect_f(fid, lo) * fmid <= 0.0_dp) then
                hi = mid
            else
                lo = mid
            end if
        end do
    end function bisection

    pure function bisect_demo() result(s)
        real(dp) :: s
        type(bisect_res_t) :: r
        r = bisection(1, 0.0_dp, 2.0_dp, 1.0e-12_dp, 80)
        s = r%root + r%resid + r%width
    end function bisect_demo
end module m_bi67_core

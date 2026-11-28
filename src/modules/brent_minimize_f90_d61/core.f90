module m_bmin_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bmin_types
    use m_bmin_err
    use m_bmin_ifc
    implicit none
contains
pure function brent_minimize(fn, a, b, tol, max_it) result(res)
        procedure(scalar_fn) :: fn
        real(dp), intent(in) :: a, b, tol
        integer, intent(in) :: max_it
        type(bmin_res_t) :: res
        real(dp), parameter :: golden = 0.3819660112501051_dp
        real(dp), parameter :: zeps = 1.0e-12_dp
        real(dp) :: lo, hi, x, w, v, fx, fw, fv, d, e, u, fu
        real(dp) :: xm, tol1, tol2, p, q, r, etemp
        integer :: it
        lo = min(a, b)
        hi = max(a, b)
        if (hi <= lo) then
            res = bmin_res_t(lo, fn(lo), 0)
            return
        end if
        x = lo + golden * (hi - lo)
        w = x
        v = x
        fx = fn(x)
        fw = fx
        fv = fx
        d = 0.0_dp
        e = 0.0_dp
        do it = 1, max_it
            xm = 0.5_dp * (lo + hi)
            tol1 = tol * abs(x) + zeps
            tol2 = 2.0_dp * tol1
            if (abs(x - xm) <= tol2 - 0.5_dp * (hi - lo)) then
                res = bmin_res_t(x, fx, it)
                return
            end if
            if (abs(e) > tol1) then
                r = (x - w) * (fx - fv)
                q = (x - v) * (fx - fw)
                p = (x - v) * q - (x - w) * r
                q = 2.0_dp * (q - r)
                if (q > 0.0_dp) p = -p
                q = abs(q)
                etemp = e
                e = d
                if (abs(p) >= abs(0.5_dp * q * etemp) .or. p <= q * (lo - x) .or. p >= q * (hi - x)) then
                    if (x >= xm) then
                        e = lo - x
                    else
                        e = hi - x
                    end if
                    d = golden * e
                else
                    d = p / q
                    u = x + d
                    if (u - lo < tol2 .or. hi - u < tol2) then
                        d = sign(tol1, xm - x)
                    end if
                end if
            else
                if (x >= xm) then
                    e = lo - x
                else
                    e = hi - x
                end if
                d = golden * e
            end if
            if (abs(d) >= tol1) then
                u = x + d
            else
                u = x + sign(tol1, d)
            end if
            fu = fn(u)
            if (fu <= fx) then
                if (u >= x) then
                    lo = x
                else
                    hi = x
                end if
                v = w
                fv = fw
                w = x
                fw = fx
                x = u
                fx = fu
            else
                if (u < x) then
                    lo = u
                else
                    hi = u
                end if
                if (fu <= fw .or. w == x) then
                    v = w
                    fv = fw
                    w = u
                    fw = fu
                else if (fu <= fv .or. v == x .or. v == w) then
                    v = u
                    fv = fu
                end if
            end if
        end do
        res = bmin_res_t(x, fx, max_it)
    end function brent_minimize
end module m_bmin_core

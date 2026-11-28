module m_brent_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_brent_types
    use m_brent_err
    use m_brent_ifc
    implicit none
contains
pure function brent_root(fn, a, b, tol, max_it) result(res)
        procedure(scalar_fn) :: fn
        real(dp), intent(in) :: a, b, tol
        integer, intent(in) :: max_it
        type(brent_res_t) :: res
        real(dp) :: xa, xb, xc, fa, fb, fc, d, e, p, q, r, s, tol1, xm
        integer :: it
        xa = a
        xb = b
        fa = fn(xa)
        fb = fn(xb)
        if (fa * fb > 0.0_dp) then
            res = brent_res_t(0.5_dp * (xa + xb), fn(0.5_dp * (xa + xb)), 0)
            return
        end if
        xc = xa
        fc = fa
        d = xb - xa
        e = d
        do it = 1, max_it
            if ((fb > 0.0_dp .and. fc > 0.0_dp) .or. (fb < 0.0_dp .and. fc < 0.0_dp)) then
                xc = xa
                fc = fa
                d = xb - xa
                e = d
            end if
            if (abs(fc) < abs(fb)) then
                xa = xb
                xb = xc
                xc = xa
                fa = fb
                fb = fc
                fc = fa
            end if
            tol1 = 2.0_dp * epsilon(1.0_dp) * abs(xb) + 0.5_dp * tol
            xm = 0.5_dp * (xc - xb)
            if (abs(xm) <= tol1 .or. abs(fb) <= 0.0_dp) then
                res = brent_res_t(xb, fb, it)
                return
            end if
            if (abs(e) >= tol1 .and. abs(fa) > abs(fb)) then
                s = fb / fa
                if (abs(xa - xc) <= 0.0_dp) then
                    p = 2.0_dp * xm * s
                    q = 1.0_dp - s
                else
                    q = fa / fc
                    r = fb / fc
                    p = s * (2.0_dp * xm * q * (q - r) - (xb - xa) * (r - 1.0_dp))
                    q = (q - 1.0_dp) * (r - 1.0_dp) * (s - 1.0_dp)
                end if
                if (p > 0.0_dp) q = -q
                p = abs(p)
                if (2.0_dp * p < min(3.0_dp * xm * q - abs(tol1 * q), abs(e * q))) then
                    e = d
                    d = p / q
                else
                    d = xm
                    e = d
                end if
            else
                d = xm
                e = d
            end if
            xa = xb
            fa = fb
            if (abs(d) > tol1) then
                xb = xb + d
            else
                xb = xb + sign(tol1, xm)
            end if
            fb = fn(xb)
        end do
        res = brent_res_t(xb, fb, max_it)
    end function brent_root
end module m_brent_core

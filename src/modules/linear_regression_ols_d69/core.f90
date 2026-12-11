module m_ols69_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ols69_types
    use m_ols69_err
    use m_ols69_ifc
    implicit none
contains
pure function ols_fit(xs, ys) result(res)
        real(dp), intent(in) :: xs(:), ys(:)
        type(ols_res_t) :: res
        real(dp) :: sx, sy, sxx, sxy, den
        integer :: i, n
        n = size(xs)
        res%slope = 0.0_dp
        res%intercept = 0.0_dp
        res%n = 0
        res%ok = .false.
        if (n < 2) return
        if (size(ys) /= n) return
        sx = 0.0_dp
        sy = 0.0_dp
        sxx = 0.0_dp
        sxy = 0.0_dp
        do i = 1, n
            sx = sx + xs(i)
            sy = sy + ys(i)
            sxx = sxx + xs(i) * xs(i)
            sxy = sxy + xs(i) * ys(i)
        end do
        den = real(n, dp) * sxx - sx * sx
        if (abs(den) < 1.0e-30_dp) return
        res%slope = (real(n, dp) * sxy - sx * sy) / den
        res%intercept = (sy - res%slope * sx) / real(n, dp)
        res%n = n
        res%ok = .true.
    end function ols_fit

    pure function ols_demo() result(s)
        real(dp) :: s
        type(ols_res_t) :: r
        r = ols_fit([0.0_dp, 1.0_dp, 2.0_dp], [1.0_dp, 3.0_dp, 5.0_dp])
        s = r%slope + r%intercept + real(r%n, dp)
    end function ols_demo
end module m_ols69_core

module m_hct68_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hct68_types
    use m_hct68_err
    use m_hct68_ifc
    implicit none
contains
pure function hermite_cubic(x0, x1, y0, y1, d0, d1, xq) result(val)
        real(dp), intent(in) :: x0, x1, y0, y1, d0, d1, xq
        real(dp) :: val, t, dx, t2, t3, h00, h10, h01, h11
        dx = x1 - x0
        if (abs(dx) < 1.0e-300_dp) then
            val = y0
            return
        end if
        t = (xq - x0) / dx
        t2 = t * t
        t3 = t2 * t
        h00 = 2.0_dp * t3 - 3.0_dp * t2 + 1.0_dp
        h10 = t3 - 2.0_dp * t2 + t
        h01 = -2.0_dp * t3 + 3.0_dp * t2
        h11 = t3 - t2
        val = h00 * y0 + h10 * dx * d0 + h01 * y1 + h11 * dx * d1
    end function hermite_cubic

    pure function hermite_demo() result(s)
        real(dp) :: s
        s = hermite_cubic(0.0_dp, 1.0_dp, 0.0_dp, 1.0_dp, 0.0_dp, 3.0_dp, 0.5_dp)
    end function hermite_demo
end module m_hct68_core

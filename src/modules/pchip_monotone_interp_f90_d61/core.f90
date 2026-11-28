module m_pchip_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pchip_types
    use m_pchip_err
    use m_pchip_ifc
    implicit none
contains
pure function pchip_eval(xk, yk, xq) result(v)
        real(dp), intent(in) :: xk(:), yk(:), xq
        real(dp) :: v
        real(dp) :: h(size(xk) - 1), delta(size(xk) - 1), d(size(xk))
        real(dp) :: w1, w2, hh, t, h00, h10, h01, h11
        integer :: n, i, k
        n = size(xk)
        do i = 1, n - 1
            h(i) = xk(i + 1) - xk(i)
            delta(i) = (yk(i + 1) - yk(i)) / h(i)
        end do
        if (n == 2) then
            d(1) = delta(1)
            d(2) = delta(1)
        else
            d(1) = ((2.0_dp * h(1) + h(2)) * delta(1) - h(1) * delta(2)) / (h(1) + h(2))
            if (d(1) * delta(1) <= 0.0_dp) d(1) = 0.0_dp
            if (abs(d(1)) > 3.0_dp * abs(delta(1))) d(1) = 3.0_dp * delta(1)
            d(n) = ((2.0_dp * h(n - 1) + h(n - 2)) * delta(n - 1) - h(n - 1) * delta(n - 2)) / (h(n - 1) + h(n - 2))
            if (d(n) * delta(n - 1) <= 0.0_dp) d(n) = 0.0_dp
            if (abs(d(n)) > 3.0_dp * abs(delta(n - 1))) d(n) = 3.0_dp * delta(n - 1)
            do i = 2, n - 1
                if (delta(i - 1) * delta(i) <= 0.0_dp) then
                    d(i) = 0.0_dp
                else
                    w1 = 2.0_dp * h(i) + h(i - 1)
                    w2 = h(i) + 2.0_dp * h(i - 1)
                    d(i) = (w1 + w2) / (w1 / delta(i - 1) + w2 / delta(i))
                end if
            end do
        end if
        if (xq <= xk(1)) then
            v = yk(1)
            return
        end if
        if (xq >= xk(n)) then
            v = yk(n)
            return
        end if
        k = 1
        do i = 1, n - 1
            if (xq >= xk(i) .and. xq <= xk(i + 1)) then
                k = i
                exit
            end if
        end do
        hh = xk(k + 1) - xk(k)
        t = (xq - xk(k)) / hh
        h00 = 2.0_dp * t ** 3 - 3.0_dp * t ** 2 + 1.0_dp
        h10 = t ** 3 - 2.0_dp * t ** 2 + t
        h01 = -2.0_dp * t ** 3 + 3.0_dp * t ** 2
        h11 = t ** 3 - t ** 2
        v = h00 * yk(k) + h10 * hh * d(k) + h01 * yk(k + 1) + h11 * hh * d(k + 1)
    end function pchip_eval
end module m_pchip_core

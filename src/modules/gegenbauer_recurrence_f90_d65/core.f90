module m_gc65_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gc65_types
    use m_gc65_err
    use m_gc65_ifc
    implicit none
contains
pure function gegenbauer_cn(n, lam, x) result(v)
        integer, intent(in) :: n
        real(dp), intent(in) :: lam, x
        real(dp) :: v, c0, c1, ck
        integer :: k
        if (n == 0) then
            v = 1.0_dp
            return
        else if (n == 1) then
            v = 2.0_dp * lam * x
            return
        end if
        c0 = 1.0_dp
        c1 = 2.0_dp * lam * x
        do k = 2, n
            ck = (2.0_dp * real(k, dp) + 2.0_dp * lam - 2.0_dp) * x * c1
            ck = ck - (real(k, dp) + 2.0_dp * lam - 2.0_dp) * c0
            ck = ck / real(k, dp)
            c0 = c1
            c1 = ck
        end do
        v = c1
    end function gegenbauer_cn

    pure function gegenbauer_series(coeff, lam, x) result(s)
        real(dp), intent(in) :: coeff(0:), lam, x
        real(dp) :: s, c0, c1, ck
        integer :: k, m
        m = ubound(coeff, 1)
        s = coeff(0)
        if (m >= 1) then
            c0 = 1.0_dp
            c1 = 2.0_dp * lam * x
            s = s + coeff(1) * c1
            do k = 2, m
                ck = (2.0_dp * real(k, dp) + 2.0_dp * lam - 2.0_dp) * x * c1
                ck = ck - (real(k, dp) + 2.0_dp * lam - 2.0_dp) * c0
                ck = ck / real(k, dp)
                s = s + coeff(k) * ck
                c0 = c1
                c1 = ck
            end do
        end if
    end function gegenbauer_series

    pure function gegenbauer_demo() result(s)
        real(dp) :: s
        s = gegenbauer_cn(9, 1.5_dp, 0.3_dp) + gegenbauer_cn(6, 0.5_dp, -0.4_dp)
    end function gegenbauer_demo
end module m_gc65_core

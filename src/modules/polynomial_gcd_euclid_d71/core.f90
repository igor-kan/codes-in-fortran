module m_pge71_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pge71_types
    use m_pge71_err
    use m_pge71_ifc
    implicit none
contains
pure function poly_trim(p) result(r)
        type(poly_res_t), intent(in) :: p
        type(poly_res_t) :: r
        integer :: i
        r = p
        i = 12
        do while (i >= 0)
            if (abs(r%c(i)) > 1.0e-12_dp) exit
            r%c(i) = 0.0_dp
            i = i - 1
        end do
        r%deg = i
    end function poly_trim

    pure function poly_rem(a, b) result(r)
        type(poly_res_t), intent(in) :: a, b
        type(poly_res_t) :: r, bb
        real(dp) :: factor
        integer :: k, shift
        r = poly_trim(a)
        bb = poly_trim(b)
        if (bb%deg < 0) then
            r%deg = -1
            r%c = 0.0_dp
            return
        end if
        do while (r%deg >= bb%deg .and. r%deg >= 0)
            factor = r%c(r%deg) / bb%c(bb%deg)
            shift = r%deg - bb%deg
            do k = 0, bb%deg
                r%c(k + shift) = r%c(k + shift) - factor * bb%c(k)
            end do
            r = poly_trim(r)
        end do
    end function poly_rem

    pure function poly_gcd(a, b) result(g)
        type(poly_res_t), intent(in) :: a, b
        type(poly_res_t) :: g, aa, bb, rr
        real(dp) :: scale
        integer :: k
        aa = poly_trim(a)
        bb = poly_trim(b)
        do while (bb%deg >= 0)
            rr = poly_rem(aa, bb)
            aa = bb
            bb = rr
        end do
        g = poly_trim(aa)
        if (g%deg >= 0) then
            scale = g%c(g%deg)
            if (abs(scale) > 1.0e-15_dp) then
                do k = 0, g%deg
                    g%c(k) = g%c(k) / scale
                end do
                g = poly_trim(g)
            end if
        end if
    end function poly_gcd

    pure function pge_demo() result(s)
        real(dp) :: s
        type(poly_res_t) :: a, b, g
        a%c = 0.0_dp
        a%deg = 2
        a%c(0) = -1.0_dp
        a%c(2) = 1.0_dp
        b%c = 0.0_dp
        b%deg = 1
        b%c(0) = -1.0_dp
        b%c(1) = 1.0_dp
        g = poly_gcd(a, b)
        s = real(g%deg, dp) + g%c(0) + g%c(1)
    end function pge_demo
end module m_pge71_core

module m_js7_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_js7_types
    use m_js7_err
    use m_js7_ifc
    implicit none
contains
pure function jacobi_symbol(a_in, n_in) result(res)
        integer, intent(in) :: a_in, n_in
        type(jacobi_res_t) :: res
        integer :: aa, nn, tmp, s
        res%a = a_in
        res%n = n_in
        res%value = 0
        if (n_in <= 0 .or. mod(n_in, 2) == 0) return
        aa = mod(a_in, n_in)
        if (aa < 0) aa = aa + n_in
        nn = n_in
        s = 1
        do while (aa /= 0)
            do while (mod(aa, 2) == 0)
                aa = aa / 2
                if (mod(nn, 8) == 3 .or. mod(nn, 8) == 5) s = -s
            end do
            tmp = aa
            aa = nn
            nn = tmp
            if (mod(aa, 4) == 3 .and. mod(nn, 4) == 3) s = -s
            aa = mod(aa, nn)
        end do
        if (nn == 1) then
            res%value = s
        else
            res%value = 0
        end if
    end function jacobi_symbol

    pure function js7_demo() result(s)
        real(dp) :: s
        type(jacobi_res_t) :: r
        r = jacobi_symbol(2, 7)
        s = real(r%value + r%n, dp)
    end function js7_demo
end module m_js7_core

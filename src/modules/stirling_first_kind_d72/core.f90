module m_stf72_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_stf72_types
    use m_stf72_err
    use m_stf72_ifc
    implicit none
contains
pure function stirling_first(n, k) result(res)
        integer, intent(in) :: n, k
        type(stir1_res_t) :: res
        integer :: tab(0:12, 0:12)
        integer :: i, j
        res%n = n
        res%k = k
        res%value = 0
        if (n < 0 .or. n > 12 .or. k < 0 .or. k > n) return
        tab = 0
        tab(0, 0) = 1
        do i = 1, n
            do j = 1, i
                tab(i, j) = tab(i - 1, j - 1) - (i - 1) * tab(i - 1, j)
            end do
        end do
        res%value = tab(n, k)
    end function stirling_first

    pure function stf_demo() result(s)
        real(dp) :: s
        type(stir1_res_t) :: r
        r = stirling_first(5, 2)
        s = real(abs(r%value), dp) + real(r%n, dp)
    end function stf_demo
end module m_stf72_core

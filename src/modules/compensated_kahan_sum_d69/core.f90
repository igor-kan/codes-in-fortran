module m_cks69_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_cks69_types
    use m_cks69_err
    use m_cks69_ifc
    implicit none
contains
pure function neumaier_sum(xs) result(res)
        real(dp), intent(in) :: xs(:)
        type(ksum_res_t) :: res
        real(dp) :: s, c, t
        integer :: i, n
        n = size(xs)
        s = 0.0_dp
        c = 0.0_dp
        do i = 1, n
            t = s + xs(i)
            if (abs(s) >= abs(xs(i))) then
                c = c + ((s - t) + xs(i))
            else
                c = c + ((xs(i) - t) + s)
            end if
            s = t
        end do
        res%total = s + c
        res%comp = c
        res%n = n
    end function neumaier_sum

    pure function ksum_demo() result(s)
        real(dp) :: s
        type(ksum_res_t) :: r
        r = neumaier_sum([1.0e16_dp, 1.0_dp, -1.0e16_dp])
        s = r%total + r%comp + real(r%n, dp)
    end function ksum_demo
end module m_cks69_core

module m_ber72_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ber72_types
    use m_ber72_err
    use m_ber72_ifc
    implicit none
contains
pure function bernoulli_number(n) result(res)
        integer, intent(in) :: n
        type(bern_res_t) :: res
        real(dp) :: a(0:32)
        integer :: m, j
        res%n = n
        if (n < 0 .or. n > 32) then
            res%b = 0.0_dp
            return
        end if
        do m = 0, n
            a(m) = 1.0_dp / real(m + 1, dp)
            do j = m, 1, -1
                a(j - 1) = real(j, dp) * (a(j - 1) - a(j))
            end do
        end do
        res%b = a(0)
    end function bernoulli_number

    pure function ber_demo() result(s)
        real(dp) :: s
        type(bern_res_t) :: r
        r = bernoulli_number(6)
        s = r%b * 42.0_dp + real(r%n, dp)
    end function ber_demo
end module m_ber72_core

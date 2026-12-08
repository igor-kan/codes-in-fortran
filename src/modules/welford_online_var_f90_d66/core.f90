module m_wf66_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_wf66_types
    use m_wf66_err
    use m_wf66_ifc
    implicit none
contains
pure function welford_update(acc, x) result(res)
        type(welford_t), intent(in) :: acc
        real(dp), intent(in) :: x
        type(welford_t) :: res
        real(dp) :: delta
        res%n = acc%n + 1
        delta = x - acc%mean
        res%mean = acc%mean + delta / real(res%n, dp)
        res%m2 = acc%m2 + delta * (x - res%mean)
        if (res%n > 1) then
            res%variance = res%m2 / real(res%n - 1, dp)
        else
            res%variance = 0.0_dp
        end if
    end function welford_update

    pure function welford_stats(v) result(res)
        real(dp), intent(in) :: v(:)
        type(welford_t) :: res
        integer :: i
        res = welford_t(0.0_dp, 0.0_dp, 0.0_dp, 0)
        do i = 1, size(v)
            res = welford_update(res, v(i))
        end do
    end function welford_stats

    pure function welford_combine(a, b) result(res)
        type(welford_t), intent(in) :: a, b
        type(welford_t) :: res
        real(dp) :: n, delta
        if (a%n == 0) then
            res = b
            return
        end if
        if (b%n == 0) then
            res = a
            return
        end if
        n = real(a%n + b%n, dp)
        delta = b%mean - a%mean
        res%n = a%n + b%n
        res%mean = a%mean + delta * real(b%n, dp) / n
        res%m2 = a%m2 + b%m2 + delta * delta * real(a%n, dp) * real(b%n, dp) / n
        if (res%n > 1) then
            res%variance = res%m2 / real(res%n - 1, dp)
        else
            res%variance = 0.0_dp
        end if
    end function welford_combine

    pure function welford_demo() result(s)
        real(dp) :: s
        type(welford_t) :: w
        real(dp) :: v(6)
        v = [1.0_dp, 4.0_dp, 9.0_dp, 16.0_dp, 25.0_dp, 36.0_dp]
        w = welford_stats(v)
        s = w%mean + w%variance + w%m2 + real(w%n, dp)
    end function welford_demo
end module m_wf66_core

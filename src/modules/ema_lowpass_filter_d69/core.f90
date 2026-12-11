module m_ema69_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ema69_types
    use m_ema69_err
    use m_ema69_ifc
    implicit none
contains
pure function ema_filter(xs, alpha) result(res)
        real(dp), intent(in) :: xs(:), alpha
        type(ema_res_t) :: res
        real(dp) :: y
        integer :: i, n
        n = size(xs)
        if (n < 1) then
            res%last = 0.0_dp
            res%alpha = alpha
            res%n = 0
            return
        end if
        y = xs(1)
        do i = 2, n
            y = alpha * xs(i) + (1.0_dp - alpha) * y
        end do
        res%last = y
        res%alpha = alpha
        res%n = n
    end function ema_filter

    pure function ema_demo() result(s)
        real(dp) :: s
        type(ema_res_t) :: r
        r = ema_filter([1.0_dp, 1.0_dp, 1.0_dp, 1.0_dp], 0.5_dp)
        s = r%last + r%alpha + real(r%n, dp)
    end function ema_demo
end module m_ema69_core

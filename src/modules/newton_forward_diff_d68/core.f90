module m_fwd68_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_fwd68_types
    use m_fwd68_err
    use m_fwd68_ifc
    implicit none
contains
pure function forward_eval(x0, h, ys, xq) result(res)
        real(dp), intent(in) :: x0, h, xq
        real(dp), intent(in) :: ys(:)
        type(forward_res_t) :: res
        real(dp), allocatable :: d(:)
        real(dp) :: t, value, binom
        integer :: n, k, i
        n = size(ys)
        res%value = 0.0_dp
        res%nodes = 0
        if (n < 1) return
        if (abs(h) < 1.0e-300_dp) then
            res%value = ys(1)
            res%nodes = n
            return
        end if
        allocate(d(n))
        d = ys
        do k = 1, n - 1
            do i = n, k + 1, -1
                d(i) = d(i) - d(i - 1)
            end do
        end do
        t = (xq - x0) / h
        value = d(1)
        binom = 1.0_dp
        do k = 1, n - 1
            binom = binom * (t - real(k - 1, dp)) / real(k, dp)
            value = value + binom * d(k + 1)
        end do
        res%value = value
        res%nodes = n
    end function forward_eval

    pure function forward_demo() result(s)
        real(dp) :: s
        type(forward_res_t) :: r
        r = forward_eval(0.0_dp, 1.0_dp, [1.0_dp, 4.0_dp, 9.0_dp], 3.0_dp)
        s = r%value + real(r%nodes, dp)
    end function forward_demo
end module m_fwd68_core

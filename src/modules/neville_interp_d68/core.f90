module m_nvl68_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_nvl68_types
    use m_nvl68_err
    use m_nvl68_ifc
    implicit none
contains
pure function neville_eval(xs, ys, xq) result(val)
        real(dp), intent(in) :: xs(:), ys(:), xq
        real(dp) :: val
        real(dp), allocatable :: tab(:)
        integer :: n, k, i
        n = size(xs)
        if (n < 1) then
            val = 0.0_dp
            return
        end if
        allocate(tab(n))
        tab = ys(1:n)
        do k = 1, n - 1
            do i = n, k + 1, -1
                tab(i) = ((xq - xs(i - k)) * tab(i) - (xq - xs(i)) * tab(i - 1)) / &
                         (xs(i) - xs(i - k))
            end do
        end do
        val = tab(n)
    end function neville_eval

    pure function neville_demo() result(s)
        real(dp) :: s
        real(dp) :: xs(3), ys(3)
        xs = [0.0_dp, 1.0_dp, 2.0_dp]
        ys = [1.0_dp, 4.0_dp, 9.0_dp]
        s = neville_eval(xs, ys, 3.0_dp)
    end function neville_demo
end module m_nvl68_core

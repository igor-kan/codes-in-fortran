module m_wh64_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_wh64_types
    use m_wh64_err
    use m_wh64_ifc
    implicit none
contains
pure subroutine fwht_inplace(a)
        real(dp), intent(inout) :: a(:)
        integer :: n, h, i, j
        real(dp) :: x, y
        n = size(a)
        if (n <= 1) return
        h = 1
        do while (h < n)
            do i = 1, n, 2 * h
                do j = i, i + h - 1
                    x = a(j)
                    y = a(j + h)
                    a(j) = x + y
                    a(j + h) = x - y
                end do
            end do
            h = 2 * h
        end do
    end subroutine fwht_inplace

    pure function fwht_forward(v) result(res)
        real(dp), intent(in) :: v(:)
        type(fwht_res_t) :: res
        integer :: n
        n = size(v)
        allocate(res%data(n))
        res%data = v
        res%n = n
        call fwht_inplace(res%data)
    end function fwht_forward

    pure function fwht_inverse(v) result(res)
        real(dp), intent(in) :: v(:)
        type(fwht_res_t) :: res
        integer :: n
        n = size(v)
        allocate(res%data(n))
        res%data = v
        res%n = n
        call fwht_inplace(res%data)
        if (n > 0) res%data = res%data / real(n, dp)
    end function fwht_inverse

    pure function fwht_demo(v) result(s)
        real(dp), intent(in) :: v(:)
        real(dp) :: s
        type(fwht_res_t) :: r
        r = fwht_forward(v)
        s = r%data(1)
    end function fwht_demo
end module m_wh64_core

module m_gr64_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gr64_types
    use m_gr64_err
    use m_gr64_ifc
    implicit none
contains
pure function poly_mul(a, b) result(c)
        real(dp), intent(in) :: a(:), b(:)
        real(dp), allocatable :: c(:)
        integer :: i, j
        allocate(c(size(a) + size(b) - 1))
        c = 0.0_dp
        do i = 1, size(a)
            do j = 1, size(b)
                c(i + j - 1) = c(i + j - 1) + a(i) * b(j)
            end do
        end do
    end function poly_mul

    pure function graeffe_square(coeff) result(out)
        real(dp), intent(in) :: coeff(:)
        real(dp), allocatable :: out(:)
        real(dp), allocatable :: even(:), odd(:), sq_even(:), sq_odd(:)
        integer :: n, ne, no, i
        n = size(coeff) - 1
        ne = n / 2 + 1
        no = (n + 1) / 2
        allocate(even(ne), odd(no))
        do i = 1, ne
            even(i) = coeff(2 * i - 1)
        end do
        do i = 1, no
            odd(i) = coeff(2 * i)
        end do
        sq_even = poly_mul(even, even)
        sq_odd = poly_mul(odd, odd)
        allocate(out(max(size(sq_even), size(sq_odd) + 1)))
        out = 0.0_dp
        do i = 1, size(sq_even)
            out(i) = out(i) + sq_even(i)
        end do
        do i = 1, size(sq_odd)
            out(i + 1) = out(i + 1) - sq_odd(i)
        end do
    end function graeffe_square

    pure function graeffe_iterate(coeff0, steps) result(out)
        real(dp), intent(in) :: coeff0(:)
        integer, intent(in) :: steps
        real(dp), allocatable :: out(:)
        real(dp), allocatable :: cur(:)
        integer :: k
        allocate(cur(size(coeff0)))
        cur = coeff0
        do k = 1, steps
            cur = graeffe_square(cur)
            cur = cur / cur(1)
        end do
        allocate(out(size(cur)))
        out = cur
    end function graeffe_iterate

    pure function graeffe_demo(v) result(s)
        real(dp), intent(in) :: v(:)
        real(dp) :: s
        real(dp), allocatable :: d(:)
        d = graeffe_iterate(v, 2)
        s = d(1)
    end function graeffe_demo
end module m_gr64_core

module m_sg63_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sg63_types
    use m_sg63_err
    use m_sg63_ifc
    implicit none
contains
pure function solve_linear(a0, b0) result(x)
        real(dp), intent(in) :: a0(:, :), b0(:)
        real(dp), allocatable :: x(:)
        real(dp), allocatable :: a(:, :), b(:)
        real(dp) :: factor, s, tmp
        integer :: n, i, j, k, piv
        n = size(b0)
        allocate(a(n, n), b(n), x(n))
        a = a0
        b = b0
        x = 0.0_dp
        do k = 1, n
            piv = k
            do i = k + 1, n
                if (abs(a(i, k)) > abs(a(piv, k))) piv = i
            end do
            if (piv /= k) then
                do j = 1, n
                    tmp = a(k, j)
                    a(k, j) = a(piv, j)
                    a(piv, j) = tmp
                end do
                tmp = b(k)
                b(k) = b(piv)
                b(piv) = tmp
            end if
            do i = k + 1, n
                if (abs(a(k, k)) > tiny(1.0_dp)) then
                    factor = a(i, k) / a(k, k)
                    do j = k, n
                        a(i, j) = a(i, j) - factor * a(k, j)
                    end do
                    b(i) = b(i) - factor * b(k)
                end if
            end do
        end do
        do i = n, 1, -1
            s = b(i)
            do j = i + 1, n
                s = s - a(i, j) * x(j)
            end do
            if (abs(a(i, i)) > tiny(1.0_dp)) x(i) = s / a(i, i)
        end do
    end function solve_linear

    pure function sg_coefs(h, p) result(a)
        integer, intent(in) :: h, p
        real(dp), allocatable :: a(:)
        real(dp), allocatable :: m(:, :), rhs(:), z(:)
        integer :: k, l1, l2, w
        w = 2 * h + 1
        allocate(a(w))
        a = 0.0_dp
        if (h < 0 .or. p < 0) return
        allocate(m(p + 1, p + 1), rhs(p + 1), z(p + 1))
        m = 0.0_dp
        rhs = 0.0_dp
        rhs(1) = 1.0_dp
        do k = -h, h
            do l1 = 0, p
                do l2 = 0, p
                    m(l1 + 1, l2 + 1) = m(l1 + 1, l2 + 1) + real(k, dp)**(l1 + l2)
                end do
            end do
        end do
        z = solve_linear(m, rhs)
        do k = -h, h
            do l1 = 0, p
                a(k + h + 1) = a(k + h + 1) + z(l1 + 1) * real(k, dp)**l1
            end do
        end do
    end function sg_coefs

    pure function sg_smooth(y, h, p) result(res)
        real(dp), intent(in) :: y(:)
        integer, intent(in) :: h, p
        type(sg_res_t) :: res
        real(dp) :: s
        integer :: n, w, i, k
        n = size(y)
        w = 2 * h + 1
        allocate(res%coef(w))
        res%coef = sg_coefs(h, p)
        allocate(res%smoothed(n))
        res%smoothed = y
        if (n >= w .and. h >= 0) then
            do i = h + 1, n - h
                s = 0.0_dp
                do k = -h, h
                    s = s + res%coef(k + h + 1) * y(i + k)
                end do
                res%smoothed(i) = s
            end do
        end if
    end function sg_smooth

    pure function sg_demo(y) result(s)
        real(dp), intent(in) :: y(:)
        real(dp) :: s
        type(sg_res_t) :: r
        r = sg_smooth(y, 1, 2)
        s = sum(r%smoothed)
    end function sg_demo
end module m_sg63_core

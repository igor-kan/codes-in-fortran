module m_qr62_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_qr62_types
    use m_qr62_err
    use m_qr62_ifc
    implicit none
contains
pure function lstsq_qr(a, b) result(res)
        real(dp), intent(in) :: a(:, :), b(:)
        type(qr_ls_t) :: res
        real(dp), allocatable :: r(:, :), qtb(:), v(:), coef(:)
        real(dp) :: alpha, vnorm2, w
        integer :: m, n, k, j, i
        m = size(a, 1)
        n = size(a, 2)
        allocate(r(m, n), qtb(m), v(m))
        r = a
        qtb = b
        res%rank = 0
        do k = 1, n
            v = 0.0_dp
            v(k:m) = r(k:m, k)
            alpha = -sign(norm2(v(k:m)), r(k, k))
            v(k) = v(k) - alpha
            vnorm2 = dot_product(v(k:m), v(k:m))
            if (vnorm2 <= tiny(1.0_dp)) cycle
            do j = k, n
                w = dot_product(v(k:m), r(k:m, j))
                r(k:m, j) = r(k:m, j) - (2.0_dp * w / vnorm2) * v(k:m)
            end do
            w = dot_product(v(k:m), qtb(k:m))
            qtb(k:m) = qtb(k:m) - (2.0_dp * w / vnorm2) * v(k:m)
            res%rank = res%rank + 1
        end do
        allocate(coef(n))
        coef = 0.0_dp
        if (res%rank == n) then
            do i = n, 1, -1
                w = qtb(i)
                do j = i + 1, n
                    w = w - r(i, j) * coef(j)
                end do
                if (abs(r(i, i)) > tiny(1.0_dp)) then
                    coef(i) = w / r(i, i)
                else
                    coef(i) = 0.0_dp
                end if
            end do
        end if
        allocate(res%coef(n))
        res%coef = coef
        allocate(res%rmat(n, n))
        res%rmat = r(1:n, 1:n)
    end function lstsq_qr

    pure function lstsq_demo(a, b) result(c1)
        real(dp), intent(in) :: a(:, :), b(:)
        real(dp) :: c1
        type(qr_ls_t) :: r
        r = lstsq_qr(a, b)
        c1 = r%coef(1)
    end function lstsq_demo
end module m_qr62_core

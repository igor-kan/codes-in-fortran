module m_ck66_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ck66_types
    use m_ck66_err
    use m_ck66_ifc
    implicit none
contains
pure function chol_factor(a) result(res)
        real(dp), intent(in) :: a(:, :)
        type(chol_res_t) :: res
        real(dp) :: s
        integer :: n, i, j
        n = size(a, 1)
        allocate(res%L(n, n))
        res%L = 0.0_dp
        res%ok = .false.
        res%resid = huge(1.0_dp)
        if (size(a, 2) /= n) return
        do j = 1, n
            s = a(j, j) - sum(res%L(j, 1:j - 1) ** 2)
            if (s <= 0.0_dp) return
            res%L(j, j) = sqrt(s)
            do i = j + 1, n
                s = a(i, j) - sum(res%L(i, 1:j - 1) * res%L(j, 1:j - 1))
                res%L(i, j) = s / res%L(j, j)
            end do
        end do
        res%ok = .true.
        res%resid = maxval(abs(matmul(res%L, transpose(res%L)) - a))
    end function chol_factor

    pure function chol_update(a, L, v, sigma) result(res)
        real(dp), intent(in) :: a(:, :), L(:, :), v(:), sigma
        type(chol_res_t) :: res
        real(dp), allocatable :: x(:)
        real(dp) :: r, c, s, val
        integer :: n, k, j
        n = size(L, 1)
        allocate(x(n))
        allocate(res%L(n, n))
        x = v(1:n)
        res%L = L
        res%ok = .false.
        res%resid = huge(1.0_dp)
        do k = 1, n
            if (res%L(k, k) <= 0.0_dp) return
            val = res%L(k, k) ** 2 + sigma * x(k) ** 2
            if (val <= 0.0_dp) return
            r = sqrt(val)
            c = r / res%L(k, k)
            s = x(k) / res%L(k, k)
            res%L(k, k) = r
            do j = k + 1, n
                res%L(j, k) = (res%L(j, k) + sigma * s * x(j)) / c
                x(j) = c * x(j) - s * res%L(j, k)
            end do
        end do
        res%ok = .true.
        res%resid = maxval(abs(matmul(res%L, transpose(res%L)) &
            - (a + sigma * spread(v(1:n), 2, n) * spread(v(1:n), 1, n))))
    end function chol_update

    pure function chol_demo() result(s)
        real(dp) :: s
        real(dp) :: a(3, 3), v(3)
        type(chol_res_t) :: f, u
        a = reshape([4.0_dp, 12.0_dp, -16.0_dp, 12.0_dp, 37.0_dp, -43.0_dp, &
                     -16.0_dp, -43.0_dp, 98.0_dp], [3, 3])
        v = [1.0_dp, 0.0_dp, 0.0_dp]
        f = chol_factor(a)
        u = chol_update(a, f%L, v, 1.0_dp)
        s = f%resid + u%resid
    end function chol_demo
end module m_ck66_core

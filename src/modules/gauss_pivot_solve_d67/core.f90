module m_gs67_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gs67_types
    use m_gs67_err
    use m_gs67_ifc
    implicit none
contains
pure function gauss_solve(a, b) result(res)
        real(dp), intent(in) :: a(:, :), b(:)
        type(gauss_res_t) :: res
        real(dp), allocatable :: m(:, :), rhs(:)
        real(dp) :: piv, factor, s
        integer :: n, i, j, k, p
        n = size(b)
        allocate(m(n, n), rhs(n), res%x(n))
        m = a(1:n, 1:n)
        rhs = b(1:n)
        res%x = 0.0_dp
        res%resid = huge(1.0_dp)
        res%ok = .true.
        do k = 1, n - 1
            p = k
            do i = k + 1, n
                if (abs(m(i, k)) > abs(m(p, k))) p = i
            end do
            if (abs(m(p, k)) < 1.0e-14_dp) then
                res%ok = .false.
                return
            end if
            if (p /= k) then
                do j = 1, n
                    s = m(k, j)
                    m(k, j) = m(p, j)
                    m(p, j) = s
                end do
                s = rhs(k)
                rhs(k) = rhs(p)
                rhs(p) = s
            end if
            piv = m(k, k)
            do i = k + 1, n
                factor = m(i, k) / piv
                m(i, k) = 0.0_dp
                do j = k + 1, n
                    m(i, j) = m(i, j) - factor * m(k, j)
                end do
                rhs(i) = rhs(i) - factor * rhs(k)
            end do
        end do
        if (abs(m(n, n)) < 1.0e-14_dp) then
            res%ok = .false.
            return
        end if
        do i = n, 1, -1
            s = rhs(i)
            do j = i + 1, n
                s = s - m(i, j) * res%x(j)
            end do
            res%x(i) = s / m(i, i)
        end do
        res%resid = maxval(abs(matmul(a(1:n, 1:n), res%x) - b(1:n)))
    end function gauss_solve

    pure function gauss_demo() result(s)
        real(dp) :: s
        real(dp) :: a(2, 2), b(2)
        type(gauss_res_t) :: r
        a = reshape([2.0_dp, 1.0_dp, 1.0_dp, 3.0_dp], [2, 2])
        b = [5.0_dp, 10.0_dp]
        r = gauss_solve(a, b)
        s = r%x(1) + r%x(2) + r%resid
    end function gauss_demo
end module m_gs67_core

module m_crt68_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_crt68_types
    use m_crt68_err
    use m_crt68_ifc
    implicit none
contains
pure function crout_solve(a, b) result(res)
        real(dp), intent(in) :: a(:, :), b(:)
        type(crout_res_t) :: res
        real(dp), allocatable :: l(:, :), u(:, :), y(:)
        real(dp) :: s
        integer :: n, i, j, k, p
        n = size(b)
        allocate(l(n, n), u(n, n), y(n), res%x(n))
        l = 0.0_dp
        u = 0.0_dp
        y = 0.0_dp
        res%x = 0.0_dp
        res%resid = huge(1.0_dp)
        res%ok = .false.
        do k = 1, n
            do i = k, n
                s = a(i, k)
                do p = 1, k - 1
                    s = s - l(i, p) * u(p, k)
                end do
                l(i, k) = s
            end do
            if (abs(l(k, k)) < 1.0e-14_dp) return
            u(k, k) = 1.0_dp
            do j = k + 1, n
                s = a(k, j)
                do p = 1, k - 1
                    s = s - l(k, p) * u(p, j)
                end do
                u(k, j) = s / l(k, k)
            end do
        end do
        do i = 1, n
            s = b(i)
            do p = 1, i - 1
                s = s - l(i, p) * y(p)
            end do
            y(i) = s / l(i, i)
        end do
        do i = n, 1, -1
            s = y(i)
            do p = i + 1, n
                s = s - u(i, p) * res%x(p)
            end do
            res%x(i) = s
        end do
        res%ok = .true.
        res%resid = maxval(abs(matmul(a, res%x) - b))
    end function crout_solve

    pure function crout_demo() result(s)
        real(dp) :: s
        real(dp) :: a(2, 2), b(2)
        type(crout_res_t) :: r
        a = reshape([2.0_dp, 1.0_dp, 1.0_dp, 3.0_dp], [2, 2])
        b = [5.0_dp, 10.0_dp]
        r = crout_solve(a, b)
        s = r%x(1) + r%x(2) + r%resid
    end function crout_demo
end module m_crt68_core

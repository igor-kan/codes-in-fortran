module m_bs65_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bs65_types
    use m_bs65_err
    use m_bs65_ifc
    implicit none
contains
pure function bairstow_factor(a, p0, q0, tol, max_it) result(res)
        real(dp), intent(in) :: a(:), p0, q0, tol
        integer, intent(in) :: max_it
        type(bairstow_res_t) :: res
        real(dp), allocatable :: b(:), c(:), d(:)
        real(dp) :: p, q, rx, r1, j11, j12, j21, j22, det, du, dq, scale
        integer :: n, i, it
        n = size(a) - 1
        p = p0
        q = q0
        res%resid = huge(1.0_dp)
        res%converged = .false.
        res%iters = 0
        if (n < 2) then
            res%u = p
            res%v = q
            res%resid = 0.0_dp
            res%converged = .true.
            return
        end if
        allocate(b(-2:n), c(-2:n), d(-2:n))
        do it = 1, max_it
            b(-2) = 0.0_dp
            b(-1) = 0.0_dp
            do i = 0, n
                b(i) = a(i + 1) - p * b(i - 1) - q * b(i - 2)
            end do
            c(-2) = 0.0_dp
            c(-1) = 0.0_dp
            d(-2) = 0.0_dp
            d(-1) = 0.0_dp
            do i = 0, n
                c(i) = -b(i - 1) - p * c(i - 1) - q * c(i - 2)
                d(i) = -b(i - 2) - p * d(i - 1) - q * d(i - 2)
            end do
            rx = b(n)
            r1 = b(n - 1) + p * b(n)
            j11 = c(n)
            j12 = d(n)
            j21 = c(n - 1) + b(n) + p * c(n)
            j22 = d(n - 1) + p * d(n)
            det = j11 * j22 - j12 * j21
            scale = 1.0_dp + abs(rx) + abs(r1)
            res%resid = max(abs(rx), abs(r1))
            res%iters = it
            if (res%resid <= tol * scale) then
                res%converged = .true.
                exit
            end if
            if (abs(det) < 1.0e-30_dp) exit
            du = (-rx * j22 + j12 * r1) / det
            dq = (-j11 * r1 + rx * j21) / det
            p = p + du
            q = q + dq
        end do
        res%u = p
        res%v = q
    end function bairstow_factor

    pure function bairstow_remainder(a, p, q) result(v)
        real(dp), intent(in) :: a(:), p, q
        real(dp) :: v
        real(dp) :: b(0:size(a) - 1)
        integer :: i, n
        n = size(a) - 1
        b(0) = a(1)
        if (n >= 1) b(1) = a(2) - p * b(0)
        do i = 2, n
            b(i) = a(i + 1) - p * b(i - 1) - q * b(i - 2)
        end do
        if (n >= 1) then
            v = sqrt(b(n) ** 2 + (b(n - 1) + p * b(n)) ** 2)
        else
            v = abs(b(0))
        end if
    end function bairstow_remainder

    pure function bairstow_demo() result(s)
        real(dp) :: s
        real(dp) :: a(4)
        type(bairstow_res_t) :: r
        a = [1.0_dp, -1.0_dp, -1.0_dp, -2.0_dp]
        r = bairstow_factor(a, 0.95_dp, 1.05_dp, 1.0e-12_dp, 50)
        s = r%resid + abs(r%u - 1.0_dp) + abs(r%v - 1.0_dp)
    end function bairstow_demo
end module m_bs65_core

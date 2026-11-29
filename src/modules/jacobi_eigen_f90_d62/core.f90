module m_jac62_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_jac62_types
    use m_jac62_err
    use m_jac62_ifc
    implicit none
contains
pure function jacobi_eigen(mat, tol, max_sweeps) result(res)
        real(dp), intent(in) :: mat(:, :), tol
        integer, intent(in) :: max_sweeps
        type(jacobi_res_t) :: res
        real(dp), allocatable :: a(:, :), v(:, :)
        real(dp) :: app, aqq, apq, theta, t, c, s, tmp, off
        integer :: n, p, q, k, sweep
        n = size(mat, 1)
        allocate(a(n, n), v(n, n))
        a = mat
        v = 0.0_dp
        do k = 1, n
            v(k, k) = 1.0_dp
        end do
        res%rotations = 0
        do sweep = 1, max_sweeps
            off = 0.0_dp
            do p = 1, n - 1
                do q = p + 1, n
                    off = off + a(p, q) * a(p, q)
                end do
            end do
            if (sqrt(2.0_dp * off) <= tol) exit
            do p = 1, n - 1
                do q = p + 1, n
                    apq = a(p, q)
                    if (abs(apq) <= tiny(1.0_dp)) cycle
                    app = a(p, p)
                    aqq = a(q, q)
                    theta = (aqq - app) / (2.0_dp * apq)
                    if (theta >= 0.0_dp) then
                        t = 1.0_dp / (theta + sqrt(theta * theta + 1.0_dp))
                    else
                        t = -1.0_dp / (-theta + sqrt(theta * theta + 1.0_dp))
                    end if
                    c = 1.0_dp / sqrt(t * t + 1.0_dp)
                    s = t * c
                    do k = 1, n
                        tmp = a(k, p)
                        a(k, p) = c * tmp - s * a(k, q)
                        a(k, q) = s * tmp + c * a(k, q)
                    end do
                    do k = 1, n
                        tmp = a(p, k)
                        a(p, k) = c * tmp - s * a(q, k)
                        a(q, k) = s * tmp + c * a(q, k)
                    end do
                    do k = 1, n
                        tmp = v(k, p)
                        v(k, p) = c * tmp - s * v(k, q)
                        v(k, q) = s * tmp + c * v(k, q)
                    end do
                    res%rotations = res%rotations + 1
                end do
            end do
        end do
        allocate(res%vals(n))
        do k = 1, n
            res%vals(k) = a(k, k)
        end do
        allocate(res%vecs(n, n))
        res%vecs = v
    end function jacobi_eigen

    pure function jacobi_span(mat) result(span)
        real(dp), intent(in) :: mat(:, :)
        real(dp) :: span
        type(jacobi_res_t) :: r
        r = jacobi_eigen(mat, 1.0e-11_dp, 100)
        span = maxval(r%vals)
    end function jacobi_span
end module m_jac62_core

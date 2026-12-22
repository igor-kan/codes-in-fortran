module m_kcz72_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_kcz72_types
    use m_kcz72_err
    use m_kcz72_ifc
    implicit none
contains
pure function kaczmarz_solve(A, b, max_sweeps, tol) result(res)
        real(dp), intent(in) :: A(:, :), b(:), tol
        integer, intent(in) :: max_sweeps
        type(kacz_res_t) :: res
        real(dp) :: x(4), alpha, denom, resid
        integer :: m, n, sweep, i
        m = size(A, 1)
        n = size(A, 2)
        res%x = 0.0_dp
        res%sweeps = 0
        res%residual = 0.0_dp
        if (m < 1 .or. n < 1 .or. m > 4 .or. n > 4) return
        if (size(b) /= m) return
        x = 0.0_dp
        resid = 0.0_dp
        do sweep = 1, max_sweeps
            do i = 1, m
                denom = sum(A(i, 1:n) ** 2)
                if (denom > 1.0e-30_dp) then
                    alpha = (b(i) - dot_product(A(i, 1:n), x(1:n))) / denom
                    x(1:n) = x(1:n) + alpha * A(i, 1:n)
                end if
            end do
            resid = 0.0_dp
            do i = 1, m
                resid = max(resid, abs(dot_product(A(i, 1:n), x(1:n)) - b(i)))
            end do
            res%sweeps = sweep
            if (resid <= tol) exit
        end do
        res%x(1:n) = x(1:n)
        res%residual = resid
    end function kaczmarz_solve

    pure function kcz_demo() result(s)
        real(dp) :: s
        real(dp) :: A(2, 2), b(2)
        type(kacz_res_t) :: r
        A = reshape([2.0_dp, 1.0_dp, 1.0_dp, 3.0_dp], [2, 2])
        b = [5.0_dp, 10.0_dp]
        r = kaczmarz_solve(A, b, 200, 1.0e-12_dp)
        s = r%x(1) + r%x(2) + 0.001_dp * real(r%sweeps, dp)
    end function kcz_demo
end module m_kcz72_core

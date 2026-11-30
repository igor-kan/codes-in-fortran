module m_lsq63_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lsq63_types
    use m_lsq63_err
    use m_lsq63_ifc
    implicit none
contains
pure function lsqr_solve(a, b, tol, max_it) result(res)
        real(dp), intent(in) :: a(:, :), b(:), tol
        integer, intent(in) :: max_it
        type(lsqr_res_t) :: res
        real(dp), allocatable :: x(:), u(:), v(:), w(:)
        real(dp) :: alpha, beta, rho, cparam, sparam, theta
        real(dp) :: phi, phibar, rhobar, bnorm
        integer :: m, n, it
        m = size(a, 1)
        n = size(a, 2)
        allocate(x(n), u(m), v(n), w(n))
        x = 0.0_dp
        bnorm = norm2(b)
        if (bnorm <= tiny(1.0_dp)) then
            allocate(res%x(n))
            res%x = 0.0_dp
            res%resid = 0.0_dp
            res%iters = 0
            return
        end if
        u = b / bnorm
        v = matmul(transpose(a), u)
        alpha = norm2(v)
        if (alpha <= tiny(1.0_dp)) then
            allocate(res%x(n))
            res%x = 0.0_dp
            res%resid = bnorm
            res%iters = 0
            return
        end if
        v = v / alpha
        w = v
        beta = bnorm
        phibar = bnorm
        rhobar = alpha
        res%resid = bnorm
        res%iters = 0
        do it = 1, max_it
            u = matmul(a, v) - alpha * u
            beta = norm2(u)
            if (beta > tiny(1.0_dp)) u = u / beta
            v = matmul(transpose(a), u) - beta * v
            alpha = norm2(v)
            if (alpha > tiny(1.0_dp)) v = v / alpha
            rho = sqrt(rhobar * rhobar + beta * beta)
            if (rho <= tiny(1.0_dp)) exit
            cparam = rhobar / rho
            sparam = beta / rho
            theta = sparam * alpha
            rhobar = -cparam * alpha
            phi = cparam * phibar
            phibar = sparam * phibar
            x = x + (phi / rho) * w
            w = v - (theta / rho) * w
            res%iters = it
            res%resid = abs(phibar)
            if (res%resid <= tol * bnorm) exit
        end do
        allocate(res%x(n))
        res%x = x
    end function lsqr_solve

    pure function lsqr_demo(a, b) result(s)
        real(dp), intent(in) :: a(:, :), b(:)
        real(dp) :: s
        type(lsqr_res_t) :: r
        r = lsqr_solve(a, b, 1.0e-12_dp, 100)
        s = sum(r%x)
    end function lsqr_demo
end module m_lsq63_core

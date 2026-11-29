module m_pwr62_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pwr62_types
    use m_pwr62_err
    use m_pwr62_ifc
    implicit none
contains
pure function power_eigen(mat, x0, tol, max_it) result(res)
        real(dp), intent(in) :: mat(:, :), x0(:), tol
        integer, intent(in) :: max_it
        type(eig_res_t) :: res
        real(dp), allocatable :: x(:), y(:)
        real(dp) :: lam, nrm, resid
        integer :: n, it
        n = size(mat, 1)
        allocate(x(n), y(n))
        x = x0
        nrm = norm2(x)
        if (nrm <= tiny(1.0_dp)) then
            x = 1.0_dp
            nrm = sqrt(real(n, dp))
        end if
        x = x / nrm
        lam = 0.0_dp
        resid = huge(1.0_dp)
        it = 0
        do it = 1, max_it
            y = matmul(mat, x)
            lam = dot_product(x, y)
            resid = norm2(y - lam * x)
            nrm = norm2(y)
            if (nrm <= tiny(1.0_dp)) exit
            x = y / nrm
            if (resid <= tol) exit
        end do
        res%lambda = lam
        res%iters = it
        allocate(res%vec(n))
        res%vec = x
    end function power_eigen

    pure function power_demo(mat) result(lam)
        real(dp), intent(in) :: mat(:, :)
        real(dp) :: lam
        real(dp), allocatable :: v(:)
        type(eig_res_t) :: r
        allocate(v(size(mat, 1)))
        v = 1.0_dp
        r = power_eigen(mat, v, 1.0e-10_dp, 200)
        lam = r%lambda
    end function power_demo
end module m_pwr62_core

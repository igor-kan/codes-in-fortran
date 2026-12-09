module m_rqt68_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rqt68_types
    use m_rqt68_err
    use m_rqt68_ifc
    implicit none
contains
pure function rayleigh_iter(a, v0, tol, max_it) result(res)
        real(dp), intent(in) :: a(:, :), v0(:), tol
        integer, intent(in) :: max_it
        type(rayleigh_res_t) :: res
        real(dp), allocatable :: v(:), w(:)
        real(dp) :: lam, lam_old, nrm
        integer :: n, it
        n = size(v0)
        allocate(v(n), w(n), res%vec(n))
        v = 0.0_dp
        w = 0.0_dp
        res%vec = 0.0_dp
        res%lambda = 0.0_dp
        res%iters = 0
        res%ok = .false.
        if (size(a, 1) /= n .or. size(a, 2) /= n) return
        nrm = sqrt(sum(v0 * v0))
        if (nrm < 1.0e-300_dp) return
        v = v0 / nrm
        lam = dot_product(v, matmul(a, v))
        lam_old = lam
        do it = 1, max_it
            w = matmul(a, v)
            nrm = sqrt(sum(w * w))
            if (nrm < 1.0e-300_dp) exit
            v = w / nrm
            lam = dot_product(v, matmul(a, v))
            res%iters = it
            if (abs(lam - lam_old) <= tol) then
                res%ok = .true.
                exit
            end if
            lam_old = lam
        end do
        res%lambda = lam
        res%vec = v
        if (max_it > 0) then
            if (abs(lam - lam_old) <= tol) res%ok = .true.
        end if
    end function rayleigh_iter

    pure function rayleigh_demo() result(s)
        real(dp) :: s
        real(dp) :: a(2, 2), v0(2)
        type(rayleigh_res_t) :: r
        a = reshape([2.0_dp, 1.0_dp, 1.0_dp, 2.0_dp], [2, 2])
        v0 = [1.0_dp, 0.5_dp]
        r = rayleigh_iter(a, v0, 1.0e-12_dp, 200)
        s = r%lambda + sum(abs(r%vec))
    end function rayleigh_demo
end module m_rqt68_core

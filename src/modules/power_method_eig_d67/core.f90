module m_pw67_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pw67_types
    use m_pw67_err
    use m_pw67_ifc
    implicit none
contains
pure function power_iteration(a, tol, max_it) result(res)
        real(dp), intent(in) :: a(:, :), tol
        integer, intent(in) :: max_it
        type(power_res_t) :: res
        real(dp), allocatable :: v(:), w(:)
        real(dp) :: nrm, diff, s
        integer :: n, it
        n = size(a, 1)
        allocate(res%v(n), v(n), w(n))
        v = 1.0_dp / sqrt(real(n, dp))
        res%lambda = 0.0_dp
        res%resid = huge(1.0_dp)
        res%iters = 0
        res%converged = .false.
        do it = 1, max_it
            w = matmul(a, v)
            nrm = sqrt(sum(w * w))
            if (nrm <= 1.0e-300_dp) exit
            w = w / nrm
            s = sum(w * v)
            if (s < 0.0_dp) w = -w
            diff = maxval(abs(w - v))
            v = w
            w = matmul(a, v)
            res%lambda = dot_product(v, w)
            res%resid = sqrt(sum((w - res%lambda * v) ** 2))
            res%iters = it
            if (diff <= tol) then
                res%converged = .true.
                exit
            end if
        end do
        res%v = v
    end function power_iteration

    pure function power_demo() result(s)
        real(dp) :: s
        real(dp) :: a(2, 2)
        type(power_res_t) :: r
        a = reshape([2.0_dp, 0.0_dp, 0.0_dp, 1.0_dp], [2, 2])
        r = power_iteration(a, 1.0e-12_dp, 500)
        s = r%lambda + r%resid + r%v(1) + r%v(2)
    end function power_demo
end module m_pw67_core

module m_dkr_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_dkr_types
    use m_dkr_err
    use m_dkr_ifc
    implicit none
contains
pure function poly_eval(coef, z) result(v)
        real(dp), intent(in) :: coef(:)
        complex(dp), intent(in) :: z
        complex(dp) :: v
        integer :: j
        v = (0.0_dp, 0.0_dp)
        do j = 1, size(coef)
            v = v * z + coef(j)
        end do
    end function poly_eval

    pure function durand_kerner(coef, tol, max_it) result(res)
        real(dp), intent(in) :: coef(:), tol
        integer, intent(in) :: max_it
        type(dkr_res_t) :: res
        real(dp), parameter :: pi = 3.14159265358979323846_dp
        complex(dp) :: z(DKR_MAX_DEG), newz(DKR_MAX_DEG), den, delta, omega
        real(dp) :: radius, maxc, err
        integer :: n, i, k, it
        n = size(coef) - 1
        if (n < 1 .or. n > DKR_MAX_DEG) then
            res%degree = max(0, min(n, DKR_MAX_DEG))
            return
        end if
        if (abs(coef(1)) < tiny(1.0_dp)) then
            res%degree = 0
            return
        end if
        maxc = 0.0_dp
        do i = 2, n + 1
            maxc = max(maxc, abs(coef(i) / coef(1)))
        end do
        radius = 1.0_dp + maxc
        do i = 1, n
            omega = cmplx(0.0_dp, 2.0_dp * pi * real(i - 1, dp) / real(n, dp), dp)
            z(i) = radius * exp(omega)
        end do
        res%iters = max_it
        do it = 1, max_it
            err = 0.0_dp
            do i = 1, n
                den = (1.0_dp, 0.0_dp)
                do k = 1, n
                    if (k /= i) den = den * (z(i) - z(k))
                end do
                if (abs(den) < 1.0e-30_dp) den = (1.0e-30_dp, 0.0_dp)
                delta = poly_eval(coef, z(i)) / den
                newz(i) = z(i) - delta
                err = max(err, abs(delta))
            end do
            z(1:n) = newz(1:n)
            if (err < tol) then
                res%iters = it
                exit
            end if
        end do
        res%degree = n
        res%roots(1:n) = z(1:n)
        err = 0.0_dp
        do i = 1, n
            err = max(err, abs(poly_eval(coef, z(i))))
        end do
        res%residual = err
    end function durand_kerner
end module m_dkr_core

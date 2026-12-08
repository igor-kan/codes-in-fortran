module m_dc66_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_dc66_types
    use m_dc66_err
    use m_dc66_ifc
    implicit none
contains
pure function dct_alpha(k, n) result(a)
        integer, intent(in) :: k, n
        real(dp) :: a
        if (k == 0) then
            a = sqrt(1.0_dp / real(n, dp))
        else
            a = sqrt(2.0_dp / real(n, dp))
        end if
    end function dct_alpha

    pure function dct_forward(x) result(res)
        real(dp), intent(in) :: x(:)
        type(dct_res_t) :: res
        real(dp) :: ang, s
        integer :: n, k, j
        n = size(x)
        allocate(res%coeffs(n))
        do k = 0, n - 1
            s = 0.0_dp
            do j = 0, n - 1
                ang = acos(-1.0_dp) * real(2 * j + 1, dp) * real(k, dp) / real(2 * n, dp)
                s = s + x(j + 1) * cos(ang)
            end do
            res%coeffs(k + 1) = dct_alpha(k, n) * s
        end do
        res%energy = sum(res%coeffs * res%coeffs)
    end function dct_forward

    pure function dct_inverse(c) result(x)
        real(dp), intent(in) :: c(:)
        real(dp), allocatable :: x(:)
        real(dp) :: ang, s
        integer :: n, j, k
        n = size(c)
        allocate(x(n))
        do j = 0, n - 1
            s = 0.0_dp
            do k = 0, n - 1
                ang = acos(-1.0_dp) * real(2 * j + 1, dp) * real(k, dp) / real(2 * n, dp)
                s = s + dct_alpha(k, n) * c(k + 1) * cos(ang)
            end do
            x(j + 1) = s
        end do
    end function dct_inverse

    pure function dct_demo() result(s)
        real(dp) :: s
        type(dct_res_t) :: r
        r = dct_forward([1.0_dp, 0.0_dp, 0.0_dp, 0.0_dp])
        s = r%coeffs(1) + r%energy
    end function dct_demo
end module m_dc66_core

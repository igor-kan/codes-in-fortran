module m_fft62_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_fft62_types
    use m_fft62_err
    use m_fft62_ifc
    implicit none
contains
pure function fft_pow2(x) result(res)
        complex(dp), intent(in) :: x(:)
        type(fft_res_t) :: res
        integer :: n, i, j, k, len, m
        complex(dp) :: w, wv, u, v, tmp
        real(dp) :: pi
        complex(dp), allocatable :: a(:)
        n = size(x)
        allocate(a(n))
        a = x
        j = 0
        do i = 0, n - 2
            if (i < j) then
                tmp = a(i + 1)
                a(i + 1) = a(j + 1)
                a(j + 1) = tmp
            end if
            m = n / 2
            do while (m >= 1 .and. j >= m)
                j = j - m
                m = m / 2
            end do
            j = j + m
        end do
        pi = acos(-1.0_dp)
        len = 1
        do while (len < n)
            w = cmplx(cos(-pi / real(len, dp)), sin(-pi / real(len, dp)), dp)
            do i = 0, n - 1, 2 * len
                wv = cmplx(1.0_dp, 0.0_dp, dp)
                do k = 0, len - 1
                    u = a(i + k + 1)
                    v = a(i + k + len + 1) * wv
                    a(i + k + 1) = u + v
                    a(i + k + len + 1) = u - v
                    wv = wv * w
                end do
            end do
            len = 2 * len
        end do
        allocate(res%spec(n))
        res%spec = a
        res%n = n
    end function fft_pow2

    pure function ifft_pow2(x) result(out)
        complex(dp), intent(in) :: x(:)
        complex(dp), allocatable :: out(:)
        type(fft_res_t) :: tmp
        integer :: n
        n = size(x)
        tmp = fft_pow2(conjg(x))
        allocate(out(n))
        out = conjg(tmp%spec) / real(n, dp)
    end function ifft_pow2

    pure function fft_peak_mag(x) result(peak)
        complex(dp), intent(in) :: x(:)
        real(dp) :: peak
        type(fft_res_t) :: r
        r = fft_pow2(x)
        peak = maxval(abs(r%spec))
    end function fft_peak_mag
end module m_fft62_core

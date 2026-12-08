module m_gz66_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gz66_types
    use m_gz66_err
    use m_gz66_ifc
    implicit none
contains
pure function goertzel_bin(x, k) result(res)
        real(dp), intent(in) :: x(:)
        integer, intent(in) :: k
        type(goertzel_res_t) :: res
        real(dp) :: theta, cw, sw, s0, s1, s2, gr, gi, rot
        integer :: n, j
        n = size(x)
        theta = 2.0_dp * acos(-1.0_dp) * real(k, dp) / real(n, dp)
        cw = cos(theta)
        sw = sin(theta)
        s1 = 0.0_dp
        s2 = 0.0_dp
        do j = 1, n
            s0 = x(j) + 2.0_dp * cw * s1 - s2
            s2 = s1
            s1 = s0
        end do
        gr = s1 - cw * s2
        gi = sw * s2
        rot = theta * real(n - 1, dp)
        res%re = gr * cos(rot) + gi * sin(rot)
        res%im = gi * cos(rot) - gr * sin(rot)
        res%mag = sqrt(res%re ** 2 + res%im ** 2)
        res%phase = atan2(res%im, res%re)
    end function goertzel_bin

    pure function dft_bin(x, k) result(res)
        real(dp), intent(in) :: x(:)
        integer, intent(in) :: k
        type(goertzel_res_t) :: res
        real(dp) :: theta, s
        integer :: n, j
        n = size(x)
        theta = 2.0_dp * acos(-1.0_dp) * real(k, dp) / real(n, dp)
        res%re = 0.0_dp
        res%im = 0.0_dp
        do j = 1, n
            s = theta * real(j - 1, dp)
            res%re = res%re + x(j) * cos(s)
            res%im = res%im - x(j) * sin(s)
        end do
        res%mag = sqrt(res%re ** 2 + res%im ** 2)
        res%phase = atan2(res%im, res%re)
    end function dft_bin

    pure function goertzel_demo() result(s)
        real(dp) :: s
        type(goertzel_res_t) :: r
        r = goertzel_bin([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], 1)
        s = r%re + r%im + r%mag + 0.0_dp * r%phase
    end function goertzel_demo
end module m_gz66_core

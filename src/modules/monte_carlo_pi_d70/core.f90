module m_mc70_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_mc70_types
    use m_mc70_err
    use m_mc70_ifc
    implicit none
contains
pure function mc_pi(samples, seed) result(res)
        integer, intent(in) :: samples
        integer, intent(in) :: seed
        type(pi_mc_res_t) :: res
        integer(i8) :: state, a, c, m
        real(dp) :: ux, uy
        integer :: i
        res%estimate = 0.0_dp
        res%hits = 0
        res%samples = samples
        if (samples <= 0) return
        a = 1103515245_i8
        c = 12345_i8
        m = 2147483648_i8
        state = mod(int(seed, i8), m)
        if (state < 0_i8) state = state + m
        do i = 1, samples
            state = mod(a * state + c, m)
            ux = real(state, dp) / real(m, dp)
            state = mod(a * state + c, m)
            uy = real(state, dp) / real(m, dp)
            if (ux * ux + uy * uy <= 1.0_dp) res%hits = res%hits + 1
        end do
        res%estimate = 4.0_dp * real(res%hits, dp) / real(samples, dp)
    end function mc_pi

    pure function mc_pi_demo() result(s)
        real(dp) :: s
        type(pi_mc_res_t) :: r
        r = mc_pi(1000, 7)
        s = r%estimate + real(r%hits, dp) + real(r%samples, dp)
    end function mc_pi_demo
end module m_mc70_core

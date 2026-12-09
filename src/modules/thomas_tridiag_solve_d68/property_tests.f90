program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_thm68_types
    use m_thm68_core
    use m_thm68_conc
    use m_thm68_inv
    implicit none
type(thomas_res_t) :: r
    real(dp) :: lo(3), di(4), up(3), rhs(4), target(4), ax
    integer :: trial, i, n
    n = 4
    do trial = 1, 8
        do i = 1, n
            di(i) = 5.0_dp + real(trial, dp) + 0.25_dp * real(i, dp)
            target(i) = real(mod(7 * trial + 3 * i, 11) - 5, dp) / 3.0_dp
        end do
        do i = 1, n - 1
            lo(i) = -1.0_dp
            up(i) = -0.5_dp
        end do
        do i = 1, n
            ax = di(i) * target(i)
            if (i > 1) ax = ax + lo(i - 1) * target(i - 1)
            if (i < n) ax = ax + up(i) * target(i + 1)
            rhs(i) = ax
        end do
        r = thomas_solve(lo, di, up, rhs)
        if (.not. r%ok) error stop 'thomas property failed'
        call assert_close_dp(maxval(abs(r%x - target)), 0.0_dp, 1.0e-9_dp)
        call assert_close_dp(r%resid, 0.0_dp, 1.0e-9_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

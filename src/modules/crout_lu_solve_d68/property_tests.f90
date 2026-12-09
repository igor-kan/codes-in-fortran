program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_crt68_types
    use m_crt68_core
    use m_crt68_conc
    use m_crt68_inv
    implicit none
real(dp) :: a(3, 3), target(3), b(3)
    type(crout_res_t) :: r
    integer :: trial, i
    a = reshape([10.0_dp, 1.0_dp, 2.0_dp, 1.0_dp, 12.0_dp, 3.0_dp, &
                 2.0_dp, 3.0_dp, 15.0_dp], [3, 3])
    do trial = 1, 8
        do i = 1, 3
            target(i) = real(mod(11 * trial + 3 * i, 17) - 8, dp) / 2.0_dp
        end do
        b = matmul(a, target)
        r = crout_solve(a, b)
        if (.not. r%ok) error stop 'crout property solve failed'
        call assert_close_dp(r%resid, 0.0_dp, 1.0e-9_dp)
        call assert_close_dp(maxval(abs(r%x - target)), 0.0_dp, 1.0e-9_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

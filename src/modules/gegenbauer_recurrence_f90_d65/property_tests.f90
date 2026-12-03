program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gc65_types
    use m_gc65_core
    use m_gc65_conc
    use m_gc65_inv
    implicit none
block
        real(dp) :: theta(3), x, pn, un, ref
        integer :: i, n
        theta = [0.4_dp, 0.8_dp, 1.2_dp]
        do i = 1, 3
            x = cos(theta(i))
            do n = 1, 10
                un = sin(real(n + 1, dp) * theta(i)) / sin(theta(i))
                call assert_close_dp(gegenbauer_cn(n, 1.0_dp, x), un, 1.0e-10_dp)
                pn = gegenbauer_cn(n, 0.5_dp, x)
                ref = ((-1.0_dp) ** n) * gegenbauer_cn(n, 0.5_dp, -x)
                call assert_close_dp(pn, ref, 1.0e-10_dp)
            end do
        end do
        call assert_close_dp(gegenbauer_cn(7, 0.0_dp, 0.2_dp), 0.0_dp, 1.0e-14_dp)
        call assert_close_dp(gegenbauer_series([0.0_dp, 0.0_dp, 0.0_dp, 1.0_dp], 1.5_dp, 0.6_dp), &
            gegenbauer_cn(3, 1.5_dp, 0.6_dp), 1.0e-12_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

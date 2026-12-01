program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gr64_types
    use m_gr64_core
    use m_gr64_conc
    use m_gr64_inv
    implicit none
block
        real(dp) :: c(1:4), d(1:4)
        integer :: k
        c = [0.5_dp, -1.2_dp, 0.7_dp, 1.0_dp]
        d = graeffe_iterate(c, 3)
        call assert_close_dp(d(1), 1.0_dp, 1.0e-9_dp)
        call assert_close_dp(abs(d(4)), (abs(c(4)) / abs(c(1)))**8, 1.0e-9_dp)
        c = [0.25_dp, 0.5_dp, -1.5_dp, 0.5_dp]
        d = graeffe_iterate(c, 2)
        call assert_close_dp(d(1), 1.0_dp, 1.0e-10_dp)
        call assert_close_dp(abs(d(4)), (abs(c(4)) / abs(c(1)))**4, 1.0e-10_dp)
        do k = 1, 3
            if (size(graeffe_square(c)) /= 4) error stop 'degree changed'
        end do
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

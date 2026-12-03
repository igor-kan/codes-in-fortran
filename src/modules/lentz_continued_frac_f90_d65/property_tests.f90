program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lc65_types
    use m_lc65_core
    use m_lc65_conc
    use m_lc65_inv
    implicit none
block
        real(dp) :: a(8), b(8), ref, va
        type(lentz_res_t) :: r
        integer :: trial, k, seed
        seed = 29
        do trial = 1, 10
            do k = 1, 8
                seed = mod(seed * 37 + 11, 1009)
                a(k) = real(mod(seed, 5) - 2, dp)
                b(k) = real(mod(seed, 7) + 1, dp)
            end do
            a(8) = 0.0_dp
            ref = cf_backward(1.0_dp, a, b)
            r = lentz_fraction(1.0_dp, a, b, 1.0e-15_dp, 100)
            va = r%value
            call assert_close_dp(va, ref, 1.0e-10_dp)
        end do

        block
            real(dp) :: av(40), bv(40)
            type(lentz_res_t) :: w
            av = 1.0_dp
            bv = 2.0_dp
            w = lentz_fraction(1.0_dp, av, bv, 1.0e-14_dp, 100)
            if (abs(w%value * w%value - 2.0_dp) > 1.0e-12_dp) error stop 'sqrt limit not reached'
        end block
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

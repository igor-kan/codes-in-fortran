program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pge71_types
    use m_pge71_core
    use m_pge71_conc
    use m_pge71_inv
    implicit none
type(poly_res_t) :: pa, pb, pg, pr
    integer :: trial
    real(dp) :: rr
    do trial = -2, 2
        rr = real(trial, dp)
        pa%c = 0.0_dp
        pa%deg = 2
        pa%c(0) = rr * (rr + 1.0_dp)
        pa%c(1) = -(rr + rr + 1.0_dp)
        pa%c(2) = 1.0_dp
        pb%c = 0.0_dp
        pb%deg = 2
        pb%c(0) = rr * (rr + 2.0_dp)
        pb%c(1) = -(rr + rr + 2.0_dp)
        pb%c(2) = 1.0_dp
        pg = poly_gcd(pa, pb)
        if (pg%deg /= 1) error stop 'poly prop deg'
        call assert_close_dp(pg%c(0), -rr, 1.0e-9_dp)
        call assert_close_dp(pg%c(1), 1.0_dp, 1.0e-9_dp)
        pr = poly_rem(pa, pg)
        if (pr%deg /= -1) error stop 'poly prop rem a'
        pr = poly_rem(pb, pg)
        if (pr%deg /= -1) error stop 'poly prop rem b'
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

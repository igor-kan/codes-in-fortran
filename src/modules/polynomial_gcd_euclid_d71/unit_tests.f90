program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pge71_types
    use m_pge71_core
    use m_pge71_inv
    use m_pge71_val
    implicit none
type(poly_res_t) :: pa, pb, pg, pr
    pa%c = 0.0_dp
    pa%deg = 2
    pa%c(0) = -1.0_dp
    pa%c(2) = 1.0_dp
    pb%c = 0.0_dp
    pb%deg = 1
    pb%c(0) = -1.0_dp
    pb%c(1) = 1.0_dp
    pg = poly_gcd(pa, pb)
    if (pg%deg /= 1) error stop 'poly gcd deg'
    call assert_close_dp(pg%c(0), -1.0_dp, 1.0e-10_dp)
    call assert_close_dp(pg%c(1), 1.0_dp, 1.0e-10_dp)
    pr = poly_rem(pa, pg)
    if (pr%deg /= -1) error stop 'poly gcd remainder'
    pa%c(0) = 1.0_dp
    pa%c(1) = 2.0_dp
    pa%c(2) = 1.0_dp
    pb%c = 0.0_dp
    pb%deg = 2
    pb%c(0) = -1.0_dp
    pb%c(2) = 1.0_dp
    pg = poly_gcd(pa, pb)
    if (pg%deg /= 1) error stop 'poly gcd deg two'
    call assert_close_dp(pg%c(0), 1.0_dp, 1.0e-10_dp)
    call assert_close_dp(pg%c(1), 1.0_dp, 1.0e-10_dp)
    pa%c = 0.0_dp
    pa%deg = 1
    pa%c(0) = 6.0_dp
    pa%c(1) = 3.0_dp
    pb%c = 0.0_dp
    pb%deg = 1
    pb%c(0) = 4.0_dp
    pb%c(1) = 2.0_dp
    pg = poly_gcd(pa, pb)
    if (pg%deg /= 1) error stop 'poly gcd deg scaled'
    call assert_close_dp(pg%c(0), 2.0_dp, 1.0e-10_dp)
    call assert_close_dp(pg%c(1), 1.0_dp, 1.0e-10_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

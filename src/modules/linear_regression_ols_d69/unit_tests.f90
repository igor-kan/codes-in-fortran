program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ols69_types
    use m_ols69_core
    use m_ols69_inv
    use m_ols69_val
    implicit none
type(ols_res_t) :: r
    r = ols_fit([0.0_dp, 1.0_dp, 2.0_dp], [1.0_dp, 3.0_dp, 5.0_dp])
    if (.not. r%ok) error stop 'ols line failed'
    call assert_close_dp(r%slope, 2.0_dp, 1.0e-11_dp)
    call assert_close_dp(r%intercept, 1.0_dp, 1.0e-11_dp)
    r = ols_fit([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [4.0_dp, 3.0_dp, 2.0_dp, 1.0_dp])
    call assert_close_dp(r%slope, -1.0_dp, 1.0e-11_dp)
    call assert_close_dp(r%intercept, 5.0_dp, 1.0e-11_dp)
    r = ols_fit([2.0_dp, 2.0_dp, 2.0_dp], [1.0_dp, 2.0_dp, 3.0_dp])
    if (r%ok) error stop 'ols accepted degenerate x'
    r = ols_fit([1.0_dp], [1.0_dp])
    if (r%ok) error stop 'ols accepted single point'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

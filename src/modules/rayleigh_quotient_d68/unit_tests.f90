program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rqt68_types
    use m_rqt68_core
    use m_rqt68_inv
    use m_rqt68_val
    implicit none
type(rayleigh_res_t) :: r
    real(dp) :: a2(2, 2), v2(2), a3(3, 3), v3(3)
    a2 = reshape([2.0_dp, 1.0_dp, 1.0_dp, 2.0_dp], [2, 2])
    v2 = [1.0_dp, 0.1_dp]
    r = rayleigh_iter(a2, v2, 1.0e-12_dp, 300)
    if (.not. r%ok) error stop 'rayleigh 2x2 failed'
    call assert_close_dp(r%lambda, 3.0_dp, 1.0e-9_dp)
    call assert_close_dp(abs(r%vec(1)), abs(r%vec(2)), 1.0e-5_dp)
    a2 = reshape([5.0_dp, 0.0_dp, 0.0_dp, 1.0_dp], [2, 2])
    v2 = [1.0_dp, 1.0_dp]
    r = rayleigh_iter(a2, v2, 1.0e-12_dp, 300)
    call assert_close_dp(r%lambda, 5.0_dp, 1.0e-9_dp)
    a3 = 0.0_dp
    a3(1, 1) = 1.0_dp
    a3(2, 2) = 2.0_dp
    a3(3, 3) = 3.0_dp
    v3 = [0.5_dp, 0.4_dp, 0.3_dp]
    r = rayleigh_iter(a3, v3, 1.0e-12_dp, 500)
    if (.not. r%ok) error stop 'rayleigh 3x3 failed'
    call assert_close_dp(r%lambda, 3.0_dp, 1.0e-8_dp)
    v3 = 0.0_dp
    r = rayleigh_iter(a3, v3, 1.0e-12_dp, 50)
    if (r%ok) error stop 'rayleigh accepted zero start'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

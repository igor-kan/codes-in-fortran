program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_kcz72_types
    use m_kcz72_core
    use m_kcz72_inv
    use m_kcz72_val
    implicit none
real(dp) :: A2(2, 2), b2(2), A3(3, 3), b3(3), Az(2, 2), bz(2)
    type(kacz_res_t) :: r
    A2 = reshape([2.0_dp, 1.0_dp, 1.0_dp, 3.0_dp], [2, 2])
    b2 = [5.0_dp, 10.0_dp]
    r = kaczmarz_solve(A2, b2, 200, 1.0e-13_dp)
    call assert_close_dp(r%x(1), 1.0_dp, 1.0e-9_dp)
    call assert_close_dp(r%x(2), 3.0_dp, 1.0e-9_dp)
    if (r%residual > 1.0e-10_dp) error stop 'kaczmarz 2x2 residual'
    if (r%sweeps < 1) error stop 'kaczmarz sweeps'
    A3 = 0.0_dp
    A3(1, 1) = 4.0_dp
    A3(1, 2) = 1.0_dp
    A3(2, 1) = 1.0_dp
    A3(2, 2) = 3.0_dp
    A3(2, 3) = 1.0_dp
    A3(3, 2) = 1.0_dp
    A3(3, 3) = 2.0_dp
    b3 = [6.0_dp, 10.0_dp, 8.0_dp]
    r = kaczmarz_solve(A3, b3, 300, 1.0e-13_dp)
    call assert_close_dp(r%x(1), 1.0_dp, 1.0e-8_dp)
    call assert_close_dp(r%x(2), 2.0_dp, 1.0e-8_dp)
    call assert_close_dp(r%x(3), 3.0_dp, 1.0e-8_dp)
    Az = 0.0_dp
    Az(1, 1) = 1.0_dp
    Az(2, 2) = 1.0_dp
    bz = [0.0_dp, 0.0_dp]
    r = kaczmarz_solve(Az, bz, 10, 1.0e-13_dp)
    if (r%sweeps /= 1) error stop 'kaczmarz zero sweeps'
    call assert_close_dp(r%residual, 0.0_dp, 1.0e-14_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

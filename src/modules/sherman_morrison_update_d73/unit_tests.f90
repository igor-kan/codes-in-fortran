program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sm7_types
    use m_sm7_core
    use m_sm7_inv
    use m_sm7_val
    implicit none
real(dp) :: A(3, 3), B(3, 3), u(3), v(3)
    type(sm_res_t) :: r
    A = 0.0_dp
    B = 0.0_dp
    A(1, 1) = 1.0_dp
    A(2, 2) = 2.0_dp
    A(3, 3) = 3.0_dp
    B(1, 1) = 1.0_dp
    B(2, 2) = 0.5_dp
    B(3, 3) = 1.0_dp / 3.0_dp
    u = [1.0_dp, 0.0_dp, 0.0_dp]
    v = [1.0_dp, 0.0_dp, 0.0_dp]
    r = sherman_morrison(A, B, u, v)
    if (.not. r%ok) error stop 'sm unit ok'
    call assert_close_dp(r%inv(1, 1), 0.5_dp, 1.0e-12_dp)
    call assert_close_dp(r%inv(2, 2), 0.5_dp, 1.0e-12_dp)
    call assert_close_dp(r%inv(3, 3), 1.0_dp / 3.0_dp, 1.0e-12_dp)
    if (r%residual > 1.0e-12_dp) error stop 'sm unit residual'
    u = [0.0_dp, 1.0_dp, 0.0_dp]
    v = [0.0_dp, 0.0_dp, 1.0_dp]
    r = sherman_morrison(A, B, u, v)
    if (.not. r%ok) error stop 'sm unit offdiag ok'
    if (r%residual > 1.0e-12_dp) error stop 'sm unit offdiag residual'
    A = 0.0_dp
    B = 0.0_dp
    A(1, 1) = 1.0_dp
    A(2, 2) = 1.0_dp
    A(3, 3) = 1.0_dp
    B(1, 1) = 1.0_dp
    B(2, 2) = 1.0_dp
    B(3, 3) = 1.0_dp
    u = [1.0_dp, 0.0_dp, 0.0_dp]
    v = [-1.0_dp, 0.0_dp, 0.0_dp]
    r = sherman_morrison(A, B, u, v)
    if (r%ok) error stop 'sm unit singular accepted'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

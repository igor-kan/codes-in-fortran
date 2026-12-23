program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gl7_types
    use m_gl7_core
    use m_gl7_inv
    use m_gl7_val
    implicit none
type(quad2d_res_t) :: r
    r = quad2d_tensor(quad_f_one, 2.0_dp, 4.0_dp, -1.0_dp, 3.0_dp)
    if (.not. r%ok) error stop 'quad2d unit ok'
    if (r%nodes /= 9) error stop 'quad2d unit nodes'
    call assert_close_dp(r%value, 8.0_dp, 1.0e-12_dp)
    r = quad2d_tensor(quad_f_xy, 0.0_dp, 1.0_dp, 0.0_dp, 1.0_dp)
    call assert_close_dp(r%value, 0.25_dp, 1.0e-12_dp)
    r = quad2d_tensor(quad_f_x2y2, 0.0_dp, 1.0_dp, 0.0_dp, 1.0_dp)
    call assert_close_dp(r%value, 1.0_dp / 9.0_dp, 1.0e-12_dp)
    r = quad2d_tensor(quad_f_one, 1.0_dp, 1.0_dp, 0.0_dp, 1.0_dp)
    if (r%ok) error stop 'quad2d unit degenerate'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sm7_types
    use m_sm7_core
    use m_sm7_conc
    use m_sm7_inv
    implicit none
type(sm_res_t) :: r, r2
    real(dp) :: A(3, 3), B(3, 3), u(3), v(3), d1, d2, d3
    integer :: trial
    do trial = 1, 8
        d1 = 1.0_dp + 0.5_dp * real(trial, dp)
        d2 = 2.0_dp + 0.25_dp * real(trial, dp)
        d3 = 3.0_dp + 0.75_dp * real(trial, dp)
        A = 0.0_dp
        A(1, 1) = d1
        A(2, 2) = d2
        A(3, 3) = d3
        B = 0.0_dp
        B(1, 1) = 1.0_dp / d1
        B(2, 2) = 1.0_dp / d2
        B(3, 3) = 1.0_dp / d3
        u = [0.1_dp * real(trial, dp), -0.2_dp, 0.3_dp]
        v = [0.2_dp, 0.1_dp * real(trial, dp), -0.1_dp]
        r = sherman_morrison(A, B, u, v)
        if (.not. r%ok) error stop 'sm prop ok'
        if (r%residual > 1.0e-9_dp) error stop 'sm prop residual'
        r2 = sherman_morrison(A, B, u, [0.0_dp, 0.0_dp, 0.0_dp])
        if (.not. r2%ok) error stop 'sm prop zero ok'
        if (maxval(abs(r2%inv - B)) > 1.0e-12_dp) error stop 'sm prop zero v'
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

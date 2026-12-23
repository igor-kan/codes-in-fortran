module m_simps_pt_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_sin(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = sin(x)
    end function f_sin
end module m_simps_pt_fn
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_simps_types
    use m_simps_core
    use m_simps_conc
    use m_simps_inv
    implicit none
block
        use m_simps_pt_fn
        real(dp) :: pi_v, q
        pi_v = 4.0_dp * atan(1.0_dp)
        q = simpson_13(f_sin, 0.0_dp, pi_v, 64)
        call assert_close_dp(q, 2.0_dp, 1.0e-7_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

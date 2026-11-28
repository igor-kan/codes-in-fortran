module m_tsq_pt_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_exp(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = exp(x)
    end function f_exp
end module m_tsq_pt_fn
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_tsq_types
    use m_tsq_core
    use m_tsq_conc
    use m_tsq_inv
    implicit none
block
        use m_tsq_pt_fn
        type(quad_res_t) :: q
        real(dp) :: exact
        exact = exp(1.0_dp) - exp(-1.0_dp)
        q = tanh_sinh(f_exp, 5)
        call assert_close_dp(q%val, exact, 1.0e-10_dp)
        if (q%level /= 5) error stop 'level was not recorded'
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

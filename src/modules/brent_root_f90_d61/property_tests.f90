module m_brent_pt_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_cubic(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = x * x * x - x - 2.0_dp
    end function f_cubic
end module m_brent_pt_fn
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_brent_types
    use m_brent_core
    use m_brent_conc
    use m_brent_inv
    implicit none
block
        use m_brent_pt_fn
        type(brent_res_t) :: r
        r = brent_root(f_cubic, 1.0_dp, 2.0_dp, 1.0e-13_dp, 100)
        call assert_close_dp(r%root, 1.5213797068045676_dp, 1.0e-10_dp)
        call assert_close_dp(abs(f_cubic(r%root)), 0.0_dp, 1.0e-10_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

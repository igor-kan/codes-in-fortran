module m_bisec_pt_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_cub(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = x * x * x - 27.0_dp
    end function f_cub
end module m_bisec_pt_fn
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bisec_types
    use m_bisec_core
    use m_bisec_conc
    use m_bisec_inv
    implicit none
block
        use m_bisec_pt_fn
        real(dp) :: r
        r = bisect_root(f_cub, 0.0_dp, 5.0_dp, 1.0e-11_dp)
        call assert_close_dp(r, 3.0_dp, 1.0e-9_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

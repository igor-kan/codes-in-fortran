module m_nr24_pt_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_cb_24(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = x * x * x - 27.0_dp
    end function f_cb_24
end module m_nr24_pt_fn
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_nr24_types
    use m_nr24_core
    use m_nr24_conc
    use m_nr24_inv
    implicit none
block
        use m_nr24_pt_fn
        real(dp) :: r
        r = nr_solve(f_cb_24, 2.5_dp, 1.0e-12_dp)
        call assert_close_dp(r, 3.0_dp, 1.0e-11_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

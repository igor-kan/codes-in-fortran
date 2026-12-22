program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_stf72_types
    use m_stf72_core
    use m_stf72_conc
    use m_stf72_inv
    implicit none
type(stir1_res_t) :: r
    integer :: n, k, fac, abs_sum
    do n = 0, 10
        abs_sum = 0
        do k = 0, n
            r = stirling_first(n, k)
            if (r%n /= n .or. r%k /= k) error stop 'stirling prop index'
            abs_sum = abs_sum + abs(r%value)
        end do
        fac = 1
        do k = 2, n
            fac = fac * k
        end do
        if (abs_sum /= fac) error stop 'stirling prop factorial'
        r = stirling_first(n, n)
        if (r%value /= 1) error stop 'stirling prop diagonal'
        if (n > 0) then
            r = stirling_first(n, 0)
            if (r%value /= 0) error stop 'stirling prop first column'
        end if
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

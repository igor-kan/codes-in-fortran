program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ni7_types
    use m_ni7_core
    use m_ni7_conc
    use m_ni7_inv
    implicit none
type(elem_sym_res_t) :: r
    real(dp) :: roots(4), p(4), ref(0:4)
    integer :: trial, j, k
    do trial = 1, 8
        do j = 1, 4
            roots(j) = real(trial - 4, dp) * 0.5_dp + real(j, dp)
        end do
        do k = 1, 4
            p(k) = sum(roots ** k)
        end do
        r = power_sums_elem(p)
        if (.not. r%ok) error stop 'newton prop ok'
        if (r%order /= 4) error stop 'newton prop order'
        ref = 0.0_dp
        ref(0) = 1.0_dp
        do j = 1, 4
            do k = j, 1, -1
                ref(k) = ref(k) + roots(j) * ref(k - 1)
            end do
        end do
        do k = 1, 4
            call assert_close_dp(r%e(k), ref(k), 1.0e-9_dp)
        end do
        call assert_close_dp(r%e(1), p(1), 1.0e-9_dp)
        call assert_close_dp(r%e(4), roots(1) * roots(2) * roots(3) * roots(4), 1.0e-9_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

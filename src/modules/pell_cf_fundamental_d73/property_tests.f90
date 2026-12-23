program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sp7_types
    use m_sp7_core
    use m_sp7_conc
    use m_sp7_inv
    implicit none
type(pell_res_t) :: r
    integer :: d, q, prev
    real(dp) :: root
    do d = 2, 20
        root = sqrt(real(d, dp))
        if (int(root) ** 2 == d) cycle
        r = pell_fundamental(d)
        if (r%d /= d) error stop 'pell prop d'
        if (r%x <= 0 .or. r%y <= 0) error stop 'pell prop positive'
        if (r%steps < 1) error stop 'pell prop steps'
        if (r%x * r%x - d * r%y * r%y /= 1) error stop 'pell prop equation'
        do q = 1, r%y - 1
            prev = nint(sqrt(real(d * q * q + 1, dp)))
            if (prev * prev - d * q * q == 1) error stop 'pell prop minimal'
        end do
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

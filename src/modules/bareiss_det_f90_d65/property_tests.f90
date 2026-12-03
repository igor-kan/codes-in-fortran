program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_br65_types
    use m_br65_core
    use m_br65_conc
    use m_br65_inv
    implicit none
block
        integer :: M(3, 3), N(3, 3), Mt(3, 3), MN(3, 3), I3(3, 3)
        integer :: seed, trial, i, j, dM, dN, dT, dP
        type(bareiss_res_t) :: r
        seed = 101
        do trial = 1, 12
            do j = 1, 3
                do i = 1, 3
                    seed = mod(seed * 73 + 41, 1009)
                    M(i, j) = mod(seed, 9) - 4
                    seed = mod(seed * 73 + 41, 1009)
                    N(i, j) = mod(seed, 9) - 4
                end do
            end do
            r = bareiss_det(M)
            dM = r%det
            r = bareiss_det(N)
            dN = r%det
            r = bareiss_det(matmul(M, N))
            dP = r%det
            if (dP /= dM * dN) error stop 'determinant not multiplicative'
            Mt = transpose(M)
            r = bareiss_det(Mt)
            dT = r%det
            if (dT /= dM) error stop 'transpose changes determinant'
        end do
        I3 = 0
        do i = 1, 3
            I3(i, i) = 1
        end do
        r = bareiss_det(I3)
        if (r%det /= 1) error stop 'identity determinant'
        M = reshape([1, 2, 3, 2, 4, 6, 0, 1, 1], [3, 3])
        r = bareiss_det(M)
        if (r%det /= 0) error stop 'dependent rows not singular'
        MN = matmul(I3, I3)
        r = bareiss_det(MN)
        if (r%det /= 1 .or. r%swaps /= 0) error stop 'identity solve mismatch'
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

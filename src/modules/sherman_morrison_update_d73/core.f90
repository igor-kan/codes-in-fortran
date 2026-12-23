module m_sm7_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sm7_types
    use m_sm7_err
    use m_sm7_ifc
    implicit none
contains
pure function sherman_morrison(A, B, u, v) result(res)
        real(dp), intent(in) :: A(3, 3), B(3, 3), u(3), v(3)
        type(sm_res_t) :: res
        real(dp) :: bu(3), denom, Anew(3, 3), R(3, 3), maxr
        integer :: i, j
        res%inv = 0.0_dp
        res%ok = .false.
        res%residual = 0.0_dp
        bu = matmul(B, u)
        denom = 1.0_dp + dot_product(v, bu)
        if (abs(denom) < 1.0e-12_dp) return
        do j = 1, 3
            do i = 1, 3
                res%inv(i, j) = B(i, j) - bu(i) * dot_product(v, B(:, j)) / denom
            end do
        end do
        do j = 1, 3
            do i = 1, 3
                Anew(i, j) = A(i, j) + u(i) * v(j)
            end do
        end do
        R = matmul(Anew, res%inv)
        maxr = 0.0_dp
        do j = 1, 3
            do i = 1, 3
                if (i == j) then
                    maxr = max(maxr, abs(R(i, j) - 1.0_dp))
                else
                    maxr = max(maxr, abs(R(i, j)))
                end if
            end do
        end do
        res%residual = maxr
        res%ok = maxr < 1.0e-9_dp
    end function sherman_morrison

    pure function sm7_demo() result(s)
        real(dp) :: s, A(3, 3), B(3, 3)
        type(sm_res_t) :: r
        A = 0.0_dp
        B = 0.0_dp
        A(1, 1) = 2.0_dp
        A(2, 2) = 2.0_dp
        A(3, 3) = 2.0_dp
        B(1, 1) = 0.5_dp
        B(2, 2) = 0.5_dp
        B(3, 3) = 0.5_dp
        r = sherman_morrison(A, B, [1.0_dp, 0.0_dp, 0.0_dp], [1.0_dp, 0.0_dp, 0.0_dp])
        s = r%inv(1, 1) + r%inv(2, 2) + 0.001_dp * r%residual
    end function sm7_demo
end module m_sm7_core

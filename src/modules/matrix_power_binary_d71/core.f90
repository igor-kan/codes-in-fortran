module m_mpw71_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_mpw71_types
    use m_mpw71_err
    use m_mpw71_ifc
    implicit none
contains
pure function mat2_mul(x, y) result(z)
        type(mat2_t), intent(in) :: x, y
        type(mat2_t) :: z
        integer :: i, j, k
        do j = 1, 2
            do i = 1, 2
                z%a(i, j) = 0.0_dp
                do k = 1, 2
                    z%a(i, j) = z%a(i, j) + x%a(i, k) * y%a(k, j)
                end do
            end do
        end do
    end function mat2_mul

    pure function mat2_identity() result(r)
        type(mat2_t) :: r
        r%a = 0.0_dp
        r%a(1, 1) = 1.0_dp
        r%a(2, 2) = 1.0_dp
    end function mat2_identity

    pure function mat2_power(A, n) result(R)
        type(mat2_t), intent(in) :: A
        integer, intent(in) :: n
        type(mat2_t) :: R, B
        integer :: e
        R = mat2_identity()
        if (n < 0) then
            R%a = 0.0_dp
            return
        end if
        B = A
        e = n
        do while (e > 0)
            if (mod(e, 2) == 1) R = mat2_mul(R, B)
            B = mat2_mul(B, B)
            e = e / 2
        end do
    end function mat2_power

    pure function mpw_demo() result(s)
        real(dp) :: s
        type(mat2_t) :: A, R
        A%a = reshape([1.0_dp, 1.0_dp, 1.0_dp, 0.0_dp], [2, 2])
        R = mat2_power(A, 8)
        s = R%a(1, 1) + R%a(2, 2)
    end function mpw_demo
end module m_mpw71_core

module m_jac62_pt
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_jac62_types
    implicit none
contains
    pure function orth_error(res) result(e)
        type(jacobi_res_t), intent(in) :: res
        real(dp) :: e
        real(dp), allocatable :: g(:, :), ident(:, :)
        integer :: n, i
        n = size(res%vecs, 1)
        allocate(g(n, n), ident(n, n))
        g = matmul(transpose(res%vecs), res%vecs)
        ident = 0.0_dp
        do i = 1, n
            ident(i, i) = 1.0_dp
        end do
        e = maxval(abs(g - ident))
    end function orth_error

    pure function trace_gap(mat, res) result(e)
        real(dp), intent(in) :: mat(:, :)
        type(jacobi_res_t), intent(in) :: res
        real(dp) :: e, tr
        integer :: i
        tr = 0.0_dp
        do i = 1, size(mat, 1)
            tr = tr + mat(i, i)
        end do
        e = abs(sum(res%vals) - tr)
    end function trace_gap

    pure function frob_gap(mat, res) result(e)
        real(dp), intent(in) :: mat(:, :)
        type(jacobi_res_t), intent(in) :: res
        real(dp) :: e
        e = abs(sum(res%vals * res%vals) - sum(mat * mat))
    end function frob_gap
end module m_jac62_pt
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_jac62_types
    use m_jac62_core
    use m_jac62_conc
    use m_jac62_inv
    implicit none
block
        use m_jac62_pt, only: orth_error, trace_gap, frob_gap
        real(dp) :: m(3, 3)
        type(jacobi_res_t) :: r
        m = 0.0_dp
        m(1, 1) = 2.0_dp
        m(2, 2) = 3.0_dp
        m(3, 3) = 5.0_dp
        m(1, 2) = 1.0_dp
        m(2, 1) = 1.0_dp
        m(2, 3) = -1.0_dp
        m(3, 2) = -1.0_dp
        m(1, 3) = 0.5_dp
        m(3, 1) = 0.5_dp
        r = jacobi_eigen(m, 1.0e-13_dp, 200)
        call assert_close_dp(orth_error(r), 0.0_dp, 1.0e-11_dp)
        call assert_close_dp(trace_gap(m, r), 0.0_dp, 1.0e-10_dp)
        call assert_close_dp(frob_gap(m, r), 0.0_dp, 1.0e-9_dp)
        if (minval(r%vals) > 2.0_dp) error stop 'smallest eigenvalue too large'
        if (maxval(r%vals) < 5.0_dp) error stop 'largest eigenvalue too small'
        if (r%rotations < 3) error stop 'too few Jacobi rotations'
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props

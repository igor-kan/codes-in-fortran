program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_br65_types
    use m_br65_core
    use m_br65_inv
    use m_br65_val
    implicit none
block
        integer :: A2(2, 2), A3(3, 3), T(4, 4)
        type(bareiss_res_t) :: r
        A2 = reshape([1, 2, 3, 4], [2, 2])
        r = bareiss_det(A2)
        if (r%det /= -2) error stop 'wrong 2x2 determinant'
        if (r%swaps /= 0) error stop 'unexpected 2x2 swaps'
        A3 = reshape([0, 1, 2, 3, 4, 5, 6, 7, 9], [3, 3])
        r = bareiss_det(A3)
        if (r%det /= -3) error stop 'wrong pivoted determinant'
        if (r%swaps /= 1) error stop 'pivot swap not recorded'
        T = 0
        T(1, 1) = 2
        T(2, 2) = 3
        T(3, 3) = 4
        T(4, 4) = 5
        T(1, 4) = 7
        r = bareiss_det(T)
        if (r%det /= 120) error stop 'wrong triangular determinant'
        A2 = reshape([1, 2, 2, 4], [2, 2])
        r = bareiss_det(A2)
        if (r%det /= 0) error stop 'singular determinant not zero'
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit

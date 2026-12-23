module m_clens_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_clens_types
    use m_clens_err
    use m_clens_ifc
    implicit none
contains
pure function clenshaw_eval(n, c, x) result(val)
        integer, intent(in) :: n
        real(dp), intent(in) :: c(n), x
        real(dp) :: b0, b1, b2, val
        integer :: k
        b1 = 0.0_dp; b2 = 0.0_dp
        do k = n, 2, -1
            b0 = 2.0_dp * x * b1 - b2 + c(k)
            b2 = b1; b1 = b0
        end do
        val = x * b1 - b2 + c(1)
    end function clenshaw_eval
end module m_clens_core

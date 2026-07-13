#ifndef MATRIX_INL
#define MATRIX_INL

#include "matrix.hpp"

template <typename T>
void Matrix<T>::validate_dimensions(int width, int length) const
{
    if (width <= 0 || length <= 0) {
        throw std::invalid_argument(
            std::format("Matrix '{}': dimensions must be positive "
                "(got width={}, length={})", name_, width, length));
    }
}

template <typename T>
void Matrix<T>::check_initialized() const
{
    if (data_.empty()) {
        throw std::runtime_error(
            std::format("Matrix '{}' has not been initialized", name_));
    }
}

template <typename T>
void Matrix<T>::check_row_bounds(int row) const
{
    if (row < 0 || row >= width_) {
        throw std::out_of_range(
            std::format("Matrix '{}': row index {} out of range [0, {})",
                name_, row, width_));
    }
}


template <typename T>
void Matrix<T>::setShape(int width, int length)
{
    validate_dimensions(width, length);
    width_  = width;
    length_ = length;
    data_.assign(static_cast<size_t>(width_) * static_cast<size_t>(length_), T{});
}

template <typename T>
void Matrix<T>::setIndices(const T* indices)
{
    check_initialized();
    std::copy(indices, indices + data_.size(), data_.begin());
}

template <typename T>
std::vector<T> Matrix<T>::data() const
{
    check_initialized();
    return data_;
}

// Returns the transpose as a NEW matrix by value (no manual delete).
template <typename T>
Matrix<T> Matrix<T>::transpose() const
{

    check_initialized();
    Matrix<T> result(name_ + "_transposed", length_, width_);
    for (int row = 0; row < width_; ++row) {
        for (int col = 0; col < length_; ++col) {
            result.data_[static_cast<size_t>(col) * width_ + row] =
                data_[static_cast<size_t>(row) * length_ + col];
        }
    }
    return result;  // NRVO / move
}

template <typename T>
void Matrix<T>::print(std::ostream& os) const
{
    if (data_.empty()) {
        os << name_ << " isn't set yet!\n";
        return;
    }

    // Compute column widths for pretty alignment
    std::vector<size_t> col_width(length_, 0);
    for (int col = 0; col < length_; ++col) {
        for (int row = 0; row < width_; ++row) {
            std::ostringstream oss;
            oss << data_[static_cast<size_t>(row) * length_ + col];
            col_width[col] = std::max(col_width[col], oss.str().length());
        }
    }

    os << name_ << " = [ ";
    const auto indent = std::string(name_.size() + 5, ' ');  // "name = [ "

    for (int row = 0; row < width_; ++row) {
        if (row > 0)
            os << indent;
        for (int col = 0; col < length_; ++col) {
            os << std::setw(static_cast<int>(col_width[col]))
                << data_[static_cast<size_t>(row) * length_ + col];
            if (col != length_ - 1)
                os << ", ";
        }
        if (row != width_ - 1)
            os << ",\n";
        else
            os << " ]\n";
    }
}

#endif
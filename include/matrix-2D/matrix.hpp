#ifndef MATRIX_HPP
#define MATRIX_HPP

#include <systemc>
#include <cstdint>
#include <vector>
#include <string>
#include <sstream>
#include <tuple>
#include <cstring>  // strlen
#include <iomanip>  // setw

using namespace std;
using namespace sc_dt;

template <typename T>
class Matrix
{
private:

    std::string name_;              // name for printing
    int width_;                     // number of rows -> save it in one Register in MMA module
    int length_;                    // number of columns -> save it in one Register in MMA module
    std::vector<T> data_;        // indices data -> each data one Register

    void validate_dimensions(int width, int length) const;
    void check_initialized() const;
    void check_row_bounds(int row) const;

public:

    // Default: an uninitialized matrix. Call setShape() before use.
    explicit Matrix(std::string name = "") : name_(std::move(name)), width_(0), length_(0) {}

    // Construct with shape (allocates zero-initialized storage).
    Matrix(std::string name, int width, int length)
        : name_(std::move(name))
    {
        validate_dimensions(width, length);
        width_ = width;
        length_ = length;
        data_.resize(static_cast<size_t>(width_) * static_cast<size_t>(length_));
    }

    Matrix(const Matrix&) = default;
    Matrix(Matrix&&) noexcept = default;
    Matrix& operator=(const Matrix&) = default;
    Matrix& operator=(Matrix&&) noexcept = default;
    ~Matrix() = default;

    T* operator[](int row);
    const T* operator[](int row) const;

    // Allocate storage for the given shape. Previous contents are lost.
    void setShape(int width, int length);
    void setName(std::string name) { name_ = std::move(name); }
    // Copy data from an external buffer (must contain width*length elements).
    void setIndices(const T* indices);

    // get Methods
    std::vector<T>       data()         const;
    std::tuple<int, int> shape()       const { return { width_, length_ }; }
    int                 width()       const { return width_; }
    int                 length()      const { return length_; }
    const std::string& name()        const { return name_; }
    bool             is_initialized() const { return !data_.empty(); }

    Matrix<T> transpose() const;
    void print(std::ostream& os = std::cout) const;


};

template <typename T>
std::ostream& operator<<(std::ostream& os, const Matrix<T>& m)
{
    m.print(os);
    return os;
}

#include "matrix.inl"


#endif // MATRIX_HPP
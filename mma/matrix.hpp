#ifndef MATRIX_HPP
#define MATRIX_HPP

#include <cstdint>
#include <vector>
#include <string>
#include <sstream>
#include <cstring>  // strlen
#include <iomanip>  // setw

using namespace std;
using namespace sc_dt;

// ======================
// Helper Matrix Type Class 
// ======================

template <typename T>
class Matrix
{
private:

    const char* name;   // name for printing
    int width;          // number of rows -> save it in one Register in MMA module
    int length;         // number of columns -> save it in one Register in MMA module
    T* indices;         // indices data -> each data one Register


    void allocMem()
    {
        if (this->indices)
            delete[] indices;
        if (length <= 0 || width <= 0)
        {
            std::string msg = "Matrix dimensions must be positive integer";
            std::string ctx = "Matrix " + std::string(name) + " allocMem";
            SC_REPORT_FATAL(ctx.c_str(), msg.c_str());
        }
        indices = new T[length * width];
    }

    void setWidth(int width) { this->width = width; }
    void setLength(int length) { this->length = length; }

public:
    Matrix(std::string name) : length(0), width(0), indices(nullptr), name(name.c_str()) {};

    Matrix(const Matrix& other)
    {
        this->name = other.name;
        this->setShape(other.width, other.length);
        for (int i = 0; i < (this->length * this->width); ++i)
            this->indices[i] = other.indices[i];
    }

    Matrix& operator=(const Matrix& other)
    {
        if (this == &other)
            return *this;

        this->name = other.name;
        this->setShape(other.width, other.length);
        for (int i = 0; i < (this->length * this->width); ++i)
            this->indices[i] = other.indices[i];

        return *this;
    }

    T* operator[](int row)
    {
        if (!indices)
        {
            std::string msg = "matrix doesn't set yet!";
            std::string ctx = "Matrix " + std::string(name) + " []";
            SC_REPORT_ERROR(ctx.c_str(), msg.c_str());

            return nullptr;
        }

        if (row < 0 || row >= width) {
            std::string msg = "index out of range";
            std::string ctx = "Matrix " + std::string(name) + " []";
            SC_REPORT_ERROR(ctx.c_str(), msg.c_str());

            return nullptr;
        }
        return &indices[row * length];
    }
    const T* operator[](int row) const
    {
        if (!indices)
        {
            std::string msg = "matrix doesn't set yet!";
            std::string ctx = "Matrix " + std::string(name) + " []";
            SC_REPORT_ERROR(ctx.c_str(), msg.c_str());

            return nullptr;
        }

        if (row < 0 || row >= width) {
            std::string msg = "index out of range";
            std::string ctx = "Matrix " + std::string(name) + " []";
            SC_REPORT_ERROR(ctx.c_str(), msg.c_str());

            return nullptr;
        }
        return &indices[row * length];
    }

    ~Matrix() { delete[] indices; }

    // set Methods
    void setShape(int width, int length)
    {
        setWidth(width);
        setLength(length);
        allocMem();
    }

    void setIndices(T* indices)
    {
        if (!this->indices)
            allocMem();
        for (int i = 0; i < (width * length); i++)
            this->indices[i] = indices[i];
    }

    // get Methods
    std::vector<int> shape() const { return { width, length }; }

    // Returns a copy of the internal data
    T* getIndices() const
    {
        if (!indices)
        {
            std::string msg = "matrix doesn't set yet!";
            std::string ctx = "Matrix " + std::string(name) + " []";
            SC_REPORT_ERROR(ctx.c_str(), msg.c_str());

            return nullptr;
        }

        T* copy = new T[width * length];
        for (int i = 0; i < (width * length); ++i)
            copy[i] = indices[i];

        return copy;
    }

    Matrix<T>* transpose() const
    {
        Matrix<T>* transposed = new Matrix<T>(std::string(name) + "_transposed");
        transposed->setShape(length, width); // swap width and length

        for (int row = 0; row < width; ++row)
            for (int column = 0; column < length; ++column)
                transposed->indices[column * width + row] = indices[row * length + column];

        return transposed;
    };

    void print() const
    {
        if (!indices)
            cout << this->name << " isn't set yet!" << endl;

        else
        {
            std::vector<size_t> col_width(length, 0);
            for (int col = 0; col < length; ++col)
            {
                for (int row = 0; row < width; ++row)
                {
                    std::ostringstream oss;
                    oss << indices[row * length + col];
                    size_t len = oss.str().length();

                    if (len > col_width[col])
                        col_width[col] = len;
                }
            }

            cout << this->name << " = [ ";
            int indent = static_cast<int>(strlen(this->name)) + 5; // 'name = [ '

            for (int row = 0; row < width; ++row)
            {
                if (row > 0)
                    cout << std::string(indent, ' ');
                for (int col = 0; col < length; ++col)
                {
                    cout << std::setw(col_width[col]) << indices[row * length + col];
                    if (col != length - 1)
                        cout << ", ";
                }
                if (row != width - 1)
                    cout << ",\n";
                else
                    cout << " ]" << endl;
            }
        }
    }
};


#endif
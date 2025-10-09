/*
* Deconstructor for FreeFormDeform. Removes Lattice.
*/
inline FreeFormDeform::~FreeFormDeform() {
    // Delete the Lattice:
    delete _lattice;
}

/*
* Sets the edge spans of the lattice. Lattice is automatically rebuilt.
* x, y, z is equivalent to l, n, m in Sederberg/Parry's paper.
*/
inline void FreeFormDeform::set_edge_spans(int x, int y, int z) {
    _lattice->set_edge_spans(x, y, z);
    populate_lookup_table();
}

/*
* Simple factorial implementation of the binomial coefficients.
* https://en.wikipedia.org/wiki/Binomial_coefficient
*/
inline int FreeFormDeform::binomial_coeff(int n, int k) {
    return factorial(n) / (factorial(k) * factorial(n - k));
}

/*
* Simple implementation of the Berstein basis polynomial.
* https://en.wikipedia.org/wiki/Bernstein_polynomial#Bernstein_basis_polynomials
*/
inline double FreeFormDeform::bernstein(double v, int i, double n, double x) {
    return _v_n_comb_table[i][v] * pow(x, v) * pow(1 - x, n - v);
}

/*
* Precompute bernstein basis for (s|t|u).
* https://en.wikipedia.org/wiki/Bernstein_polynomial#Bernstein_basis_polynomials
*/
inline void FreeFormDeform::precompute_bernstein(double* b, int n, double x) {
    double inv_mx = x / (1.0 - x);
    b[0] = pow(1.0 - x, n);
    for (int v = 1; v <= n; v++) {
        b[v] = b[v - 1] * (n - v + 1) * inv_mx / v;
    }
}

/*
* Returns Lattice
*/
inline Lattice& FreeFormDeform::get_lattice() {
    return *_lattice;
}

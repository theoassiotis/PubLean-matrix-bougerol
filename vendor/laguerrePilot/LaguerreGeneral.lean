module

public import LaguerreGeneral.Definitions
public import LaguerreGeneral.Frozen.LaguerreDecomposition
public import LaguerreGeneral.Frozen.JacobiDecomposition
public import LaguerreGeneral.Frozen.PolynomialIntegrable
public import LaguerreGeneral.Frozen.Probability
public import LaguerreGeneral.Frozen.PolynomialImage
public import LaguerreGeneral.Internal.OneDimensionalKernel
public import LaguerreGeneral.Internal.ResidueChangeOfVariables
public import LaguerreGeneral.Internal.ResidueLaw
public import LaguerreGeneral.Internal.ResidueMoments
public import LaguerreGeneral.Internal.GeneratorLinkReduction
public import LaguerreGeneral.Internal.DirichletStein
public import LaguerreGeneral.Internal.CoefficientExpectationCalculus
public import LaguerreGeneral.Internal.GeneratorResiduals
public import LaguerreGeneral.Internal.CoefficientSecondOrder
public import LaguerreGeneral.Internal.TwoOnePolynomialIntertwining
public import LaguerreGeneral.Internal.ResidueCharacteristicCovariance
public import LaguerreGeneral.Internal.ElementaryCovariance

public import LaguerreGeneral.Frozen.LaguerreIntertwining
public import LaguerreGeneral.Frozen.JacobiIntertwining

public import LaguerreGeneral.Internal.DegreeMapIntertwining
public import LaguerreGeneral.Internal.RectangularExponential

/-! The general source theorems are proved. The actual Dixon–Anderson link intertwines the full
Laguerre and Jacobi generators on every symmetric polynomial, with exact source
parameter shifts. The implementation covers every positive shape and signed
strict chamber. Production consumes the unchanged frozen physical-regime
exports. The original affine pilot and all dependency pins remain unchanged.
General Jack identities and semigroup intertwining are outside the scope of this library. -/

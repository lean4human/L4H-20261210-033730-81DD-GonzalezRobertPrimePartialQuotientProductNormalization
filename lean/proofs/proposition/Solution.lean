-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Arith.ContinuedFractions.PrimeDigitProducts.Refutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  first
  | exact PrimeDigitProducts.result
  | have gauss_eq : PrimeDigitProducts.gauss = GRHWWPrimeProducts.gauss := by
      funext x
      by_cases hx : x = 0 <;>
        simp [PrimeDigitProducts.gauss, GRHWWPrimeProducts.gauss, Int.fract, hx]
    simpa only [wishpool_target_prop, PrimeDigitProducts.claim,
      GRHWWPrimeProducts.unitLebesgue, PrimeDigitProducts.unitLebesgue,
      GRHWWPrimeProducts.productSum, PrimeDigitProducts.productSum,
      GRHWWPrimeProducts.digitMaximum, PrimeDigitProducts.digitMaximum,
      GRHWWPrimeProducts.adjacentProduct, PrimeDigitProducts.adjacentProduct,
      GRHWWPrimeProducts.selectedDigit, PrimeDigitProducts.selectedDigit, gauss_eq]
      using PrimeDigitProducts.result

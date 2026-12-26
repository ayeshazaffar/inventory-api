// Pure calculation, kept separate from Express so it can be unit tested.
function isNonNegativeInteger(value) {
  return Number.isSafeInteger(value) && value >= 0;
}

function calculateRemainingStock(quantity, sold) {
  if (!isNonNegativeInteger(quantity) || !isNonNegativeInteger(sold)) {
    throw new RangeError('quantity and sold must be non-negative integers');
  }
  if (sold > quantity) {
    throw new RangeError('sold cannot exceed quantity');
  }
  return quantity - sold;
}

module.exports = { calculateRemainingStock };

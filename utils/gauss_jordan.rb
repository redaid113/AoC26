require_relative "./callable"


class GaussJordan
  extend Callable

  def initialize(matrix:, rhs:)
    @matrix = matrix
    @rhs = rhs
  end

  def call
    pivots = {}

    @matrix.each_with_index do |dense, i|
      row = {}
      dense.each_with_index { |v, c| row[c] = Rational(v) unless v.zero? }
      rhs = @rhs[i].map { |v| Rational(v) }

      row.keys.each do |c|
        next unless pivots.key?(c) && row.key?(c)

        f = row[c]
        prow, prhs = pivots[c]
        subtract(row, prow, f)
        rhs = rhs.zip(prhs).map { |a, b| a - f * b }
      end

      next if row.empty?

      c = row.keys.min
      f = row[c]
      row.transform_values! { |v| v / f }
      rhs = rhs.map { |v| v / f }

      pivots.each_value do |pv|
        prow, prhs = pv
        g = prow[c]
        next unless g

        subtract(prow, row, g)
        pv[1] = prhs.zip(rhs).map { |a, b| a - g * b }
      end

      pivots[c] = [row, rhs]
    end

    pivots
  end

  private

  def subtract(target, source, factor)
    source.each do |k, v|
      nv = (target[k] || 0) - factor * v
      nv.zero? ? target.delete(k) : target[k] = nv
    end
  end
end

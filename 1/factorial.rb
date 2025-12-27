def factorial(n)
  raise ArgumentError, "Факториал определён только для неотрицательных чисел" if n < 0

  if n <= 1
    1
  else
    n * factorial(n - 1)
  end
end

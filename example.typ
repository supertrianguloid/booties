#import "@local/booties:0.1.0": bootstrap, getStats, jackknife
#import "@preview/suiji:0.4.0": gen-rng-f
#import "@preview/statastic:1.0.0"


= Example: Error in the Median

#let data = (
  28,
  -44,
  29,
  30,
  26,
  27,
  22,
  23,
  16,
)
Some of Newcomb's speed of light measurements are #data.
#let median = statastic.arrayMedian

The median is #median(data)

#let jack = jackknife(data, median)
Jackknife Error: #getStats(jack).stddev

#let bs_samples = 1000
#let bs = bootstrap(data, median, bs_samples)
Bootstrap Error: #getStats(bs).stddev

By default, `bootstrap()` seeds the `suiji` RNG with a seed of 0. We can also use our own random state like this:

#let rng = gen-rng-f(1337)
#let (rng, bs_2) = bootstrap(data, median, bs_samples, rng: rng)
Bootstrap Error: #getStats(bs_2).stddev

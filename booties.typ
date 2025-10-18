#import "@preview/suiji:0.4.0": choice-f, gen-rng-f

#let bootstrap(data, statistic, n_boot, rng: none) = {
  let return_rng = true
  if rng == none {
    rng = gen-rng-f(0)
    return_rng = false
  }
  let samples = ()
  let sample = ()
  for i in range(n_boot) {
    (rng, sample) = choice-f(rng, data, size: data.len())
    samples.push(statistic(sample))
  }
  if return_rng == true {
    (rng, (type: "bootstrap", data: samples))
  } else {
    (type: "bootstrap", data: samples)
  }
}

#let jackknife(data, statistic) = {
  let samples = ()
  for i in range(data.len()) {
    samples.push(statistic(data.slice(0, i) + data.slice(i + 1)))
  }
  (type: "jackknife", data: samples)
}

#let getStats(resample) = {
  let data = resample.data
  let mean = data.sum() / data.len()
  let num = 0
  for value in data {
    num += calc.pow(value - mean, 2)
  }
  let factor = if resample.type == "bootstrap" { 1 / (data.len() - 1) } else {
    (data.len() - 1) / data.len()
  }
  let variance = num * factor

  (variance: variance, stddev: calc.sqrt(variance))
}


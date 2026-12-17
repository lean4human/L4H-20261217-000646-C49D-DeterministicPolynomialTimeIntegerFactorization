# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can integer factorization be done in deterministic polynomial time?

## Original statement

    Is there a deterministic classical Turing machine and a fixed polynomial $P$ such that, on every positive integer $n$ given in binary, the machine halts within $P(\ell)$ steps and outputs the full prime factorization of $n$? Here $\ell$ is the length of the binary input.

## Source or original work

    Peter W. Shor, Algorithms for Quantum Computation: Discrete Logarithms and Factoring, FOCS 1994, Section 1, discussion of the classical problem. David Harvey, An exponent one-fifth algorithm for deterministic integer factorisation, Section 1, specifies the deterministic binary-input model.

## Definitions and assumptions

    The input is an integer $n\ge 1$ in binary without leading zeros, so $\ell=\lfloor\log_2 n\rfloor+1$. The output is a list of primes $p_1,\ldots,p_k$ in nondecreasing order, with $\prod_{i=1}^k p_i=n$. Each factor occurs with its full multiplicity. For $n=1$, the output is the empty list. The same machine and polynomial must work for every input.

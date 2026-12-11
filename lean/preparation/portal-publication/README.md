# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Saari’s Christoffel conjecture for Lyndon-factor minimizers

## Original statement

    Let $L(w)$ be the number of distinct Lyndon factors of a finite word $w$. Saari conjectured that for every length $n\ne 6$, every Lyndon word $w$ of length $n$ with $L(w)\le L(v)$ for every Lyndon word $v$ of length $n$ is a Christoffel word. The competitors range over finite totally ordered alphabets.

## Source or original work

    K. Saari, Lyndon words and Fibonacci numbers, as reproduced by Amy Glen, Jamie Simpson, and W. F. Smyth in Counting Lyndon factors, Section Five, Conjecture Seven, page eight.

## Definitions and assumptions

    A Lyndon word is nonempty and is strictly smaller in lexicographic order than each of its nontrivial cyclic rotations. A factor is a contiguous word $z$ with $w=uzv$. Equal factors count once. The count includes single letters and includes the whole word when it is Lyndon.
    
    For length $n\ge 2$, the Christoffel words that are Lyndon are the lower Christoffel words. On letters $a<b$, such a word has a reduced slope $p/n$ with integers $0<p<n$ and $\gcd(p,n)=1$. At position $i$, indexed from zero, its letter is $b$ if $\lfloor(i+1)p/n\rfloor-\lfloor ip/n\rfloor=1$, and $a$ otherwise. A single letter is the length-one case under the source’s description of Christoffel words as Lyndon factors of Sturmian words.

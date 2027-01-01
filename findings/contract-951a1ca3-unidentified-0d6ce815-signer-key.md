---
id: contract-951a1ca3-unidentified-0d6ce815-signer-key
format: 2
title: Bot treasury swaps its funds on ECDSA orders its owner can switch off
status: candidate
severity: LOW
justification: The live owner can switch signed swaps off by one call, but its own ECDSA key could turn them back
  on, so it must move.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  code: decompiled
  code_url: code/0x3bd98d9e987698eb3bb3930b8763ad4c331a9d58ed5c67e3ae1cf24d71968675.sol
  copies: 5
  family: '0x3bd98d9e987698eb3bb3930b8763ad4c331a9d58ed5c67e3ae1cf24d71968675'
  upgradeable: 'no'
  admin: '0x3bf77324ec75c24107077d90275ddaa14efc866f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Call setSwapEnabled(false), then transfer ownership to a post-quantum account; redeploy to keep swapping.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  has: 60015afa
  says: the runtime code calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: verifier
  call: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  fn: verifier()(address)
  is: '0xf1d96dc924eccfef9967a6b90dd6f5cc40ab6663'
  says: the verifier key at the block
  for:
  - evidence-1
  - what
- id: vcode
  code: '0xf1d96dc924eccfef9967a6b90dd6f5cc40ab6663'
  is: empty
  says: the verifier is an account without code
  for:
  - evidence-1
  - what
- id: owner
  call: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  fn: owner()(address)
  is: '0x3bf77324ec75c24107077d90275ddaa14efc866f'
  says: the owner at the block
  for:
  - justification
  - what
  - whose
- id: ownernonce
  nonce: '0x3bf77324ec75c24107077d90275ddaa14efc866f'
  min: 1
  says: the owner is a live account
  for:
  - notes
- id: swapon
  call: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  fn: swapEnabled()(bool)
  is: 'true'
  says: signed swaps are on at the block
  for:
  - what
- id: setswap-owner
  call: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  data: '0xe01af92c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3bf77324ec75c24107077d90275ddaa14efc866f'
  is: 0x
  says: the owner can call setSwapEnabled(false)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setswap-other
  call: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  data: '0xe01af92c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: no one else can
  for:
  - evidence-2
  - justification
- id: setverifier
  selector: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  fn: setVerifier(address)
  says: the code has the verifier setter
  for:
  - notes
- id: no1271
  bytecode: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - evidence-1
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
  - whose
- id: held-spark
  call: '0xe92ec83d8ea27f802393f084004491e463209acb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  is: 50004046000000000000000000
  says: The contract holds 50,004,046 SPARK at the block
  for:
  - what
  - notes
- id: setver-owner
  call: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3bf77324ec75c24107077d90275ddaa14efc866f'
  is: 0x
  says: the owner can replace the verifier
  for:
  - justification
  - what
- id: setver-other
  call: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: no one else can
  for:
  - notes
- id: owner-eoa
  code: '0x3bf77324ec75c24107077d90275ddaa14efc866f'
  is: empty
  says: 'the owner is an account without code: its ECDSA key is the one that can reopen swaps'
  for:
  - action
  - justification
  - what
- id: no-pause
  bytecode: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  has: 8456cb59
  absent: true
  says: no pause() selector
  for:
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review09 (finding review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: r-951a1ca3-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4), same design and owner as 0x0d6ce815 (no pause): only the owner can turn
    swaps off, and its own key could turn them back on, so the action adds moving ownership: LOW (candidate). Re-rated
    MEDIUM to LOW. The first refuter''s objection was applied; a second round agreed.'
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover-signed swaps, verifier() an empty account, swapEnabled true; owner-only e01af92c writes the swapEnabled byte (slot 2) and setVerifier replaces the key; 50,004,046 SPARK matches held-spark."
  claims: "ed1b66877fc00e509e30d930c516b7c6dd58f35d8e1bd1ffeda2398c02246527"
related: []
---

## What happens

This contract swaps its tokens on Uniswap on parameters its verifier key signs, checked with ecrecover only. The owner can switch swaps off, but it is a plain ECDSA account that could re-enable them or change the verifier. It holds no ETH and 50,004,046 SPARK.

## Evidence

- [verifier()](https://etherscan.io/address/0x951a1ca3ad7ad2e055226783d32c9e8a69188485#code) reads an account without code; the runtime calls ecrecover and has no ERC-1271 selector.
- [setSwapEnabled(false)](https://etherscan.io/address/0x951a1ca3ad7ad2e055226783d32c9e8a69188485#code) succeeds from the owner and reverts for anyone else.

## Reviewer notes

### Mechanism

Unverified code, read from the decompiler. The signed-swap entries check the reentrancy guard,  the swapEnabled flag ("Swap is disabled") and a deadline, then recover a signer from a digest of the swap parameters with ecrecover and compare it with verifier(); on a match the contract swaps its own token balance through a Uniswap router. The source is not verified, so other exits (sweeps, rescues) were not read; the owner could hold more ways out than the ones listed. The fix is a new deployment the owner moves funds to, as the code allows. A forger who recovers the verifier key reaches the contract's token balance. setSwapEnabled(bool) is owner-only and clears the flag; setVerifier replaces the key. The owner is a live account without code; its own ECDSA key could turn swaps back on, so a closed path stays dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: MEDIUM by redeployment: one known operator closes the path by a setting (setSwapEnabled(false), checked from the owner).
- Ruled out: an ERC-1271 path for a verifier with code: no 0x1626ba7e selector in the code.
- Ruled out: a path closed for good: the owner's own ECDSA key can reopen it (setSwapEnabled, setVerifier).

### Questions

- Which other ERC-20 tokens does the contract hold at the block? Only SPARK was read (50,004,046, unpriced); the explorer's other listed tokens were dust or spam.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

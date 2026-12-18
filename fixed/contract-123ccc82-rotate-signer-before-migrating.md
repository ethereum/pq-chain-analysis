---
id: contract-123ccc82-rotate-signer-before-migrating
format: 2
title: Withdrawals stop if the stored signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x123ccc82f1e0b16ad9a8e2abbf4e381ad9b4a6de'
  code: bytecode
  code_url: https://etherscan.io/address/0x123ccc82f1e0b16ad9a8e2abbf4e381ad9b4a6de#code
  copies: 1
  upgradeable: 'no'
  admin: '0xda3a418e03ce2cde8ad531e4da9bb850f436f0f0'
value:
  usd: 55
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x123ccc82f1e0b16ad9a8e2abbf4e381ad9b4a6de'
  fn: signer()(address)
  is: '0xaa626c53d04ab6d913de711457491f7cf2cdd183'
  says: the stored signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xaa626c53d04ab6d913de711457491f7cf2cdd183'
  is: empty
  says: the signer account has no code today
  for:
  - what
- id: owner
  call: '0x123ccc82f1e0b16ad9a8e2abbf4e381ad9b4a6de'
  fn: owner()(address)
  is: '0xda3a418e03ce2cde8ad531e4da9bb850f436f0f0'
  says: the owner
  for:
  - what
- id: owner-nonce
  nonce: '0xda3a418e03ce2cde8ad531e4da9bb850f436f0f0'
  is: 66
  says: the owner key has sent transactions
  for:
  - notes
- id: setsigner-owner
  call: '0x123ccc82f1e0b16ad9a8e2abbf4e381ad9b4a6de'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0xda3a418e03ce2cde8ad531e4da9bb850f436f0f0'
  is: 0x
  says: the owner can call setSigner
  for:
  - action
  - justification
  - what
- id: setsigner-other
  call: '0x123ccc82f1e0b16ad9a8e2abbf4e381ad9b4a6de'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: not owner
  says: other accounts cannot call setSigner
  for:
  - justification
  - what
- id: prefix
  bytecode: '0x123ccc82f1e0b16ad9a8e2abbf4e381ad9b4a6de'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes an Ethereum signed message
  for:
  - evidence-1
  - what
- id: invalid-sig
  bytecode: '0x123ccc82f1e0b16ad9a8e2abbf4e381ad9b4a6de'
  has: 696e76616c696420736967
  says: the code reverts with invalid sig
  for:
  - evidence-1
  - what
- id: credit
  bytecode: '0x123ccc82f1e0b16ad9a8e2abbf4e381ad9b4a6de'
  has: 776974686472617720616d6f756e74206d6f7265207468616e20637265646974
  says: the signed function is a withdrawal bounded by a credit
  for:
  - notes
- id: tx
  tx: '0x052894ada6525e08e6686db069c97289c29d435dcd0b300bbd195fe9d82ba43f'
  to: '0x123ccc82f1e0b16ad9a8e2abbf4e381ad9b4a6de'
  ok: true
  says: a signed withdrawal succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-123ccc82-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: activity: the card should say the contract has been dormant since April 2022 (its last withdrawal
    at block 14,510,139) and that the owner could restart it (the card was edited after this answer)'
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract whose token withdrawals need an ECDSA signature from a stored signer key;
    the live owner can replace it with setSigner. Re-rated from LOW to INFORMATIONAL PQ-17, a candidate on bytecode
    evidence. The card verifier asked that it say the contract is quiet: the card now says nothing called it in
    the 90 days to the block (the header''s count) and that the owner can restart it; how long it has been unused
    stays an open question.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run OK: stored signer is a codeless account, owner (also codeless, nonce 66) can call setSigner and others revert, ecrecover is called with GAS and no code-size or ERC-1271 branch before it; PQ-17 INFORMATIONAL with a live rotation path fits the rules."
  claims: "f32bda60dbe5f827580e605aee99d61b2bec209f980d38d00f4cee51389c9d9e"
related: []
---

## What happens

This contract pays token withdrawals that need a signature from one stored signer key. If that key's account takes real code, withdrawals fail; an EIP-7702 delegation keeps working. The owner can replace it. Nobody called it in the 90 days to the block; the owner can restart it.

## Evidence

- [Bytecode](https://etherscan.io/address/0x123ccc82f1e0b16ad9a8e2abbf4e381ad9b4a6de#code) checks an Ethereum signed-message signature and reverts with "invalid sig".
- [A withdrawal](https://etherscan.io/tx/0x052894ada6525e08e6686db069c97289c29d435dcd0b300bbd195fe9d82ba43f) signed by the stored signer succeeded.

## Reviewer notes

### Mechanism

Unverified code (3,156 bytes). Function 0xaf148e2b (withdraw) requires the caller to be the account named in its arguments, checks the amount against a credit read from tokenSource (0x74fa8387...), recovers an Ethereum signed-message hash with ecrecover forwarding all gas, compares the result with the signer in storage slot 1 (signer()), reverts "invalid sig" on mismatch, then transfers the token. setSigner (0x6c19e783) and setOwner (0x13af4035) are owner-only (revert "not owner"); the owner in slot 0 is an account without code that has sent 66 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch: the code makes no call that could ask the signer; the only static calls are the precompile, balanceOf and the credit source.
- Ruled out: Fixed gas: the recovery forwards GAS, not a constant.
- Ruled out: Unset key: signer() is 0xaa626c53d04ab6d913de711457491f7cf2cdd183, an account without code.

### Questions

- Whose are the 55 USDC the contract holds (users' credits or the operator's float)?
- How long has the contract been unused, and is the owner likely to restart it? The study's last recorded recovery is at block 14,510,139 (2022); nothing at the block shows more.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

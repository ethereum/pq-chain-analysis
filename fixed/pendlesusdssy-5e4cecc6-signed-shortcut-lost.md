---
id: pendlesusdssy-5e4cecc6-signed-shortcut-lost
format: 2
title: Pendle sUSDS SY permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5e4cecc6676ef448f20822d2449bc1bde1432eb4"
  name: "PendleSUSDSSY"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5e4cecc6676ef448f20822d2449bc1bde1432eb4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e"
value:
  usd: 696385
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Holders whose accounts take real code approve with a direct call instead of a permit signature.
evidence_level: source
checks:
- id: permit
  source: "0x5e4cecc6676ef448f20822d2449bc1bde1432eb4"
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20Permit.sol
  lines: [49, 50]
  has: "address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, \"ERC20Permit: invalid signature\");"
  says: permit recovers the signer with ECDSA and requires the holder
  for: [what, evidence-1]
- id: permit-foreign
  call: "0x5e4cecc6676ef448f20822d2449bc1bde1432eb4"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "ERC20Permit: invalid signature"
  says: a permit whose signature recovers anyone but the holder is refused
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0x5e4cecc6676ef448f20822d2449bc1bde1432eb4"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [evidence-1]
- id: approve-src
  source: "0x5e4cecc6676ef448f20822d2449bc1bde1432eb4"
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20.sol
  line: 129
  has: "function approve(address spender, uint256 amount) external virtual override returns (bool) {"
  says: approve is the direct path
  for: [action]
- id: approve
  call: "0x5e4cecc6676ef448f20822d2449bc1bde1432eb4"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, justification, action]
- id: supply
  call: "0x5e4cecc6676ef448f20822d2449bc1bde1432eb4"
  fn: totalSupply()(uint256)
  is: "622291123170818558194450"
  says: 622,291 SY are in circulation
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: a foreign permit signature reverts with ERC20Permit: invalid signature and approve needs no signature."
  claims: "751f9e59e161d7bc187e60810bb8732af6ce20525e02b0e8d64054d26049846c"
related: []
---

## What happens

This Pendle SY token for sUSDS has a permit that lets a holder approve a spender with an ECDSA signature instead of a
transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x5e4cecc6676ef448f20822d2449bc1bde1432eb4#code) recovers the signer with ECDSA and requires the holder; the code has
  no ERC-1271 check.
- [The token](https://etherscan.io/address/0x5e4cecc6676ef448f20822d2449bc1bde1432eb4#readContract) lets the holder call approve directly; 622,291 SY are in
  circulation.

## Reviewer notes

### Mechanism

PendleSUSDSSY inherits PendleERC20Permit, whose permit (lines 34-53) builds the EIP-712 digest, recovers it with
OpenZeppelin's ECDSA.recover (line 49) and requires the holder (line 50). approve (PendleERC20.sol, line 129) sets the
caller's allowance directly. Under EIP-8151 a holder whose account has real code is not recovered, so only its permits
stop; the token is not upgradeable.

### Checks

- Header facts at block 26,590,000; row 870 of the post-snapshot rows (#465, task #600), family `0x39eab30e`.
- A permit with a foreign signature reverts "ERC20Permit: invalid signature"; approve from any address returns true.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #600).

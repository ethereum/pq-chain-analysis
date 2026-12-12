---
id: trumpderangementsyndrome-16983f25-signed-shortcut-lost
format: 2
title: TDS token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16983f25634f54e44f47e610011dcf4002816a37'
  name: TrumpDerangementSyndrome
  code: verified
  code_url: https://etherscan.io/address/0x16983f25634f54e44f47e610011dcf4002816a37#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa3e5006a0736f3b5adb1e2a6b68f431ebab99215'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders directly, not by permit, from any holder account before it takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x16983f25634f54e44f47e610011dcf4002816a37'
  file: TrumpDerangementSyndrome.sol
  line: 2355
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x16983f25634f54e44f47e610011dcf4002816a37'
  file: TrumpDerangementSyndrome.sol
  lines:
  - 2356
  - 2358
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered signer is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x16983f25634f54e44f47e610011dcf4002816a37'
  file: TrumpDerangementSyndrome.sol
  line: 2360
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: permit-guards
  source: '0x16983f25634f54e44f47e610011dcf4002816a37'
  file: TrumpDerangementSyndrome.sol
  lines:
  - 2347
  - 2351
  has: if (block.timestamp > deadline) {
  says: permit's only guards before the recovery are the deadline and the owner's nonce
  for:
  - notes
- id: zero-recovery
  source: '0x16983f25634f54e44f47e610011dcf4002816a37'
  file: TrumpDerangementSyndrome.sol
  lines:
  - 1107
  - 1109
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero result from ecrecover is reported as an invalid signature
  for:
  - what
- id: zero-revert
  source: '0x16983f25634f54e44f47e610011dcf4002816a37'
  file: TrumpDerangementSyndrome.sol
  lines:
  - 1131
  - 1132
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature on an invalid signature
  for:
  - what
- id: approve
  source: '0x16983f25634f54e44f47e610011dcf4002816a37'
  file: TrumpDerangementSyndrome.sol
  lines:
  - 439
  - 443
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x16983f25634f54e44f47e610011dcf4002816a37'
  fn: name()(string)
  is: Trump Derangement Syndrome
  says: the token is named Trump Derangement Syndrome
  for:
  - what
- id: paused
  call: '0x16983f25634f54e44f47e610011dcf4002816a37'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: supply
  call: '0x16983f25634f54e44f47e610011dcf4002816a37'
  fn: totalSupply()(uint256)
  is: '34000000000000000000000000000'
  says: 34 billion tokens exist
  for:
  - what
  - whose
- id: owner
  call: '0x16983f25634f54e44f47e610011dcf4002816a37'
  fn: owner()(address)
  is: '0xa3e5006A0736F3b5ADB1E2a6b68F431ebAB99215'
  says: the token's owner is 0xa3e5...9215
  for:
  - what
  - whose
- id: owner-code
  code: '0xa3e5006a0736f3b5adb1e2a6b68f431ebab99215'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: bal-owner
  call: '0x16983f25634f54e44f47e610011dcf4002816a37'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa3e5006a0736f3b5adb1e2a6b68f431ebab99215'
  is: '30600000000000000000000000000'
  says: the owner holds 30.6 billion tokens, 90% of the supply
  for:
  - what
  - whose
- id: bal-other
  call: '0x16983f25634f54e44f47e610011dcf4002816a37'
  fn: balanceOf(address)(uint256)
  args:
  - '0x44205c923430446a5891aa8245c858bdf4cac75c'
  is: '3400000000000000000000000000'
  says: 0x4420...c75c holds the other 3.4 billion tokens
  for:
  - what
  - whose
- id: other-owner
  call: '0x44205c923430446a5891aa8245c858bdf4cac75c'
  fn: owner()(address)
  is: '0xa3e5006A0736F3b5ADB1E2a6b68F431ebAB99215'
  says: 0x4420...c75c is owned by the token's owner
  for:
  - what
  - whose
- id: other-code
  code: '0x44205c923430446a5891aa8245c858bdf4cac75c'
  is: contract
  says: 0x4420...c75c is a contract
  for:
  - notes
- id: permit-nonce-owner
  call: '0x16983f25634f54e44f47e610011dcf4002816a37'
  fn: nonces(address)(uint256)
  args:
  - '0xa3e5006a0736f3b5adb1e2a6b68f431ebab99215'
  is: '0'
  says: the owner has never had a permit accepted
  for:
  - notes
- id: permit-nonce-other
  call: '0x16983f25634f54e44f47e610011dcf4002816a37'
  fn: nonces(address)(uint256)
  args:
  - '0x44205c923430446a5891aa8245c858bdf4cac75c'
  is: '0'
  says: 0x4420...c75c has never had a permit accepted
  for:
  - notes
- id: owner-nonce-before
  nonce: '0xa3e5006a0736f3b5adb1e2a6b68f431ebab99215'
  is: 9
  at: 23059448
  says: the owner had sent 9 transactions before block 23,059,449
  for:
  - evidence-2
  - what
- id: owner-nonce-at
  nonce: '0xa3e5006a0736f3b5adb1e2a6b68f431ebab99215'
  is: 10
  at: 23059449
  says: the owner sent its tenth transaction in block 23,059,449
  for:
  - evidence-2
  - what
- id: owner-nonce-now
  nonce: '0xa3e5006a0736f3b5adb1e2a6b68f431ebab99215'
  is: 10
  says: the owner has sent nothing since block 23,059,449
  for:
  - evidence-2
  - what
- id: send-tx
  tx: '0x9a12ac85bb9ff2e2b35bb1fcdfffad8c1fd744cef86fc30c3cf38e3f322d3655'
  to: '0x16983f25634f54e44f47e610011dcf4002816a37'
  ok: true
  says: the owner's transaction in block 23,059,449 called the token and succeeded
  for:
  - evidence-2
- id: send-log
  logs: '0x16983f25634f54e44f47e610011dcf4002816a37'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 23059449
  to: 23059449
  count: 1
  has: 44205c923430446a5891aa8245c858bdf4cac75c
  says: the token's one transfer in block 23,059,449 goes to 0x4420...c75c
  for:
  - evidence-2
- id: old-token-code
  code: '0x58d557e305e286d7aa1ab490dbcf098ac686cfb3'
  is: contract
  at: 23016812
  says: the owner's other TDS token already had code at block 23,016,812
  for:
  - notes
- id: old-token-owner
  call: '0x58d557e305e286d7aa1ab490dbcf098ac686cfb3'
  fn: owner()(address)
  is: '0xa3e5006A0736F3b5ADB1E2a6b68F431ebAB99215'
  says: the other TDS token has the same owner
  for:
  - notes
- id: this-code-before
  code: '0x16983f25634f54e44f47e610011dcf4002816a37'
  is: empty
  at: 23016812
  says: this address had no code at block 23,016,812
  for:
  - notes
- id: this-code-at
  code: '0x16983f25634f54e44f47e610011dcf4002816a37'
  is: contract
  at: 23016813
  says: this token was deployed in block 23,016,813
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-16983f25, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TDS token 0x1698 (the owner''s later TDS deployment; the earlier 0x58d5 is already a finding):
    permit is ECDSA only; approve stays open; not paused, so live. The owner (no code) holds 30.6B of 34B and its
    sale contract 0x4420 (nothing sold) the other 3.4B (whose = operator); neither used permit; the owner sent nothing
    since block 23,059,449. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code establish PQ-19; pinned checks confirm the live path, holdings and owner history, and the brief lists no duplicate."
  claims: "e3bb644ba1f9bd35c95c1215e820c226fb8a40ac0c1eced02daea9fceb511daa"
related: []
---

## What happens

The TDS token lets holders approve spenders by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit, not approve; an EIP-7702 delegation keeps working. The owner and a contract it owns hold all 34 billion; the owner has sent nothing since block 23,059,449.

## Evidence

- [permit](https://etherscan.io/address/0x16983f25634f54e44f47e610011dcf4002816a37#code) sets an allowance only when ECDSA recovery returns the owner; approve sets it for the caller with no signature.
- [The owner's last transaction](https://etherscan.io/tx/0x9a12ac85bb9ff2e2b35bb1fcdfffad8c1fd744cef86fc30c3cf38e3f322d3655) moved 3.4 billion TDS to 0x4420...c75c.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 2338-2361) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal owner before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover turns a zero recovery into InvalidSignature (line 1109) and recover reverts with ECDSAInvalidSignature() (line 1132). There is no ERC-1271 branch. approve (lines 439-443) sets the caller's allowance without a signature, so the act stays open by a direct call. permit sets the allowance through _approve, which does not pass through the paused _update, and has no guard besides the deadline and the nonce; the token is not paused at the block either, so the path is live. At the block the supply is 34 billion TDS: the owner 0xa3e5...9215, an account with no code, holds 30.6 billion and 0x4420...c75c, a contract whose owner is the same account, holds 3.4 billion. Neither has had a permit accepted (nonces 0). The owner's nonce went from 9 to 10 at block 23,059,449, in the transfer of 3.4 billion TDS to 0x4420...c75c, and is still 10.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit recovers with ECDSA only (lines 2355-2358).
- Ruled out: a rated issue: the recovery forwards all gas through the precompile, and nobody holds a permit the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has no pause or switch; only the deadline and the per-owner nonce guard it, and paused() is false.
- Ruled out: a retired copy: the owner's other TDS token 0x58d5...cfb3 already had code at block 23,016,812, when this address had none, so this address is the later deployment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

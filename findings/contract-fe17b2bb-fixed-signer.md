---
id: contract-fe17b2bb-fixed-signer
format: 2
title: Trading contract's fixed signer key fails if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if its one signer moves its account to real code; the key is a constant and cannot be
  replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe17b2bb237a4f4c28470ade25be917dfb0da56e'
  code: bytecode
  code_url: https://etherscan.io/address/0xfe17b2bb237a4f4c28470ade25be917dfb0da56e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Deploy a new contract with a new signer before the signer's account takes real code; this one's signer cannot
  be replaced.
evidence_level: executed
checks:
- id: owner-cmp
  bytecode: '0xfe17b2bb237a4f4c28470ade25be917dfb0da56e'
  has: 7f0000000000000000000000004c078f5c6d8ae27109385dec542e21781d4f58d5169116036104c557
  says: the recovered address is compared with the constant 0x4c078f5c...58d5 and the order is refused on mismatch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xfe17b2bb237a4f4c28470ade25be917dfb0da56e'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: owner-call
  call: '0xfe17b2bb237a4f4c28470ade25be917dfb0da56e'
  fn: OWNER()(address)
  is: '0x4c078f5c6d8AE27109385DEc542e21781d4F58D5'
  says: the contract's owner constant is the signer key
  for:
  - action
  - justification
- id: signer-delegated
  code: '0x4c078f5c6d8ae27109385dec542e21781d4f58d5'
  is: delegation
  target: '0x595481d5e74cf6c8c6c7d1db8889f0cf0cc66b63'
  says: the signer is an account with an EIP-7702 delegation, not real code
  for:
  - justification
  - what
- id: no-1271
  selector: '0xfe17b2bb237a4f4c28470ade25be917dfb0da56e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: tx-withdraw
  tx: '0x5e26205cc9097ca2929a836cdb035efecbe5f1abb1d34ee713f06b1334b135ba'
  to: '0xfe17b2bb237a4f4c28470ade25be917dfb0da56e'
  ok: true
  says: a signed order sent by a relayer succeeded
  for:
  - evidence-2
  - what
- id: replay-code
  replay: '0x5e26205cc9097ca2929a836cdb035efecbe5f1abb1d34ee713f06b1334b135ba'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the signer, the same order reverts
  for:
  - evidence-2
  - what
- id: replay-delegated
  replay: '0x5e26205cc9097ca2929a836cdb035efecbe5f1abb1d34ee713f06b1334b135ba'
  run: eip8151_signer_delegated
  ok: true
  says: under EIP-8151 with an EIP-7702 delegation at the signer, the order still succeeds
  for:
  - what
- id: tx-trade
  tx: '0x156ccb11930b2df65418e68dcf4ac4cf3c1fbc6b10a44e423d4244de1bdb04e9'
  to: '0xfe17b2bb237a4f4c28470ade25be917dfb0da56e'
  ok: true
  says: a signed trade order (0x60b9af76) sent by a relayer succeeded and swapped in a Uniswap v4 pool
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe17b2bb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the field is empty; it should say ''Deploy a new contract with a new signer before the
    signing key''s account gets real code; the key cannot be replaced.'' (the card was edited after this answer)'
- who: reader-83, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap v4 order contract: signed orders are accepted only from one ECDSA signer,
    0x4c078f5c..., written into the code as a constant with no setter and no ERC-1271 path; if that signer''s account
    takes real code its orders fail, while its current EIP-7702 delegation keeps working (replays show both). INFORMATIONAL
    PQ-17 fixed-signer notice, a candidate on bytecode with open questions (the unguarded execute path, PoolManager
    claims, whose funds). Correction after the refuter''s objection: the action was empty; it now says to deploy
    a new contract with a new signer before the signer''s account takes real code, since this one''s signer cannot
    be replaced, backed by the constant-compare checks.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts hold: the recovered signer is compared with a constant, no ERC-1271 selector, the signer holds an EIP-7702 delegation, replays fail with real code and pass delegated; the action follows from the constant signer. Candidate with open questions; INFORMATIONAL PQ-17 fixed-signer fits."
  claims: "f44269dcd244a4a7a0c31e77906ad98545e32ddfc6c324e99ae81d59533f4b03"
related: []
---

## What happens

This contract runs Uniswap v4 trades and withdrawals on orders signed by one key written into its code. If that key's account takes real code, the contract rejects its orders; the EIP-7702 delegation it has today keeps working.

## Evidence

- In the [contract's bytecode](https://etherscan.io/address/0xfe17b2bb237a4f4c28470ade25be917dfb0da56e#code) the recovered signer is compared with a constant address, with no ERC-1271 fallback.
- This [signed withdrawal](https://etherscan.io/tx/0x5e26205cc9097ca2929a836cdb035efecbe5f1abb1d34ee713f06b1334b135ba) succeeds today and reverts when the signer has real code.

## Reviewer notes

### Mechanism

Unverified code. Selector 0xadce8a24 (token, amount, recipient, nonce, deadline, signature) checks the deadline and the nonce map, hashes the order, and calls a helper (0x2675) that splits a 65-byte signature and calls the ecrecover precompile with all remaining gas. At 0x031b the result is compared with the PUSH32 constant 0x4c078f5c...58d5 (also returned by OWNER() and msgSender()); a mismatch reverts with 0x05312688. On a match it marks the nonce used and calls PoolManager.unlock (0x48c89491); in tx 0x5e26... the callback burned this contract's USDC claims in the PoolManager and sent the USDC to the order's recipient. Selector 0x60b9af76 recovers the same way (the constant appears again at 0x07fa) and also requires msg.sender to be the taker named in the order. Both real orders were sent by 0x3a062313..., not by the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a replaceable signer: the signer is a PUSH32 constant in the runtime code, the address has no EIP-1967 implementation slot and the scaffold reads it as not upgradeable.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a break under EIP-8151 alone: the replay of the signed withdrawal succeeds under EIP-8151 and with the signer delegated; recovery forwards all gas.
- Ruled out: the signer already having real code: it holds an EIP-7702 delegation to 0x595481d5e74cf6c8c6c7d1db8889f0cf0cc66b63 at the block.

### Questions

- Who holds the signing key 0x4c078f5c6d8ae27109385dec542e21781d4f58d5 and whose funds pass through this contract? The code is unverified and no team is named, so the action and whose are left empty.
- Does execute (0x3593564c) or any other function let the key holder move the contract's PoolManager claims without a signature? The code is unverified and that path was not followed.
- Which PoolManager claim ids does the contract hold at the block? Claims of ETH, USDC, USDT, WETH and 0xd5421825... read zero; others need the PoolManager's logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

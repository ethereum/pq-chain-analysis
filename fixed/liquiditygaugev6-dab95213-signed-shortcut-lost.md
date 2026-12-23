---
id: liquiditygaugev6-dab95213-signed-shortcut-lost
format: 2
title: crvInosETH gauge holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdab95213c08fff4f3232ea8d0c8fe42027e430f3'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xdab95213c08fff4f3232ea8d0c8fe42027e430f3#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: executed
checks:
- id: permit-fn
  selector: '0xdab95213c08fff4f3232ea8d0c8fe42027e430f3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xdab95213c08fff4f3232ea8d0c8fe42027e430f3'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: symbol
  call: '0xdab95213c08fff4f3232ea8d0c8fe42027e430f3'
  fn: symbol()(string)
  is: crvInosETH-gauge
  says: the token's symbol is crvInosETH-gauge
  for:
  - what
- id: permit-body
  source: '0xdab95213c08fff4f3232ea8d0c8fe42027e430f3'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: permit is defined here
  for:
  - notes
- id: recover
  source: '0xdab95213c08fff4f3232ea8d0c8fe42027e430f3'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-set
  source: '0xdab95213c08fff4f3232ea8d0c8fe42027e430f3'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xdab95213c08fff4f3232ea8d0c8fe42027e430f3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdab95213c08fff4f3232ea8d0c8fe42027e430f3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: no-1271-call
  call: '0xdab95213c08fff4f3232ea8d0c8fe42027e430f3'
  data: '0xd505accf00000000000000000000000072e5bff8eb7885f8c7693a0359907f866db6e6cf000000000000000000000000dddddddddddddddddddddddddddddddddddddddd0000000000000000000000000000000000000000000000001bc16d674ec800000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001b608d6441db0d2354b980c7cc771c73c4fe03559ef125f8af3d00e841aa3f18d33c25be60dd78f8550a02c85397713fb3762ac8ce51a39737e3894c8a623935f0'
  from: '0x72e5bff8eb7885f8c7693a0359907f866db6e6cf'
  override:
    '0x72e5bff8eb7885f8c7693a0359907f866db6e6cf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: 'with an ERC-1271 stub at the owner and a signature that does not verify, permit reverts: the contract never
    asks the owner''s account'
  for:
  - evidence-1
  - evidence-3
  - what
- id: stub-answers
  call: '0x72e5bff8eb7885f8c7693a0359907f866db6e6cf'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x72e5bff8eb7885f8c7693a0359907f866db6e6cf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the stub in no-1271-call answers ERC-1271's magic value when it is called
  for:
  - notes
- id: permit-ok
  call: '0xdab95213c08fff4f3232ea8d0c8fe42027e430f3'
  data: '0xd505accf00000000000000000000000072e5bff8eb7885f8c7693a0359907f866db6e6cf000000000000000000000000dddddddddddddddddddddddddddddddddddddddd0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001b608d6441db0d2354b980c7cc771c73c4fe03559ef125f8af3d00e841aa3f18d33c25be60dd78f8550a02c85397713fb3762ac8ce51a39737e3894c8a623935f0'
  from: '0x72e5bff8eb7885f8c7693a0359907f866db6e6cf'
  is: '0000000000000000000000000000000000000000000000000000000000000001'
  says: 'a permit with a valid holder signature (a test key) succeeds: the signed path works without code'
  for:
  - evidence-3
  - justification
- id: all-gas
  bytecode: '0xdab95213c08fff4f3232ea8d0c8fe42027e430f3'
  has: 60015afa
  says: 'GAS is pushed immediately before the STATICCALL to the recovery precompile: all remaining gas, no fixed
    limit'
  for:
  - notes
- id: factory
  call: '0xdab95213c08fff4f3232ea8d0c8fe42027e430f3'
  fn: factory()(address)
  is: '0x6a8cbed756804b16e05e741edabd5cb544ae21bf'
  says: 'the gauge''s factory is set: the address is an initialized, deployed gauge'
  for:
  - notes
- id: supply
  call: '0xdab95213c08fff4f3232ea8d0c8fe42027e430f3'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the gauge holds no deposits at the block: totalSupply is 0'
  for:
  - what
- id: killed
  call: '0xdab95213c08fff4f3232ea8d0c8fe42027e430f3'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dab95213, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve crvInosETH LiquidityGaugeV6 gauge: a holder approves a spender
    by an owner-signed EIP-2612 permit (assert ecrecover(digest) == _owner, line 573) or a direct approve (line
    527), with no ERC-1271 branch (both selectors absent from the 10,725 bytes; with an always-valid ERC-1271 stub
    at the holder a permit still reverts) and all-gas recovery (60015afa, one occurrence). INFORMATIONAL PQ-19 migration
    notice: nothing breaks unless a holder''s own account takes real code, approve keeps working, and an EIP-7702
    delegation recovers permit (fix: approve directly or keep the delegation); the gauge is not killed but empty
    at the block. No corrections: author and refuter agree, and the card carries the ruling''s attempts as checks
    — the refuter re-ran the valid permit, the stub differential, approve from an unrelated account, the empty state
    and the code identity; the author''s own tooling slips were fixed before acceptance.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit exists (0xd505accf) and asserts ecrecover(digest) == _owner (line 573); approve exists (0x095ea7b3) and sets the caller's allowance with no signature (line 527); neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the 10,725 runtime bytes, and the executed differential proves the recovered address is the only gate (a valid test-key permit returns true; with an ERC-1271 stub at the owner a non-verifying signature still reverts); the recovery precompile is called with all remaining gas (60015afa); the gauge is an initialized instance (factory set), not killed, and empty at block 26,438,999 (totalSupply 0), its symbol reading crvInosETH-gauge. PQ-19 fits (a signed permit lost for an account with real code beside a direct approve), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. No other card is filed for this contract."
  claims: "1e7852892e091ccfc343efdd379dec14995561ebc9017c4c0282ee981ebfc51d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover to return the owner and still reverts with a stub that does answer ERC-1271; approve needs no signature; every check holds at the block"
  claims: "4452ee71a47ebd6478b4f5716cf519ffc7488846e06fa24da0b5333c9cf0a8ed"
related: []
---

## What happens

The crvInosETH gauge lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The gauge is not killed and its supply is 0 at the block, so only future depositors are affected.

## Evidence

- [permit](https://etherscan.io/address/0xdab95213c08fff4f3232ea8d0c8fe42027e430f3#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xdab95213c08fff4f3232ea8d0c8fe42027e430f3#code) sets the caller's own allowance without a signature.
- A [permit](https://etherscan.io/address/0xdab95213c08fff4f3232ea8d0c8fe42027e430f3#code) call with a valid holder signature succeeds at the block; with an ERC-1271 stub at the holder and a bad signature it still reverts.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, line 534) hashes the EIP-2612 message (keccak256 of 0x1901, the domain separator and the typehash struct, lines 559-572), recovers the signer with ecrecover and requires it to equal _owner (line 573), then sets allowance[_owner][_spender] (line 575). approve (line 514) sets allowance[msg.sender][_spender] with no signature (line 527). No branch of permit or approve calls the holder's account: an ERC-1271 interface is declared at lines 27-28 and named in the docstring, but neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code. Executed at the block: a permit with a signature a test key made over the standard message for owner 0x72e5bff8eb7885f8c7693a0359907f866db6e6cf (digest 0x73e11eeff34112930ddcfc08dfb335fd536776e888aa666b319aab37bc9bb1d7) returned true; the same call with an ERC-1271 stub at the owner that always returns the magic value was still refused on a signature that did not verify, and accepted when the signature verified, so the recovered address is the only gate. The recovery precompile is called with all remaining gas (GAS immediately before the STATICCALL), so no fixed gas limit stands beside it. The verified source recovers a signature only in permit (line 573).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, permit has no branch that calls _owner, and an executed call with an ERC-1271 stub at the owner was still refused on a signature that did not verify
- Ruled out: a fixed-gas recovery (the fixed-gas root issue): the code pushes GAS immediately before the STATICCALL to the precompile, so permit spends all remaining gas, not a fixed 3,000
- Ruled out: an unused or uninitialized copy: the factory is set, is_killed is false, and the dossier's 90-day window holds a transaction at this address; its supply is 0 at the block
- Ruled out: another signed path: the verified source recovers a signature only in permit (line 573), and the study's scan counts one recovery site for this code

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4898: the ERC-1271 stub in no-1271-call never gave the magic value; it is replaced by one that does (stub-answers), and permit still reverts.

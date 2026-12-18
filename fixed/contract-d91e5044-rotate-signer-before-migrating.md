---
id: contract-d91e5044-rotate-signer-before-migrating
format: 2
title: Signed deposits stop if the intent signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the intent signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd91e504407a41f30109b6526d528fe79f6f2a7c0'
  code: bytecode
  code_url: https://etherscan.io/address/0xd91e504407a41f30109b6526d528fe79f6f2a7c0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x03f63470d15403a02f9a410986ed3578d17d5ab9'
value:
  usd: 316
  basis: held
activity:
  txs_90d: 39
impact: liveness
action: Replace the intent signer with setIntentSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0xd91e504407a41f30109b6526d528fe79f6f2a7c0'
  has: 600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614611e3b576040517f8baa579f
  says: the recovered address is compared with the key in slot 5; a mismatch reverts with InvalidSignature()
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xd91e504407a41f30109b6526d528fe79f6f2a7c0'
  has: 5b6000600188888888604051
  says: the recovery is a staticcall to precompile 0x01
  for:
  - notes
- id: verify-call-1
  bytecode: '0xd91e504407a41f30109b6526d528fe79f6f2a7c0'
  has: 878787611c24
  says: a deposit body calls the signature verifier at 0x1c24
  for:
  - what
- id: signer
  call: '0xd91e504407a41f30109b6526d528fe79f6f2a7c0'
  fn: intentSigner()(address)
  is: '0x29f1faf2f21627d9ccb76e80db74b17ef854fa98'
  says: the stored intent signer at the block
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0xd91e504407a41f30109b6526d528fe79f6f2a7c0'
  slot: '0x5'
  is: '0x00000000000000000000000029f1faf2f21627d9ccb76e80db74b17ef854fa98'
  says: slot 5 holds the intent signer
  for:
  - notes
- id: signer-code
  code: '0x29f1faf2f21627d9ccb76e80db74b17ef854fa98'
  is: empty
  says: the intent signer has no code at the block
  for:
  - notes
- id: set-owner-only
  bytecode: '0xd91e504407a41f30109b6526d528fe79f6f2a7c0'
  has: 5b610a99611f8c56
  says: setIntentSigner first jumps to the owner check at 0x1f8c
  for:
  - action
  - justification
  - what
- id: owner-revert
  bytecode: '0xd91e504407a41f30109b6526d528fe79f6f2a7c0'
  has: 1461201157611fd56120a7565b6040517f118cdaa7
  says: the owner check reverts with OwnableUnauthorizedAccount for any other caller
  for:
  - notes
- id: set-slot5
  bytecode: '0xd91e504407a41f30109b6526d528fe79f6f2a7c0'
  has: 6000600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff16905081600560006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setIntentSigner writes the new key into slot 5
  for:
  - action
  - justification
  - what
- id: set-selector
  selector: '0xd91e504407a41f30109b6526d528fe79f6f2a7c0'
  fn: setIntentSigner(address)
  says: setIntentSigner is in the code
  for:
  - notes
- id: owner
  call: '0xd91e504407a41f30109b6526d528fe79f6f2a7c0'
  fn: owner()(address)
  is: '0x03f63470d15403a02f9a410986ed3578d17d5ab9'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x03f63470d15403a02f9a410986ed3578d17d5ab9'
  min: 455
  says: the owner has sent transactions and can act
  for:
  - notes
- id: paused
  call: '0xd91e504407a41f30109b6526d528fe79f6f2a7c0'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: deposit-tx
  tx: '0xc8d94156ee2a9216e6c6203faa0dc74796e2f7eab4ab53f6d33e97382703f59a'
  to: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  ok: true
  says: a signed deposit, redeemed through a delegation manager, succeeded
  for:
  - evidence-2
  - what
- id: deposit-log
  logs: '0xd91e504407a41f30109b6526d528fe79f6f2a7c0'
  topic: '0xe527ed367997b997a2aef60dde85143cea6451192987fedae7dd83080b2ec28c'
  from: 26284989
  to: 26284989
  count: 1
  says: this contract emitted its deposit event in that block
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d91e5044, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified deposit contract whose signed deposits check one stored intent signer, which the
    owner (a live key) replaces with setIntentSigner: INFORMATIONAL under PQ-17 (was LOW). Bytecode, so a candidate.
    Refuter agreed; it noted ETH deposits are signed too, which the card does not deny.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares ecrecover result with slot-5 intentSigner and reverts InvalidSignature; owner-only setIntentSigner writes slot 5; owner EOA nonce 455; deposit tx calls 0x072d320f"
  claims: "cf1550dfd6747cc0da0be523b3686b2959a1ae38670777191356b44346f5ff23"
related: []
---

## What happens

This contract takes token deposits that carry a signature, and accepts one only if it recovers to the stored intent signer. If that signer's account takes real code, signed deposits fail; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- The [contract code](https://etherscan.io/address/0xd91e504407a41f30109b6526d528fe79f6f2a7c0#code) compares the recovered address with the stored intent signer and reverts with InvalidSignature otherwise.
- A [deposit](https://etherscan.io/tx/0xc8d94156ee2a9216e6c6203faa0dc74796e2f7eab4ab53f6d33e97382703f59a) of USDT through this signed path succeeded.

## Reviewer notes

### Mechanism

Unverified code. Selector 0x072d320f (uint256,address,uint256,uint256,bytes) jumps to 0x088d, which calls the verifier at 0x1c24 (also called from 0x158e, a second deposit body). The verifier builds an EIP-712 digest (domain FiatCryptoBridge, version 1), recovers it with ECDSA (staticcall to precompile 0x01 with all gas, at 0x2825-0x285a), loads slot 5 (intentSigner(), 0x29f1faf2f21627d9ccb76e80db74b17ef854fa98 at the block) and reverts with InvalidSignature (0x8baa579f) when they differ (0x1db5-0x1e2e). setIntentSigner (0x0f1ebfdb, body 0x0a91) first runs the onlyOwner check at 0x1f8c, which reverts with OwnableUnauthorizedAccount (0x118cdaa7), rejects the zero address and writes slot 5. The owner at the block is 0x03f63470d15403a02f9a410986ed3578d17d5ab9, an EOA with an EIP-7702 delegation and nonce 455, so it can act. In tx 0xc8d941... a user's delegation, redeemed through the delegation manager 0xdb9b1e94..., called 0x072d320f; USDT moved to this contract and it emitted its deposit event.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the verifier compares the ecrecover result with slot 5 and reverts otherwise; no call to isValidSignature (0x1626ba7e) was found in the verifier.
- Ruled out: a fixed gas amount: the recovery staticcall passes GAS (all remaining gas), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: an unset or code-holding key: intentSigner() is 0x29f1faf2f21627d9ccb76e80db74b17ef854fa98, with no code and nonce 0 at the block; the latest traced deposit recovered this address.
- Ruled out: a paused contract: paused() is false at the block, and 39 transactions called it in the 90 days to the block.
- Ruled out: whose money the contract holds (0.109 ETH and about 119.6 USDT): not established from unverified code, so left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

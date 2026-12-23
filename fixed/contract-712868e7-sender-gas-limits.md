---
id: contract-712868e7-sender-gas-limits
format: 2
title: Signed token claims sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Real claims had limits 928 and 1,183 above the least that passes, below the 3,100 EIP-8151 adds;
  senders can raise them.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  code: decompiled
  code_url: code/0x17f0df9d1a1930d263df1bae9c0b8549ae273ec9c8a813cf54d92c95dcb6e91f.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xce1bafe8ae5db122ce4078284258fbb4e42ccc36'
value:
  usd: 2085
  basis: held
activity:
  txs_90d: 46
impact: liveness
action: Re-estimate claim gas limits under EIP-8151 in the claimants' wallets and wherever claim transactions are
  built, before it activates.
evidence_level: bytecode
checks:
- id: tx1
  tx: '0x5a5b1cc4c05dd1f1a6dd971a3ebc9203947441d0b9cbdf8bf85077f798b1d851'
  to: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  ok: true
  says: a direct claim with gas limit 149,882 on 2026-11-08; it succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx2
  tx: '0x29e3728a7ec87fe7a07c92fc0862b98532e536fa3e28109fe9879591909469e6'
  to: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  ok: true
  says: a direct claim with gas limit 167,237 on 2026-11-15; it succeeded
  for:
  - evidence-2
  - justification
  - what
- id: rp-today
  replay: '0x5a5b1cc4c05dd1f1a6dd971a3ebc9203947441d0b9cbdf8bf85077f798b1d851'
  run: today
  ok: true
  says: the claim passes as sent on the fork engine
  for:
  - evidence-1
  - justification
  - what
- id: rp-8151
  replay: '0x5a5b1cc4c05dd1f1a6dd971a3ebc9203947441d0b9cbdf8bf85077f798b1d851'
  run: eip8151
  ok: false
  says: under EIP-8151 alone it runs out of gas at its sender's limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: send1-code
  code: '0xc8a66aee8fdb16cff9a68766e79bdd4de354bb70'
  is: empty
  says: the first sender is a plain account that sets its own gas limit
  for:
  - action
- id: send2-code
  code: '0x8dd300bbfdcf1564dad3f8cd06892d982dff5b13'
  is: empty
  says: the second sender is a plain account that sets its own gas limit
  for:
  - action
  - evidence-2
- id: signer
  call: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  fn: authorizedSigner()(address)
  is: '0x11597d82521d904dce549dc9c52fc14d5b806784'
  says: the stored signer key at the block
  for:
  - what
- id: signer-code
  code: '0x11597d82521d904dce549dc9c52fc14d5b806784'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x11597d82521d904dce549dc9c52fc14d5b806784'
  is: 0
  says: the signer key has sent no transaction, so nothing else in a claim touches it
  for:
  - what
- id: forged
  call: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  data: '0x5703250b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c8a66aee8fdb16cff9a68766e79bdd4de354bb7000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000c26fbd00000000000000000000000000000000000000000000000000139a8dbf2c8a75000000000000000000000000000000000000000000000000000000000000004142d2807d1a36cca781cf4984bf66d9c9c362363af0b33dfef6a5263750a89bc511027bea030daff97bf5a9aa957e9adf01731b22f1dbd08ee7ccd7e00e29046a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc8a66aee8fdb16cff9a68766e79bdd4de354bb70'
  reverts_with: INVALID_SIGNATURE
  says: a claim with a fresh id and a far deadline, signed for other terms, is refused as not signed by the stored
    signer
  for:
  - what
- id: allgas
  bytecode: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  has: 805260015afa
  says: the recovery is a STATICCALL to address 1 with GAS, no fixed gas amount
  for:
  - action
  - evidence-3
  - justification
  - what
- id: paused
  call: '0x712868e72caa0c37596113c999fb4d83bcb6fec2'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-712868e7, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified claim contract: claims (beneficiary only) recover the stored authorizedSigner (cold, +3,100)
    with no fixed gas; claims 0x5a5b1cc4 and 0x29e3728a from plain senders had limits 928 and 1,183 above the least
    that passes (author''s and refuter''s bisects); the replay runs out of gas under EIP-8151; still in use. LOW
    PQ-18, liveness, candidate (no more-gas run). Refuter agreed with no objection.'
related: []
---

## What happens

This contract pays token claims to the caller on its stored signer's signature, recovered with ecrecover at no fixed gas amount. Real claims set limits 928 and 1,183 above the least that passes; under EIP-8151 recovering the untouched signer costs up to 3,100 more, and a replay of one fails.

## Evidence

- [A real claim on 2026-11-08](https://etherscan.io/tx/0x5a5b1cc4c05dd1f1a6dd971a3ebc9203947441d0b9cbdf8bf85077f798b1d851) passes as sent and runs out of gas when replayed under EIP-8151.
- [Another claim on 2026-11-15](https://etherscan.io/tx/0x29e3728a7ec87fe7a07c92fc0862b98532e536fa3e28109fe9879591909469e6), from another sender, was sent with a limit 1,183 above the least that passes.
- [Runtime code](https://etherscan.io/address/0x712868e72caa0c37596113c999fb4d83bcb6fec2#code) recovers the signer with a STATICCALL to address 1 that fixes no gas amount.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompilation. The claim function (selector 0x5703250b) requires that the caller is the beneficiary, the deadline has not passed, the claim id is unused and the contract is not paused; it recovers the signature with a STATICCALL to address 1 that passes GAS, requires the stored authorizedSigner (reverting INVALID_SIGNATURE otherwise), marks the claim used and transfers the listed tokens to the caller. Claim 0x5a5b1cc4c05dd1f1a6dd971a3ebc9203947441d0b9cbdf8bf85077f798b1d851 (block 26,368,589) from 0xc8a66aee8fdb16cff9a68766e79bdd4de354bb70 (no code, nonce 25 at the block) had limit 149,882; claim 0x29e3728a7ec87fe7a07c92fc0862b98532e536fa3e28109fe9879591909469e6 (block 26,418,657) from 0x8dd300bbfdcf1564dad3f8cd06892d982dff5b13 (no code, nonce 12) had limit 167,237. Least passing limits, by bisecting eth_call at the block before each, from the same sender with the same calldata and value 0: 148,954 and 166,054, so the limits were 928 and 1,183 above them. The signer is touched nowhere else in the transaction, so its recovery is cold: up to 3,100 more under EIP-8151, above both margins. The replay of the first runs out of gas under EIP-8151 at its own limit. All 46 claims in the 90 days to the block were found from the contract's Claim event logs (topic 0x4e15bcc2…, 2,000-block ranges); 18 of them, from five senders, fail at 3,100 below their own limit by eth_call at the block before.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the recovery's STATICCALL passes GAS, all but 1/64 of what remains, so this is not a fixed-gas card.
- Ruled out: other signed steps in the tight transactions: each is sent to this contract itself; its only other calls are the token transfers (USDT, WETH), which check no signature.
- Ruled out: a relayer between sender and claim: the code requires the caller to be the beneficiary, and both tight claims were sent straight to this address by plain accounts.
- Ruled out: the stored signer key notice is the separate card 712868e7-rotate-signer-before-migrating on this address (the admin can replace authorizedSigner); this card is about the gas price with nobody migrating.
- Ruled out: other claims are not all tight: 0x8424d7282b2606da53702b248a90d7a4caabcce8ff3e461d88952a52b73962ab and 0x59bdc665e142057d47a50faa2dafd2f723532e6fb88cc3143baa35f10a795c18 pass with 3,100 less than their limits.

### Questions

- No eip8151_more_gas run of 0x5a5b1cc4c05dd1f1a6dd971a3ebc9203947441d0b9cbdf8bf85077f798b1d851 is in the dossier; if the study has one, please add it so that more gas fixing it rests on a run, not on the code fixing no gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.

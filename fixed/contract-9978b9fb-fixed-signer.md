---
id: contract-9978b9fb-fixed-signer
format: 2
title: CoW orders of this contract stop if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed key's account takes real code; its tokens stay withdrawable by a direct
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9978b9fb078cba8727a3a7d832114839a3ee9f54'
  code: bytecode
  code_url: https://etherscan.io/address/0x9978b9fb078cba8727a3a7d832114839a3ee9f54#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Before the signer's account takes real code, withdraw the tokens with withdrawToken and move trading to
  a contract with a new key.
evidence_level: executed
checks:
- id: disp
  bytecode: '0x9978b9fb078cba8727a3a7d832114839a3ee9f54'
  has: 5f3560e01c806301e33667146100645780631626ba7e14610079578063238ac933146100aa57806373b207d9146100e9578063bf7e214f14610110578063da3e339714610137575b5f5ffd
  says: the dispatcher knows six functions (withdrawToken, isValidSignature, signer, settlement, authority, approveToken)
    and reverts otherwise
  for:
  - action
  - evidence-1
  - what
- id: cmp
  bytecode: '0x9978b9fb078cba8727a3a7d832114839a3ee9f54'
  has: 5b7f000000000000000000000000e316e0af91aaacacd178aea53ab05bc725c2ac606001600160a01b03166102ce8585856104b4565b6001600160a01b0316146102ea576001600160e01b03196102f3565b630b135d3f60e11b
  says: isValidSignature returns 0x1626ba7e only when the recovered address equals the immutable 0xe316...ac60,
    else 0xffffffff
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0x9978b9fb078cba8727a3a7d832114839a3ee9f54'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: signer
  call: '0x9978b9fb078cba8727a3a7d832114839a3ee9f54'
  fn: signer()(address)
  is: '0xe316e0af91aaacacd178aea53ab05bc725c2ac60'
  says: signer() is 0xe316...ac60
  for:
  - evidence-1
  - what
- id: settle
  call: '0x9978b9fb078cba8727a3a7d832114839a3ee9f54'
  data: '0x73b207d9'
  is: '0x0000000000000000000000009008d19f58aabd9ed0d60971565aa8510560ab41'
  says: the contract names the CoW Protocol settlement 0x9008...ab41 as a constant
  for:
  - what
- id: tx
  tx: '0x7062d25372eb030c0b3b0319a1803c45ec1579d0b1f725c2f1d57e10239f7a6a'
  to: '0xb222da0f9c22ad2addcb0b0d6b150f398e44157a'
  ok: true
  says: a solver's settlement that fills an order owned by this contract succeeded
  for:
  - evidence-2
  - what
- id: replay-code
  replay: '0x7062d25372eb030c0b3b0319a1803c45ec1579d0b1f725c2f1d57e10239f7a6a'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the signer, the settlement reverts
  for:
  - evidence-2
  - what
- id: replay-del
  replay: '0x7062d25372eb030c0b3b0319a1803c45ec1579d0b1f725c2f1d57e10239f7a6a'
  run: eip8151_signer_delegated
  ok: true
  says: under EIP-8151 with an EIP-7702 delegation at the signer, the settlement succeeds
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0x7062d25372eb030c0b3b0319a1803c45ec1579d0b1f725c2f1d57e10239f7a6a'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the settlement succeeds
  for:
  - notes
- id: wd
  bytecode: '0x9978b9fb078cba8727a3a7d832114839a3ee9f54'
  has: 5b336001600160a01b037f000000000000000000000000e316e0af91aaacacd178aea53ab05bc725c2ac60161461019357
  says: withdrawToken requires the caller to be the immutable signer
  for:
  - action
  - evidence-3
  - justification
  - whose
- id: wd-ok
  call: '0x9978b9fb078cba8727a3a7d832114839a3ee9f54'
  data: '0x01e33667000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000e316e0af91aaacacd178aea53ab05bc725c2ac600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe316e0af91aaacacd178aea53ab05bc725c2ac60'
  is: 0x
  says: withdrawToken runs for the signer (a zero USDC transfer to itself)
  for:
  - action
  - evidence-3
  - justification
  - whose
- id: wd-no
  call: '0x9978b9fb078cba8727a3a7d832114839a3ee9f54'
  data: '0x01e33667000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000e316e0af91aaacacd178aea53ab05bc725c2ac600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x813daa50'
  says: withdrawToken reverts for any other caller
  for:
  - evidence-3
  - whose
- id: signer-code
  code: '0xe316e0af91aaacacd178aea53ab05bc725c2ac60'
  is: empty
  says: the signer has no code at the block
  for:
  - evidence-3
- id: signer-nonce
  nonce: '0xe316e0af91aaacacd178aea53ab05bc725c2ac60'
  is: 99
  says: the signer has sent 99 transactions
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9978b9fb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified CoW order contract: its orders validate only for the ECDSA key 0xe316...ac60 fixed
    in the code, with nothing that replaces it and no pre-sign path, so if that key''s account takes real code the
    contract can no longer trade; the signer can still move tokens out with a direct withdrawToken call, so impact
    is liveness. INFORMATIONAL PQ-17 (fixed-signer migration notice), evidence from a settlement replay. Refuter
    agreed with no objections; it noted that isValidSignature also checks tx.origin (a CoW solver, the signer or
    the settlement), which leaves the card true. No corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts hold: the code compares ecrecover with a signer fixed in the code, no setter, the settlement replay ties the trade to this contract, withdrawToken is the signer-only exit. INFORMATIONAL PQ-17 fixed-signer fits."
  claims: "b0b69e80cbdef0e8a3cadddd50e0062247a1b9af4716e1a3d23a1a5aecc41a52"
related: []
---

## What happens

This contract trades tokens through CoW Protocol orders and answers their signature checks for one ECDSA key fixed in its code. If that key's account takes real code, its orders stop validating and no direct call can approve one; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x9978b9fb078cba8727a3a7d832114839a3ee9f54#code) accepts a signature only if it recovers to the fixed key 0xe316...ac60; no function replaces that key.
- A [real CoW settlement](https://etherscan.io/tx/0x7062d25372eb030c0b3b0319a1803c45ec1579d0b1f725c2f1d57e10239f7a6a) of this contract's order fails when replayed under EIP-8151 with real code at that key, and passes with a delegation.
- The [key](https://etherscan.io/address/0xe316e0af91aaacacd178aea53ab05bc725c2ac60) has sent 99 transactions and has no code; it moves the contract's tokens out by a direct withdrawToken call.

## Reviewer notes

### Mechanism

Unverified 1,789-byte contract with six functions (dispatcher): withdrawToken (0x01e33667), isValidSignature (0x1626ba7e), signer() (0x238ac933), 0x73b207d9 (returns the CoW settlement 0x9008...ab41), authority() (0xbf7e214f, 0x247c...178f) and approveToken (0xda3e3397). isValidSignature first runs a gate on tx.origin: it passes when the gas price is zero, tx.origin has no ETH, is zero, is the signer or the settlement, or when authority.auth(tx.origin) (0xcd5d2118) returns true; otherwise it returns 0xffffffff. Then it requires a 65-byte signature with v 27 or 28 and low s, calls the ecrecover precompile with all remaining gas, and returns 0x1626ba7e only when the recovered address equals the PUSH32 immutable signer 0xe316...ac60. withdrawToken and approveToken require CALLER to be the same immutable and make an ERC-20 transfer or approve; they revert 0x813daa50 for anyone else. The code has no SSTORE, DELEGATECALL or SELFDESTRUCT, so the signer can change only by a new deployment. The contract cannot pre-sign a CoW order (no setPreSignature or generic call), so the signed order is its only way to trade. In tx 0x7062...7a6a the settlement has one trade, owned by this contract with an ERC-1271 signature and paying the signer; the signer appears nowhere else in the call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the code has no EXTCODESIZE and compares the recovered address directly (cmp).
- Ruled out: a fixed gas amount: the precompile is called with GAS (ecr); the replay under EIP-8151 alone succeeds (replay-8151), so nothing breaks with nobody migrating.
- Ruled out: a direct twin of the signed order: the six functions include no pre-sign or generic call (disp); withdrawToken and approveToken are a separate act.
- Ruled out: a signature another party holds and relies on later: the order signature is checked in the same settlement call that uses it.
- Ruled out: holdings: USDC and JCT, the tokens of its last settlement, are at 0 at the block and ETH is 0 (the contract rejects ETH); other tokens it may have received were not listed, so the card does not say it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

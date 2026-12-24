---
id: contract-b7c7b57e-7702-own-key-only
format: 2
title: This account's signed calls stop if it takes this logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7c7b57ef042fe6dc59437915bdf4e8e4e6d0c81'
  code: bytecode
  code_url: https://etherscan.io/address/0xb7c7b57ef042fe6dc59437915bdf4e8e4e6d0c81#code
  copies: 200
  family: '0xb85c9f14978fd950458a0a2eaf9d7eec582a317bf6e766e9868a25689fe3ea1a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xb7c7b57ef042fe6dc59437915bdf4e8e4e6d0c81'
  is: delegation
  bytes: 23
  target: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - action
  - evidence-3
  - justification
  - what
- id: logic-code
  code: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  is: contract
  bytes: 4485
  says: the delegate has 4,485 bytes of contract code at the block
  for:
  - what
- id: nonce
  nonce: '0xb7c7b57ef042fe6dc59437915bdf4e8e4e6d0c81'
  is: 1
  says: the account's transaction nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb7c7b57ef042fe6dc59437915bdf4e8e4e6d0c81'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: sel-a
  bytecode: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  has: 630e72e0f7
  says: the code pushes selector 0x0e72e0f7, a signed entry
  for:
  - evidence-1
  - what
- id: sel-b
  bytecode: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  has: 63407a6153
  says: the code pushes selector 0x407a6153, a signed batch entry
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461025257
  says: ADDRESS is compared for equality with the recovered signer; only equality goes on
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-b
  bytecode: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461051457
  says: ADDRESS is compared for equality with the recovered signer on the second entry
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-1271
  selector: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  fn: isValidSignature(bytes32,bytes)
  says: the ERC-1271 function is in the code
  for:
  - evidence-2
  - what
- id: own-1271
  bytecode: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146103df57
  says: ADDRESS is compared for equality with the recovered signer in the ERC-1271 path
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gas-fwd
  bytecode: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  has: 5afa
  says: the recovery calls forward all remaining gas (GAS then STATICCALL)
  for:
  - evidence-1
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-b7c7b57e, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-166, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW->INFORMATIONAL: EIP-7702 account in use delegating to unverified own-key-only logic; breaks
    only if it takes the logic as real code (PQ-20 migration notice). Refuter agrees; card contract-b7c7b57e-7702-own-key-only.'
- who: "reader-166"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 23-byte delegation, the unverified logic's ecrecover-to-ADDRESS compares and ERC-1271 own-key check, and the account's nonce 1 and zero ETH all hold on the re-run checks."
  claims: "c7130521752f0902672be826cd1f460262d5b3f6936bc441e7a399a0318a0325"
- who: "reader-166, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's facts, bytecode and node calls hold on the re-run checks after the unbacked header clauses were dropped."
  claims: "f9d56a68a6920c69ff09abb9b9129e15405312fd544effc7ec6d0836e9cdfc64"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 200, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "8e435985381828e05bafd109a2d20cd853cf5b9dd4bafca5af393683eef6e6b8"
related: []
---

## What happens

This account runs signed-call logic through an EIP-7702 delegation, which keeps working. Its call entries and ERC-1271 answers need a signature recovering the account itself. If it took this logic as real code, ecrecover would return nothing for its key and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0x0518f137d60dd867e57cab0b5e6fab424e800ed5#code) runs signed calls only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0x0518f137d60dd867e57cab0b5e6fab424e800ed5#code) answers ERC-1271 with the magic value only when the recovered signer equals the address it runs at.
- The [account](https://etherscan.io/address/0xb7c7b57ef042fe6dc59437915bdf4e8e4e6d0c81#code) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address 0xb7c7b57ef042fe6dc59437915bdf4e8e4e6d0c81 is an EOA whose 23-byte code is the EIP-7702 delegation indicator to 0x0518f137d60dd867e57cab0b5e6fab424e800ed5 (4,485 bytes, no verified source; read at block 26,438,999). Both signed entries (0x0e72e0f7 at 0x134, 0x407a6153 at 0x3f6) require TIMESTAMP below a deadline, hash an EIP-191 message covering chain id, CALLER and the deadline (0x176-0x1d4, 0x438-0x497) but not the call arguments, recover the signer with a STATICCALL to precompile 1 forwarding all gas (helper 0x789, STATICCALL at 0x818), and continue only when the recovered address equals ADDRESS (0x1e5, 0x4a7); they then CALL (0x288, 0x5bd). isValidSignature (0x1626ba7e, body 0x2f2) splits a 65-byte signature, calls ecrecover forwarding all gas (STATICCALL at 0x388), and returns the magic value only when the recovered address equals ADDRESS (0x3a4). onERC721Received (0x150b7a02) returns its selector with no signature and moves nothing; the fallback reverts with 'method invalid'. No SLOAD, SSTORE or DELEGATECALL appears. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover returns nothing for it and EIP-3607 stops it sending.

### Checks

- Header facts: this address alone, at block 26,438,999; 200 accounts delegate to this code.
- Ruled out: ERC-1271: isValidSignature also requires the recovered signer to equal ADDRESS (0x3a4) before returning its magic value; it accepts no other key.
- Ruled out: A stored key, owner or setter: the code has no SLOAD, SSTORE or DELEGATECALL and no owner or admin function.
- Ruled out: A fixed gas amount: both ecrecover calls use GAS then STATICCALL (0x387-0x388, 0x817-0x818), forwarding all remaining gas, so the higher EIP-8151 recovery cost does not break them.
- Ruled out: An unused implementation: the address itself holds the delegation at the block (code 0xef0100 + delegate, nonce 1); this card covers this account alone.
- Ruled out: onERC721Received (0x150b7a02) returns the receiver magic value without a signature and moves nothing; the fallback reverts with 'method invalid'.
- Ruled out: Nothing fails with nobody migrating: the account is a delegation at the block and still recovers under EIP-8151, and the precompile call forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 201 -> 200, every account on the delegate at block 26,438,999 (#3670).

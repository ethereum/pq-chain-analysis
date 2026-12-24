---
id: contract-65c34c99-7702-own-key-only
format: 2
title: Account's signed batches stop if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x65c34c99ae2e2ca0050c95617c4b691d8c0f15d8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x65c34c99ae2e2ca0050c95617c4b691d8c0f15d8#code
  proxy_of:
  copies: 15
  family: '0x1e05c97df7bd1863e6a031f111a4136304940994102626b8c000ab2e402dfdfc'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x65c34c99ae2e2ca0050c95617c4b691d8c0f15d8'
  is: delegation
  target: '0x8782000f804078bc49211ad893cfd3b124011493'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x65c34c99ae2e2ca0050c95617c4b691d8c0f15d8'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x65c34c99ae2e2ca0050c95617c4b691d8c0f15d8'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: sel
  selector: '0x8782000f804078bc49211ad893cfd3b124011493'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the signed batch function is in the code
  for:
  - what
- id: sel-1271
  selector: '0x8782000f804078bc49211ad893cfd3b124011493'
  fn: isValidSignature(bytes32,bytes)
  says: the ERC-1271 function is in the code
  for:
  - evidence-1
- id: own
  bytecode: '0x8782000f804078bc49211ad893cfd3b124011493'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146103d257
  says: ADDRESS is compared for equality with the recovered signer; only equality goes on
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-1271
  bytecode: '0x8782000f804078bc49211ad893cfd3b124011493'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff160361016957
  says: ADDRESS is subtracted from the recovered signer; a non-zero result jumps away
  for:
  - evidence-1
- id: self
  bytecode: '0x8782000f804078bc49211ad893cfd3b124011493'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146101e957
  says: ADDRESS is compared for equality with CALLER; only equality goes on
  for:
  - evidence-2
  - what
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
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks own, own-1271 and self decode to ADDRESS compared with the signer (EQ/SUB, JUMPI) and with CALLER; selectors 0x6171d1c9, 0x1626ba7e present; no ETH"
  claims: "ce78808fd10e63194e6a33f046695a5e4867c003db6d75bbdf9fb6a1db8f8b3b"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. Its batches and ERC-1271 answers need a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0x8782000f804078bc49211ad893cfd3b124011493#code) runs a signed batch, and answers ERC-1271, only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0x8782000f804078bc49211ad893cfd3b124011493#code) runs an unsigned batch only when the account calls itself.
- The [account](https://etherscan.io/address/0x65c34c99ae2e2ca0050c95617c4b691d8c0f15d8) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x8782000f804078bc49211ad893cfd3b124011493 (no verified source). execute(calls, signature) (0x6171d1c9) recovers the signer with the ecrecover precompile (STATICCALL at 0x873) and goes on only when it equals ADDRESS (0x365-0x397), before its batch CALL (0x6fc). isValidSignature (0x1626ba7e) recovers and compares with ADDRESS (0x127-0x159). execute(calls) (0x3f707e6b) requires CALLER to equal ADDRESS (0x17c-0x1ae). The only storage is the nonce in slot 0, read by nonce() (0xaffed0e0), put in the digest at 0x2db and incremented at 0x42f; 0x51e80a4c returns the constant 0x1626ba7e; unknown selectors and empty calldata STOP (0x4e). It is a BatchCallAndSponsor clone; no stored key, owner or other ERC-1271 signer was found. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 15 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x8782000f804078bc49211ad893cfd3b124011493)
- the delegate 0x8782000f804078bc49211ad893cfd3b124011493 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x65c34c99ae2e2ca0050c95617c4b691d8c0f15d8: not verified
- Sourcify/Blockscout/Routescan for 0x8782000f804078bc49211ad893cfd3b124011493: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: the batch comparison (0x365), the ERC-1271 comparison (0x127) and the self-call gate (0x17c).
- Copies: 15 accounts delegate to 0x8782000f804078bc49211ad893cfd3b124011493 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: the Mechanism now names the slot-0 nonce, the constant 0x51e80a4c and the STOP fallback; `copies` (15) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 15, every account on the delegate at block 26,650,000 (#3670).

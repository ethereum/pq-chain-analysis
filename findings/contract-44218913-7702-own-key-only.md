---
id: contract-44218913-7702-own-key-only
format: 2
title: Account's funds lock if it takes its batch logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x4421891383bb6c37f035acd5c077cb0718b61365"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4421891383bb6c37f035acd5c077cb0718b61365#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 16
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x4421891383bb6c37f035acd5c077cb0718b61365'
  is: delegation
  target: '0x0eb64e1f971680573ae325c6fc5a50a6f01a2d0a'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x4421891383bb6c37f035acd5c077cb0718b61365'
  is: 262
  says: 'the account''s transaction nonce is 262: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4421891383bb6c37f035acd5c077cb0718b61365'
  is: '6341085910284887'
  says: the account holds 0.00634 ETH
  for:
  - evidence-3
- id: sel-batch
  bytecode: '0x0eb64e1f971680573ae325c6fc5a50a6f01a2d0a'
  has: 63d570ea2f
  says: the code pushes selector 0xd570ea2f, the signed batch entry
  for:
  - what
- id: sel-one
  bytecode: '0x0eb64e1f971680573ae325c6fc5a50a6f01a2d0a'
  has: 63203c1338
  says: the code pushes selector 0x203c1338, the signed single-call entry
  for:
  - what
- id: own
  bytecode: '0x0eb64e1f971680573ae325c6fc5a50a6f01a2d0a'
  has: 306001600160a01b039091160361073d57
  says: ADDRESS is subtracted from the masked recovered signer; a non-zero result jumps to the revert 0x8baa579f
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x0eb64e1f971680573ae325c6fc5a50a6f01a2d0a'
  has: 82805260015afa15610b2357
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: sel-exec
  selector: '0x0eb64e1f971680573ae325c6fc5a50a6f01a2d0a'
  fn: executeBatch((address,uint256,bytes)[])
  says: the unsigned batch function is in the code
  for:
  - evidence-2
- id: self
  bytecode: '0x0eb64e1f971680573ae325c6fc5a50a6f01a2d0a'
  has: '3033036108055756'
  says: ADDRESS is subtracted from CALLER; a non-zero result jumps to a revert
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
  note: "tools/verify_card.py, another model, from --prepare: signed call/batch needs a recovery equal to ADDRESS (own, rec, sel-batch, sel-one) and unsigned execute needs CALLER == ADDRESS (self, sel-exec); deleg, nonce 262, 0.00634 ETH ok"
  claims: "77b508e1fe884b8b130a627dd3b451841d430ad613eed9fb9c5c935822f863fb"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A relayer's call or batch needs a signature recovering the account itself; otherwise the account calls itself. As real code its key would recover nothing and it could not send transactions: its funds lock.

## Evidence

- The [logic's code](https://etherscan.io/address/0x0eb64e1f971680573ae325c6fc5a50a6f01a2d0a#code) runs a signed call or batch only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0x0eb64e1f971680573ae325c6fc5a50a6f01a2d0a#code) runs an unsigned call or batch only when the account calls itself.
- The [account](https://etherscan.io/address/0x4421891383bb6c37f035acd5c077cb0718b61365) delegates to this logic, has nonce 262 and holds 0.00634 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x0eb64e1f971680573ae325c6fc5a50a6f01a2d0a (no verified source). The signed entries 0xd570ea2f (batch) and 0x203c1338 (single call) build an EIP-712 digest that binds ADDRESS (0x6ac) and the slot-0 nonce, check a deadline (TIMESTAMP at 0x641, revert 0x0819bdcd), recover the signer with the ecrecover precompile, passing all remaining gas (0xb00), and revert 0x8baa579f (InvalidSignature) unless it equals ADDRESS (0x708-0x718); then they bump the nonce in slot 0. execute (0x5c1c6dcd) and executeBatch (0x34fcd5be) require CALLER to equal ADDRESS (0x7fc-0x803). The only storage is the nonce in slot 0; no stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x0eb64e1f971680573ae325c6fc5a50a6f01a2d0a)
- the delegate 0x0eb64e1f971680573ae325c6fc5a50a6f01a2d0a is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x4421891383bb6c37f035acd5c077cb0718b61365: not verified
- Sourcify/Blockscout/Routescan for 0x0eb64e1f971680573ae325c6fc5a50a6f01a2d0a: not verified
- value at block 26,650,000: 0.01 ETH + 1 priced token = $16
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: the recovery (0xb00), the comparison with ADDRESS (0x708-0x718) and the self-call gate (0x7fc).

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: the `self` check's subtraction order; comparison offset and deadline.

---
id: contract-704a5c7e-signer-upgrade-only
format: 2
title: Wallet locks if its owner's account takes real code before an upgrade
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner can upgrade the wallet or move assets
  out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x704a5c7e0a379faf4a062ca223eeeac075fe9eed'
  code: bytecode
  code_url: https://etherscan.io/address/0x704a5c7e0a379faf4a062ca223eeeac075fe9eed#code
  proxy_of: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3e42a4a6c23cba58978e011f80b0dce187d936be'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Sign, as the owner, an upgrade that accepts the owner's new account, or move the wallet's assets out, before
  that account takes real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  has: 8063ad3cb1cc1161004c578063ad3cb1cc146100ee578063affed0e01461012b578063c4d66de814610140578063da83d8171461015f575f5ffd5b80634f1ef2861461007c57806352d1902d146100915780638da5cb5b146100b8575f5ffd
  says: the dispatcher lists seven functions and reverts on any other; besides initialize, none is an owner setter
  for:
  - evidence-1
  - what
- id: sigcmp
  bytecode: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  has: 6001600160a01b03161461045f5760405162461bcd60e51b815260206004820152600b60248201526a496e76616c69642073696760a81b
  says: execute compares the recovered address with the stored owner and reverts "Invalid sig" when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: prefix
  bytecode: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum signed-message prefix, an ECDSA signature of an account key
  for:
  - what
- id: precompile
  bytecode: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to the ecrecover precompile with all remaining gas
  for:
  - what
- id: no1271
  selector: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - what
- id: badsig
  call: '0x704a5c7e0a379faf4a062ca223eeeac075fe9eed'
  from: '0x3e42a4a6c23cba58978e011f80b0dce187d936be'
  data: '0xda83d8170000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418511021196a1e42c0c0f9455603bfd798c8ae814b8276c5bb404493ed6b398422e5abb619bf78319a71c3f771c754cf2806a87ba143bf25c0792b158d5ec62221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid sig
  says: execute with the current nonce and a signature by another key reverts "Invalid sig", even when the owner
    itself calls
  for:
  - evidence-1
  - what
- id: ownerset
  bytecode: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  has: 5f80546001600160a01b0319166001600160a01b0388161790
  says: initialize writes its argument into slot 0, the owner; it is the code's one write to that slot
  for:
  - evidence-1
  - what
- id: nosetowner
  selector: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  fn: setOwner(address)
  absent: true
  says: the code has no setOwner
  for:
  - evidence-1
- id: notransfer
  selector: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership
  for:
  - evidence-1
- id: init
  call: '0x704a5c7e0a379faf4a062ca223eeeac075fe9eed'
  fn: initialize(address)
  args:
  - '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf92ee8a9'
  says: initialize cannot run again on this wallet (InvalidInitialization)
  for:
  - what
- id: initslot
  storage: '0x704a5c7e0a379faf4a062ca223eeeac075fe9eed'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the wallet's initializable slot records that it was initialized
  for:
  - what
- id: upguard
  call: '0x704a5c7e0a379faf4a062ca223eeeac075fe9eed'
  from: '0x3e42a4a6c23cba58978e011f80b0dce187d936be'
  fn: upgradeToAndCall(address,bytes)
  args:
  - '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  - 0x
  reverts_with: Only wallet can upgrade itself
  says: the owner cannot upgrade the wallet by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upbytes
  bytecode: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  has: 3330146107835760405162461bcd60e51b815260206004820152601e60248201527f4f6e6c792077616c6c65742063616e207570677261646520697473656c66
  says: an upgrade is allowed only when the caller is the wallet itself, that is through execute
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x704a5c7e0a379faf4a062ca223eeeac075fe9eed'
  fn: owner()(address)
  is: '0x3e42a4a6c23cba58978e011f80b0dce187d936be'
  says: the wallet's owner, whose signature execute requires
  for:
  - action
  - evidence-3
  - whose
- id: ownercode
  code: '0x3e42a4a6c23cba58978e011f80b0dce187d936be'
  is: empty
  says: the owner is an account without code, so its key signs today
  for:
  - evidence-3
  - whose
- id: nonce
  call: '0x704a5c7e0a379faf4a062ca223eeeac075fe9eed'
  fn: nonce()(uint256)
  is: 5
  says: the wallet has run five signed calls
  for:
  - evidence-3
- id: impl
  storage: '0x704a5c7e0a379faf4a062ca223eeeac075fe9eed'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  says: the proxy runs the implementation 0x037635bd
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x704a5c7e0a379faf4a062ca223eeeac075fe9eed'
  is: 0
  says: the wallet holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-704a5c7e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A one-owner wallet proxy on unverified code: execute runs only on the stored owner''s ECDSA signature,
    and the owner is changed only by an upgrade the wallet signs itself. Re-rated from HIGH to INFORMATIONAL PQ-17
    on the same root issue: nothing breaks unless the owner''s account takes real code, in which case the wallet
    locks for good; it holds no ETH. Fix: upgrade to code with a replaceable owner, or move funds, before the owner
    migrates. The refuter agreed; reader note: some of the 5 recorded calls may predate the current implementation.'
- who: "reader-16"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief.md checks settle every claim: execute reverts \"Invalid sig\" unless slot-0 owner signs, no 1271/setter, init done, upgrade only via self-call; owner codeless, nonce 5"
  claims: "42c8d0107fcd86d4947ea632f49456743f951761aabf4694b6583d9515caf08e"
- who: "skylenet:T-01a2a539-a197-7707-a85c-246592eaa32d, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: execute checks no caller (a call from the owner fails only on the signature), so the owner sends execute from its own account, whose code vouches for its signature first; an upgrade to a new owner goes the same way."
related: []
---

## What happens

This wallet runs a call only with its owner's ECDSA signature, and only an upgrade, signed the same way, can replace the owner. If the owner's account takes real code first, the wallet is locked for good; an EIP-7702 delegation keeps working. It holds no ETH today.

## Evidence

- The [wallet code](https://etherscan.io/address/0x037635bd7246947bb27f79c3a3584e27c329aff8#code) reverts "Invalid sig" unless the signature recovers to the stored owner; it has no owner setter.
- Its [upgrade](https://etherscan.io/address/0x037635bd7246947bb27f79c3a3584e27c329aff8#code) reverts "Only wallet can upgrade itself" unless the wallet calls itself through a signed call.
- The [wallet](https://etherscan.io/address/0x704a5c7e0a379faf4a062ca223eeeac075fe9eed) has run five signed calls; its owner is an account without code.

## Reviewer notes

### Mechanism

The address is a 163-byte EIP-1967 proxy whose implementation slot points at 0x037635bd. The implementation dispatches seven functions: execute((address,uint256,bytes,uint256,uint256,bool,bytes)), initialize(address), upgradeToAndCall, proxiableUUID, owner, nonce and UPGRADE_INTERFACE_VERSION; anything else reverts. execute checks the deadline and that the nonce equals the stored nonce, hashes the wallet address, chain id, target, value, data, nonce, deadline and a flag, applies the Ethereum signed-message prefix, recovers with ECDSA (a staticcall to the precompile with all remaining gas) and reverts "Invalid sig" unless the result equals the owner in slot 0. It then increments the nonce and calls the target. No path asks the owner's account through ERC-1271, and execute has no branch for a caller that is the owner. Slot 0 is written only in initialize, which already ran (the initializable slot holds 1, and a second call reverts InvalidInitialization). upgradeToAndCall requires msg.sender to be the wallet itself, so an upgrade needs an execute signed by the owner. If the owner's account takes real code, ecrecover returns nothing for it, no execute passes, and neither the owner nor the assets can ever change; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the implementation holds no isValidSignature selector, and the only signature check compares the recovered address with slot 0.
- Ruled out: a direct call by the owner: execute called from the owner's address with a signature of another key reverts "Invalid sig", and upgradeToAndCall from the owner reverts "Only wallet can upgrade itself".
- Ruled out: an unused address: the proxy is initialized with its own owner and its nonce is 5, so five signed calls have run.
- Ruled out: a fixed gas amount: the recovery's staticcall forwards all remaining gas, so nothing fails under the change with nobody migrating.
- Ruled out: the implementation 0x037635bd on its own: it is code behind this proxy; its upgradeToAndCall refuses calls not made through a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4943: covered by the amended EIP-8151, moved to fixed/.

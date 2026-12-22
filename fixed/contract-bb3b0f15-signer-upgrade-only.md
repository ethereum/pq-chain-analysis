---
id: contract-bb3b0f15-signer-upgrade-only
format: 2
title: Wallet owner must upgrade it before moving the key's account to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can sign an upgrade before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb3b0f15ba498415d8d4daf54f7e5663b77b0ab3'
  code: bytecode
  code_url: https://etherscan.io/address/0xbb3b0f15ba498415d8d4daf54f7e5663b77b0ab3#code
  proxy_of: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  copies: 2
  family: ea80d7e623ec9a88a54702f6df81e50a
  upgradeable: 'yes'
  admin: '0xacbe35c7d62565eb41da35470984a98679ab5b04'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Before the owner account takes real code, sign an upgrade to code that accepts it, or move the wallet's
  assets out.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xbb3b0f15ba498415d8d4daf54f7e5663b77b0ab3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  says: the wallet runs the code at 0x037635bd
  for:
  - notes
- id: execute
  selector: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  fn: execute((address,uint256,bytes,uint256,uint256,bool,bytes))
  says: the code has the signed execute function
  for:
  - action
  - what
- id: ecdsa
  bytecode: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a static call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-cmp
  bytecode: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  has: 5b6001600160a01b03161461045f5760405162461bcd60e51b815260206004820152600b60248201526a496e76616c696420736967
  says: the recovered address is compared with the owner read from slot 0 and the call reverts Invalid sig when
    they differ
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  call: '0xbb3b0f15ba498415d8d4daf54f7e5663b77b0ab3'
  from: '0xacbe35c7d62565eb41da35470984a98679ab5b04'
  data: '0xda83d8170000000000000000000000000000000000000000000000000000000000000020000000000000000000000000bb3b0f15ba498415d8d4daf54f7e5663b77b0ab3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000005ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418511021196a1e42c0c0f9455603bfd798c8ae814b8276c5bb404493ed6b398422e5abb619bf78319a71c3f771c754cf2806a87ba143bf25c0792b158d5ec62221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid sig
  says: execute with the current nonce and a signature by another key reverts Invalid sig, even when the owner itself
    sends it
  for:
  - what
  - whose
- id: upgrade-guard
  bytecode: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  has: 5b3330146107835760405162461bcd60e51b815260206004820152601e60248201527f4f6e6c792077616c6c65742063616e207570677261646520697473656c66
  says: the upgrade check reverts unless the caller is the wallet itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: upgrade-self
  call: '0xbb3b0f15ba498415d8d4daf54f7e5663b77b0ab3'
  from: '0xacbe35c7d62565eb41da35470984a98679ab5b04'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  - 0x
  reverts_with: Only wallet can upgrade itself
  says: even the owner cannot upgrade the wallet by a direct call
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-bytes
  bytecode: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector bytes do not occur in the code
  for:
  - notes
- id: no-transfer
  selector: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership
  for:
  - notes
- id: no-setowner
  selector: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  fn: setOwner(address)
  absent: true
  says: the code has no setOwner
  for:
  - notes
- id: init-done
  call: '0xbb3b0f15ba498415d8d4daf54f7e5663b77b0ab3'
  fn: initialize(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts_with: '0xf92ee8a9'
  says: initialize, which sets the owner, has run and cannot run again
  for:
  - what
- id: owner
  call: '0xbb3b0f15ba498415d8d4daf54f7e5663b77b0ab3'
  fn: owner()(address)
  is: '0xacbe35c7d62565eb41da35470984a98679ab5b04'
  says: the wallet's owner key
  for:
  - evidence-2
  - whose
- id: owner-code
  code: '0xacbe35c7d62565eb41da35470984a98679ab5b04'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xacbe35c7d62565eb41da35470984a98679ab5b04'
  is: 0
  says: the owner has sent no transaction itself
  for:
  - notes
- id: wallet-nonce
  call: '0xbb3b0f15ba498415d8d4daf54f7e5663b77b0ab3'
  fn: nonce()(uint256)
  is: 5
  says: five signed calls have run through execute
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbb3b0f15ba498415d8d4daf54f7e5663b77b0ab3'
  is: 0
  says: the wallet holds no ETH
  for:
  - evidence-2
- id: caller-refund
  bytecode: '0x037635bd7246947bb27f79c3a3584e27c329aff8'
  has: 5b6040515f90339083908381818185875af1
  says: execute refunds gas to whoever calls it, with all remaining gas, so submission is open to any sender
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bb3b0f15, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A one-owner wallet proxy on unverified code: execute runs only on the slot-0 owner''s ECDSA signature,
    and the only upgrade is a signed self-call, with no ERC-1271 or owner setter. Re-rated from LOW to INFORMATIONAL
    PQ-17 on the same root issue: if the owner''s account takes real code before upgrading, the wallet locks; it
    holds no ETH. The refuter agreed; the count of five signed calls covers the current implementation only.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner-only ECDSA execute and self-only upgrade hold: bad-sig and upgrade-self revert on the node, and the dispatcher at 0x0376\u2026aff8 has no other owner or ERC-1271 path"
  claims: "a6820ff57a9c695c12897e4f3ad0d8f93ae06a442831cc4eb182c14fe2c6bc15"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner sends execute itself; anyone may submit it (check bad-sig: sent from the owner it fails only at the signature; caller-refund: the gas refund goes to whoever calls), so the owner's own account, once it has real code, vouches for its signature first in the same transaction (owner-cmp)."
related: []
---

## What happens

This wallet runs a call only when its stored owner key signs it, checked with ECDSA. If that key's account takes real code, its signatures stop counting, and the upgrade that could replace the key needs one of them, so the wallet locks. An EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x037635bd7246947bb27f79c3a3584e27c329aff8#code) recovers the signer with ECDSA, reverts "Invalid sig" unless it is the owner, and lets only the wallet itself upgrade.
- The [wallet](https://etherscan.io/address/0xbb3b0f15ba498415d8d4daf54f7e5663b77b0ab3) has an owner without code, has run five signed calls, and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code. execute((address,uint256,bytes,uint256,uint256,bool,bytes)) checks the deadline and that the nonce equals the stored nonce (slot 1), hashes this address, the chain id, target, value, data, nonce, deadline and a refund flag, adds the Ethereum signed-message prefix, recovers the signer through the precompile with all remaining gas, and reverts "Invalid sig" unless it equals the owner in slot 0. It then increments the nonce, calls the target with the value, and unless the flag is set refunds the caller's gas from the wallet's balance. The owner is written only by initialize, which has run (it reverts InvalidInitialization). upgradeToAndCall reverts "Only wallet can upgrade itself" unless the caller is the wallet, so an upgrade, the only way to change the key, needs an execute signed by the owner. No function moves funds without that signature, and the signer is never asked through ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature is not in the code and its selector bytes do not occur.
- Ruled out: a direct path for the owner: execute sent from the owner's own address with another key's signature reverts "Invalid sig"; no owner-only function exists (no transferOwnership or setOwner).
- Ruled out: a failure with nobody migrating: the recovery gets all remaining gas, not a fixed amount.
- Ruled out: an unused address: the wallet is initialized and its nonce is 5, so five signed calls ran; the owner has no code and has sent no transaction itself (nonce 0), so it is presumed live.
- Ruled out: a later recheck of a signature another party holds: the signature is checked in the same call that uses it.
- Ruled out: other copies: the study counts one more address with this code; the dossier names none, so it is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3673: moved to fixed/: the owner sends execute itself and its own account vouches first.

---
id: contract-64bb3b15-rotate-signer-before-migrating
format: 2
title: Token claims stall if the ticket signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the ticket signer moves to real code; the factory owner can replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64bb3b15f1fb516c6a73f832c2ceea0476efaa88'
  code: bytecode
  code_url: https://etherscan.io/address/0x64bb3b15f1fb516c6a73f832c2ceea0476efaa88#code
  proxy_of: '0x87f675663302b23e52df4a45a4b746449c8c2471'
  copies: 3
  family: ac5ca1e3d463827bdd7cefe4e264751c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the ticket signer with setTicketSigner on the factory before moving that signer's account to real
  code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x87f675663302b23e52df4a45a4b746449c8c2471'
  has: 60015afa
  says: the implementation calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: fac
  bytecode: '0x87f675663302b23e52df4a45a4b746449c8c2471'
  has: 63c45a0155
  says: the implementation asks the launcher for factory()
  for:
  - what
- id: tsig
  bytecode: '0x87f675663302b23e52df4a45a4b746449c8c2471'
  has: 632c6dc273
  says: the implementation asks the factory for ticketSigner() (selector 0xb1b709cc, pushed shifted right by two
    bits)
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x87f675663302b23e52df4a45a4b746449c8c2471'
  has: 6001600160a01b031614159050
  says: the recovered address is compared for equality with the ticket signer before the root is stored
  for:
  - evidence-1
  - justification
  - what
- id: rootgate
  bytecode: '0x87f675663302b23e52df4a45a4b746449c8c2471'
  has: 6006549283156109b857
  says: the claim path loads the root from slot 6 and reverts while it is zero
  for:
  - what
- id: routerroot
  bytecode: '0x87f675663302b23e52df4a45a4b746449c8c2471'
  has: '6006541561065757'
  says: the router path checks slot 6 and, when it is zero, first runs the signed root setter
  for:
  - what
- id: no1271
  selector: '0x87f675663302b23e52df4a45a4b746449c8c2471'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature call
  for:
  - evidence-1
  - what
- id: launcher
  call: '0x64bb3b15f1fb516c6a73f832c2ceea0476efaa88'
  fn: launcher()(address)
  is: '0xa2c7E80e64fee20041d2F02700c878b21535b716'
  says: the clone's launcher
  for:
  - what
- id: factory
  call: '0xa2c7e80e64fee20041d2f02700c878b21535b716'
  fn: factory()(address)
  is: '0xE00CaA2946FC5919BD8a9ACCdfA5954640D122Aa'
  says: the launcher's factory, which holds the ticket signer
  for:
  - what
- id: signer
  call: '0xe00caa2946fc5919bd8a9accdfa5954640d122aa'
  fn: ticketSigner()(address)
  is: '0xd19756374c280732E24033B57b80bDF5355e4B70'
  says: the factory's ticket signer at the block
  for:
  - evidence-2
- id: signercode
  code: '0xd19756374c280732e24033b57b80bdf5355e4b70'
  is: empty
  says: the ticket signer has no code at the block, so its signature still recovers
  for:
  - what
- id: setsel
  selector: '0xe00caa2946fc5919bd8a9accdfa5954640d122aa'
  fn: setTicketSigner(address)
  says: the factory has setTicketSigner
  for:
  - action
  - evidence-2
- id: setter
  bytecode: '0xe00caa2946fc5919bd8a9accdfa5954640d122aa'
  has: 600c80546001600160a01b031916
  says: setTicketSigner overwrites the address in slot 12, the slot ticketSigner() returns
  for:
  - action
  - evidence-2
  - justification
- id: slot12
  storage: '0xe00caa2946fc5919bd8a9accdfa5954640d122aa'
  slot: '0xc'
  is: '0x000000000000000000000000d19756374c280732e24033b57b80bdf5355e4b70'
  says: slot 12 of the factory holds the ticket signer
  for:
  - evidence-2
- id: onlyowner
  bytecode: '0xe00caa2946fc5919bd8a9accdfa5954640d122aa'
  has: 5f546001600160a01b03163303611ba157
  says: the owner check used by setTicketSigner compares the caller with the owner in slot 0
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe00caa2946fc5919bd8a9accdfa5954640d122aa'
  fn: owner()(address)
  is: '0x7245273488C0Be09755B24ADA3450e79420DdbdB'
  says: the factory's owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x7245273488c0be09755b24ada3450e79420ddbdb'
  min: 119
  says: the owner is a live account that has sent transactions
  for:
  - action
  - justification
- id: settled
  call: '0x05395b68d9550178a9d049cc909312b270ae24c7'
  fn: settled()(bool)
  is: 'false'
  says: the clone's vault has not settled, so the root cannot be set yet
  for:
  - what
- id: bal
  call: '0x42677d7c67ca1b9b5d56df541e141fed537a4cbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x64bb3b15f1fb516c6a73f832c2ceea0476efaa88'
  is: '0'
  says: the clone holds none of its token
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x64bb3b15f1fb516c6a73f832c2ceea0476efaa88'
  is: '0'
  says: the clone holds no ETH
  for:
  - what
- id: slot6
  storage: '0x64bb3b15f1fb516c6a73f832c2ceea0476efaa88'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the root is unset at the block
  for:
  - what
- id: closeat
  call: '0x64bb3b15f1fb516c6a73f832c2ceea0476efaa88'
  fn: closeAt()(uint256)
  is: '1795029300'
  says: the sale closes at 1795029300 (2026-11-18 19:15 UTC), after the block's timestamp
  for:
  - what
- id: opengate
  bytecode: '0x87f675663302b23e52df4a45a4b746449c8c2471'
  has: 60a01c16421080156110eb57
  says: the root setter compares the time with the close time in slot 4 and reverts before it
  for:
  - what
- id: deadline
  bytecode: '0x87f675663302b23e52df4a45a4b746449c8c2471'
  has: 6110f4610c2f565b421015610e1d56
  says: after the close time the setter reverts only once the time reaches the deadline the code computes
  for:
  - what
- id: nosettle
  bytecode: '0x87f675663302b23e52df4a45a4b746449c8c2471'
  has: 505f199056
  says: while the vault reports not settled, that deadline is the largest number, so there is none
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64bb3b15, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the path is not dormant and settlement is not the gate; the root can be set from closeAt
    (1795029300, ~17 h after the block) with no deadline while the vault is unsettled. Say: the sale closes shortly
    after this date, then a root signed by the ticket signer opens claims. (the card was edited after this answer)'
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to rotate-signer-before-migrating (PQ-17): claims open on a root signed by the factory''s
    replaceable ticket signer. The refuter agreed with the move; its objection (path called dormant) is resolved:
    the root setter opens at closeAt, hours after the block.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "30cb0113f6bac1456cf287ebb9a79cdcf1a1f78d39495a12b107bfa9d48194ca"
related: []
---

## What happens

Claims open only once a root is set with an ECDSA signature of the launch factory's ticket key. Its sale closes hours after this block; a signed root can then be set, with no deadline while unsettled. If that key's account takes real code, no root can be set; an EIP-7702 delegation still works.

## Evidence

- [The code](https://etherscan.io/address/0x87f675663302b23e52df4a45a4b746449c8c2471#code) recovers the signer with ecrecover and compares it with the factory's ticket signer; it has no ERC-1271 check.
- [The factory](https://etherscan.io/address/0xe00caa2946fc5919bd8a9accdfa5954640d122aa#code) stores the ticket signer, and its owner can replace it with setTicketSigner.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0x87f6...2471 (unverified, read from bytecode). Function 0xf6218a88(uint256,uint32,bytes) and the router-only 0xac3ce9ec (when slot 6 is zero) set the root: they revert if a root is set, before the close time (closeAt), or once the time reaches a deadline: 30 days past the later of the close time and the vault's sale end, or none while the vault is not settled. Otherwise they build an EIP-712 digest under the clone's own domain, call launcher.factory().ticketSigner(), recover the signature through the ecrecover precompile with all gas (OpenZeppelin tryRecover shape) and revert 0x5cd5d233 unless the recovered address is nonzero and equal to the ticket signer. They then store the root in slot 6. The claim path (account itself or the router) reverts 0x0d3f7776 while slot 6 is zero. The factory's setTicketSigner (selector 0xa35ff3bf) checks caller == slot 0 (owner) and writes slot 12, which ticketSigner() returns. The ticket signer is an EOA with no code and nonce 0; the owner is an EOA with nonce 119. burn() lets anyone burn all held tokens after that deadline while no share is set.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: selector 0x1626ba7e is absent from the implementation, and the recovery result is compared directly.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (PUSH1 0x01 GAS STATICCALL).
- Ruled out: an unused clone: this address was initialized by the launcher on 2026-11-17 (its Initialized event, transaction 0x383c0e68...) and holds its own token, vault and router settings.
- Ruled out: a direct path without the signature: no other function writes slot 6; the router path calls the same signed setter.
- Ruled out: the row's old root issue (signed shortcut lost): the signature is the operator's ticket signer, not the claiming user's; the user claims by direct call or through the router with no signature of its own.

### Questions

- Whose money does this contract release: the tokens it would receive are paid to the accounts listed under the root, but it holds none at this block and no check here shows who funds it.
- Which team runs the launcher and factory: the code is unverified and no check names a project.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

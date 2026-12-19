---
id: contract-4b5a2d1f-rotate-signer-before-migrating
format: 2
title: Multisig wallet owners must replace their keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; the owners can first replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da'
  code: bytecode
  code_url: https://etherscan.io/address/0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da#code
  proxy_of: '0x80cc8eac31105d6765df3566828cfc30a6fcc4b2'
  copies: 6
  family: e14f8f9283e58f3491ac9a93d033e4e2
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new owner key with addOwner and remove the old one through execute before an owner moves its account
  to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000080cc8eac31105d6765df3566828cfc30a6fcc4b2'
  says: the wallet is an EIP-1967 proxy of this implementation
  for:
  - evidence-1
- id: owners
  call: '0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da'
  fn: ownerCount()(uint256)
  is: '3'
  says: the wallet has three owners
  for:
  - what
- id: owner0
  call: '0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da'
  fn: owners(uint256)(address)
  args:
  - 0
  is: '0xDdB9411c851581F0155eE33C0111209a6bF76c18'
  says: first owner
  for:
  - what
- id: owner1
  call: '0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da'
  fn: owners(uint256)(address)
  args:
  - 1
  is: '0x7d81D444413efd3E422fa7f41F4383F0eaFDF049'
  says: second owner
  for:
  - what
- id: owner2
  call: '0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da'
  fn: owners(uint256)(address)
  args:
  - 2
  is: '0x231fb04735A78E596FD89208473694714B8d1Fa0'
  says: third owner
  for:
  - what
- id: owner0-nonce
  nonce: '0xddb9411c851581f0155ee33c0111209a6bf76c18'
  is: 6
  says: the first owner's key has sent transactions and is live
  for:
  - justification
- id: owner0-code
  code: '0xddb9411c851581f0155ee33c0111209a6bf76c18'
  is: empty
  says: the first owner has no code yet
  for:
  - justification
- id: owner1-code
  code: '0x7d81d444413efd3e422fa7f41f4383f0eafdf049'
  is: empty
  says: the second owner has no code
  for:
  - justification
- id: owner2-code
  code: '0x231fb04735a78e596fd89208473694714b8d1fa0'
  is: empty
  says: the third owner has no code
  for:
  - justification
- id: owner1-nonce
  nonce: '0x7d81d444413efd3e422fa7f41f4383f0eafdf049'
  is: 0
  says: the second owner has sent no transaction
  for:
  - justification
- id: owner2-nonce
  nonce: '0x231fb04735a78e596fd89208473694714b8d1fa0'
  is: 0
  says: the third owner has sent no transaction
  for:
  - justification
- id: required
  call: '0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da'
  fn: required()(uint256)
  is: '1'
  says: one owner signature is required
  for:
  - evidence-1
  - what
- id: onlyowner
  call: '0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da'
  fn: execute(address,uint256,bytes,uint256,bytes[])()
  args:
  - '0xDdB9411c851581F0155eE33C0111209a6bF76c18'
  - 0
  - 0x
  - 99999999999
  - []
  reverts_with: only owner
  says: execute refuses a sender that is not an owner
  for:
  - what
- id: ecdsa
  call: '0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da'
  fn: execute(address,uint256,bytes,uint256,bytes[])()
  args:
  - '0xDdB9411c851581F0155eE33C0111209a6bF76c18'
  - 0
  - 0x
  - 99999999999
  - - '0x00'
  from: '0xddb9411c851581f0155ee33c0111209a6bf76c18'
  reverts_with: '0xfce698f70000000000000000000000000000000000000000000000000000000000000001'
  says: execute from an owner passes each signature to OpenZeppelin's ECDSA recovery (ECDSAInvalidSignatureLength
    for a one-byte signature)
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x80cc8eac31105d6765df3566828cfc30a6fcc4b2'
  has: 19457468657265756d205369676e6564204d6573736167653a
  says: the signed hash carries the EIP-191 Ethereum Signed Message prefix
  for:
  - notes
- id: addowner
  call: '0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da'
  data: '0x7065cb48000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da'
  is: 0x
  says: the wallet calling itself can add an owner
  for:
  - action
  - evidence-2
  - justification
- id: removeowner
  call: '0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da'
  data: '0x173825d9000000000000000000000000231fb04735a78e596fd89208473694714b8d1fa0'
  from: '0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da'
  is: 0x
  says: the wallet calling itself can remove an owner
  for:
  - action
  - evidence-2
  - justification
- id: addowner-guard
  call: '0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da'
  data: '0x7065cb48000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: only self
  says: anyone else calling addOwner is refused
  for:
  - action
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4b5a2d1ffc84ab1f516b089436d47ad01fd630da'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4b5a2d1f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: 1-of-3 multisig ''ExternalSigner240621'' (unverified, bytecode): execute recovers owner signatures
    with ECDSA, no ERC-1271; owners can replace keys without an upgrade through execute calling the self-only addOwner/removeOwner:
    moved to rotate-signer-before-migrating. One owner key has sent 6 transactions; no ETH. Candidate. PQ-17, INFORMATIONAL.
    Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 1-of-3 multisig 'ExternalSigner240621' (unverified, bytecode): execute recovers owner signatures with ECDSA, no ERC-1271; owners can replace keys without an upgrade through execute calling the self..."
  claims: "2d6c79b83b849b7348e1d99e0a449c09377f773a05ad45b311a8f5df98b64ece"
related: []
---

## What happens

This multisig wallet of three owners runs a transaction when an owner sends it with one owner signature, which it recovers with ECDSA. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. The wallet holds no ETH.

## Evidence

- The wallet's [code](https://etherscan.io/address/0x80cc8eac31105d6765df3566828cfc30a6fcc4b2#code) recovers each signature to execute with ECDSA; one signature is required.
- The wallet's [code](https://etherscan.io/address/0x80cc8eac31105d6765df3566828cfc30a6fcc4b2#code) lets only the wallet itself call addOwner and removeOwner, so the owners replace keys through execute.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of unverified code whose version() is ExternalSigner240621, initialized with three owners and a requirement of one. execute(address,uint256,bytes,uint256,bytes[]) reverts with 'only owner' unless the sender is an owner, then recovers each signature through OpenZeppelin's ECDSA (an EIP-191 prefixed hash; a one-byte signature reverts with ECDSAInvalidSignatureLength), counts the owners among the signers, requires the count to reach required() (one), marks the hash used and calls the target with the value. addOwner, removeOwner, changeRequirement and upgradeToAndCall revert with 'only self' unless the wallet calls itself, which it does through execute; a self-call of addOwner or of removeOwner succeeds at the block. isValidSignature answers ERC-1271 for the wallet with the same owner recovery. Owner 0xddb9…6c18 has sent 6 transactions; the other two owners have sent none and are presumed live. Every owner has no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: a path that asks an owner with code through ERC-1271: the implementation has two STATICCALLs, one to the recovery and one to proxiableUUID in the upgrade, and one CALL, execute's own; none asks an owner.
- Ruled out: a direct call without a signature: execute from an owner with no signature reverts, so even an owner that sends the transaction needs one owner signature.
- Ruled out: signer-upgrade-only: the stored owner set is replaced by addOwner and removeOwner through execute, signed by one live owner, without a code upgrade.
- Ruled out: a fixed gas amount to the recovery: the recovery's STATICCALL forwards GAS.
- Ruled out: copies: the study counts 7 addresses for this code family with no value among them as of 2026-11-20; the dossier lists none of them, so no other copy could be read or compared here. This address is in use: it is initialized with owners and one owner key has sent transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

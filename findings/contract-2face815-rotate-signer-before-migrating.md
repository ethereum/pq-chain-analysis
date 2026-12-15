---
id: contract-2face815-rotate-signer-before-migrating
format: 2
title: Credential mints stop if the signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2face815247a997eaa29881c16f75fd83f4df65b'
  label: 'RabbitHole Credentials: DeFi: RHC-DEFI Token'
  code: decompiled
  code_url: code/0x6f484d2b2acdb49b2b9eeee5679fcf406518e69fd3ccfc1e1ba7eb86ee239a28.sol
  proxy_of: '0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610'
  copies: 4
  family: bcb56e57a52a892f71e5d8ea538840be
  upgradeable: 'yes'
  admin: '0x221a8da83f675f1fd97105a5b2b3bb65916a5101'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Set a new signer with changeSigner before moving the current signer key's account to real code.
evidence_level: bytecode
checks:
- id: impl-code
  code: '0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610'
  is: contract
  bytes: 11849
  says: the implementation the proxy runs holds 11,849 bytes of code
  for:
  - evidence-1
- id: sel-mint
  selector: '0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610'
  fn: mint(bytes32,bytes)
  says: the implementation has mint(bytes32,bytes) (0xacd379cc)
  for:
  - evidence-1
  - what
- id: sel-change
  selector: '0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610'
  fn: changeSigner(address)
  says: the implementation has changeSigner(address) (0xaad2b723)
  for:
  - action
  - evidence-2
- id: b-cmp
  bytecode: '0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610'
  has: 610162546001600160a01b0316610ba68383610aed565b6001600160a01b031614610bb957600080fd
  says: mint compares the recovered address with the address in slot 0x162 and reverts if they differ
  for:
  - evidence-1
  - justification
  - what
- id: b-bind
  bytecode: '0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610'
  has: 5b8133610161604051602001610bcf9291906128c6565b6040516020818303038152906040528051906020012014610bef57600080fd
  says: mint requires the signed hash to equal keccak of the text in slot 0x161 and the caller
  for:
  - what
- id: b-ecrec
  bytecode: '0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610'
  has: 5b600060018787878760405160008152602001604052604051611b9794939291906129a3565b6020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: b-prefix
  bytecode: '0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the hash is wrapped in the Ethereum signed message prefix before recovery
  for:
  - notes
- id: b-set
  bytecode: '0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610'
  has: 60c9546001600160a01b03163314610b6c5760405162461bcd60e51b815260040161062290612b69565b61016280546001600160a01b0319166001600160a01b0392909216919091179055
  says: changeSigner requires the caller to be the owner in slot 0xc9 and writes the new signer into slot 0x162
  for:
  - action
  - evidence-2
  - justification
  - what
- id: b-pause
  bytecode: '0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610'
  has: 5b60975460ff161561162357
  says: the mint and transfer hook reverts when the paused flag in slot 0x97 is set
  for:
  - what
- id: no1271
  bytecode: '0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector does not appear in the implementation
  for:
  - evidence-2
  - what
- id: no1271s
  bytecode: '0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610'
  has: 2c4d74fc
  absent: true
  says: the ERC-1271 selector shifted left one bit does not appear either
  for:
  - evidence-2
  - what
- id: no1271legacy
  bytecode: '0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature(bytes,bytes) selector does not appear
  for:
  - notes
- id: signer
  storage: '0x2face815247a997eaa29881c16f75fd83f4df65b'
  slot: '0x162'
  is: '0x000000000000000000000000a29669022eacdc97bf00caadca1481983d46d301'
  says: the stored signer is 0xa29669022eacdc97bf00caadca1481983d46d301
  for:
  - what
- id: signer-code
  code: '0xa29669022eacdc97bf00caadca1481983d46d301'
  is: empty
  says: the signer's account has no code at the block, so its signatures recover today
  for:
  - what
- id: owner
  call: '0x2face815247a997eaa29881c16f75fd83f4df65b'
  fn: owner()(address)
  is: '0x221a8da83f675f1fd97105a5b2b3bb65916a5101'
  says: the owner who can call changeSigner, pause and upgrade
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x221a8da83f675f1fd97105a5b2b3bb65916a5101'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: paused
  call: '0x2face815247a997eaa29881c16f75fd83f4df65b'
  fn: paused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2face815, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-17 (candidate): Credential mints stop if the signer key''s
    account moves to real code. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief checks show mint reverts unless ecrecover equals signer slot 0x162, owner-only changeSigner rewrites it, no ERC-1271; signer set, owner a live EOA, not paused"
  claims: "2ea2b275a5a192e818564f47491938ef91d9a869c6c395aed0a36266eb08986c"
related: []
---

## What happens

This credential NFT mints only when a stored signer key signs for the minter's address. If that key's account moves to real code, every mint fails until the owner sets a new signer; an EIP-7702 delegation keeps working. At the block the signer is set and minting is not paused.

## Evidence

- [Implementation bytecode](https://etherscan.io/address/0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610#code): mint recovers the signature with ecrecover and reverts unless it equals the stored signer.
- [changeSigner](https://etherscan.io/address/0x948ea9a7128d864e3b39ec4d61ffaca4d8d06610#code) lets the owner replace the signer; the code never asks a signer with code through ERC-1271.

## Reviewer notes

### Mechanism

Unverified UUPS implementation behind this ERC-1967 proxy, read from its bytecode. mint(bytes32,bytes) (0x0b8f) recovers the signature over the eth-signed hash with ecrecover, forwarding all gas (0x1b72), and reverts unless the result equals the address in slot 0x162. It then requires the hash to equal keccak of the text in slot 0x161 and the caller (0x0bb9), a zero balance for the caller, increments the counter in slot 0x15f and mints; the transfer hook requires not paused (slot 0x97, 0x1600). changeSigner (0x0b42) checks the owner in slot 0xc9 and writes slot 0x162.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 for a signer with code: 1626ba7e, its shifted form 2c4d74fc and legacy 20c13b0b are absent from the implementation.
- Ruled out: A fixed gas amount: the precompile call forwards all gas.
- Ruled out: A direct twin: no other selector mints, so this is not a signed shortcut beside a plain call.
- Ruled out: A minter with real code: the minter is the caller and is never recovered.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

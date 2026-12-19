---
id: contract-e6e1dd9a-rotate-signer-before-migrating
format: 2
title: NFT pool rarity signers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an allowed signer moves to real code; the factory owner can then allow a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6e1dd9aae13bd8b19853bd15875162ff4fdf553'
  code: bytecode
  code_url: https://etherscan.io/address/0xe6e1dd9aae13bd8b19853bd15875162ff4fdf553#code
  copies: 1
value:
  usd: 18
  basis: held
activity: {}
impact: liveness
action: Allow a new rarity signer with the factory's signer setter before any allowed signer's account moves to
  real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0xe6e1dd9aae13bd8b19853bd15875162ff4fdf553'
  has: 73435cc50ad90de2c02ad19b38e3806a70b924af065af4
  says: the address delegate-calls template 0x435cc50a
  for:
  - evidence-1
  - what
- id: factory-arg
  call: '0xe6e1dd9aae13bd8b19853bd15875162ff4fdf553'
  fn: factory()(address)
  is: '0xAb40157def2cBE209Cf9aDd07f0a5258bB93bAC2'
  says: the clone's factory is 0xab40157d
  for:
  - what
- id: ecrec
  bytecode: '0x435cc50ad90de2c02ad19b38e3806a70b924af06'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the template carries OpenZeppelin ECDSA's high-s bound before its ecrecover call
  for:
  - evidence-1
  - justification
  - what
- id: ecrec-call
  bytecode: '0x435cc50ad90de2c02ad19b38e3806a70b924af06'
  has: 60015afa
  says: the template calls precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: tcall
  bytecode: '0x435cc50ad90de2c02ad19b38e3806a70b924af06'
  has: 632f9c696d60e11b
  says: the template builds selector 0x5f38d2da (signerAllowed) for its call to the factory
  for:
  - evidence-1
  - justification
  - what
- id: rarity-err
  bytecode: '0x435cc50ad90de2c02ad19b38e3806a70b924af06'
  has: 5665726966696564204e465420726172697479206572726f72
  says: the template reverts with 'Verified NFT rarity error' when the signer is not allowed
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x435cc50ad90de2c02ad19b38e3806a70b924af06'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the template has no ERC-1271 selector
  for:
  - what
- id: nolegacy1271
  bytecode: '0x435cc50ad90de2c02ad19b38e3806a70b924af06'
  has: 20c13b0b
  absent: true
  says: the template has no legacy ERC-1271 selector
  for:
  - what
- id: setter
  bytecode: '0xab40157def2cbe209cf9add07f0a5258bb93bac2'
  has: 7f32cea7b55f97825e697d4a0a69e6f0f9bed98c2d1978c079bf5a4b58bb7a7bdb6020610a2a61026f565b92610a33610d3c565b6001600160a01b031692610a4884151561126d565b83600052600982526103
  says: the factory's signer setter checks the owner, refuses the zero address and writes mapping slot 9
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0xab40157def2cbe209cf9add07f0a5258bb93bac2'
  has: 5b6000546001600160a01b03163303610d5057
  says: the factory's owner check compares the caller with slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reader
  bytecode: '0xab40157def2cbe209cf9add07f0a5258bb93bac2'
  has: 6000526009602052602060ff604060002054
  says: signerAllowed reads mapping slot 9
  for:
  - evidence-2
- id: owner
  call: '0xab40157def2cbe209cf9add07f0a5258bb93bac2'
  fn: owner()(address)
  is: '0x4361aC866a8EC02DcbCD35b6d5A90614c7E57a64'
  says: the factory's owner
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x4361ac866a8ec02dcbcd35b6d5a90614c7e57a64'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x4361ac866a8ec02dcbcd35b6d5a90614c7e57a64'
  is: 65
  says: the owner has a nonce of 65
  for:
  - notes
- id: owner-signer
  call: '0xab40157def2cbe209cf9add07f0a5258bb93bac2'
  fn: signerAllowed(address)(bool)
  args:
  - '0x4361aC866a8EC02DcbCD35b6d5A90614c7E57a64'
  is: 'true'
  says: the owner is an allowed signer
  for:
  - evidence-2
- id: slot9
  storage: '0xab40157def2cbe209cf9add07f0a5258bb93bac2'
  slot: '0xf609be1607d169a6761596e3e1164826178122999ad204d5d9576c47126c3b1c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: mapping slot 9 holds true for the owner
  for:
  - evidence-2
- id: paused
  call: '0xe6e1dd9aae13bd8b19853bd15875162ff4fdf553'
  fn: paused()(bool)
  is: 'false'
  says: the pool is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe6e1dd9aae13bd8b19853bd15875162ff4fdf553'
  is: '9959329349063018'
  says: the pool holds 0.00996 ETH
  for:
  - notes
- id: lp-owner
  call: '0xe6e1dd9aae13bd8b19853bd15875162ff4fdf553'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4361aC866a8EC02DcbCD35b6d5A90614c7E57a64'
  is: '0'
  says: the factory owner holds none of the pool's LP tokens
  for:
  - notes
- id: lp-supply
  call: '0xe6e1dd9aae13bd8b19853bd15875162ff4fdf553'
  fn: totalSupply()(uint256)
  is: '626697026092731159'
  says: the pool has 0.627 LP tokens outstanding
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
- who: r-e6e1dd9a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT pool clone (template 0x435cc50a, factory 0xab40157d): rarity data needs an OpenZeppelin 4.x
    ECDSA signature from a signer the factory allows; only the factory owner, a plain account and itself an allowed
    signer, changes the list. INFORMATIONAL migration notice (PQ-17), candidate (bytecode); live. Refuter agrees;
    verify_card accepted. The factory reports 15 pools; other signers and whose the ETH is stay open.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the template recovers with ECDSA and asks the factory's signerAllowed (ecrec, tcall, rarity-err); only the factory owner changes signers (setter, onlyowner)"
  claims: "adaeb3073d5e8cd2ab1fc91c20ab78bfa8bbeed9d7e05dd55e4e3fb96798a842"
related: []
---

## What happens

This NFT pool accepts NFT rarity data only with an ECDSA signature from a signer its factory allows; the factory's owner adds and removes those signers. A signer whose account moves to real code is refused until it is replaced; an EIP-7702 delegation keeps working.

## Evidence

- The [pool code](https://etherscan.io/address/0x435cc50ad90de2c02ad19b38e3806a70b924af06#code) recovers the signer with ECDSA, asks the factory's signerAllowed and reverts with "Verified NFT rarity error" otherwise.
- The [factory code](https://etherscan.io/address/0xab40157def2cbe209cf9add07f0a5258bb93bac2#code) lets only its owner, an account without code, change the allowed signers; that owner is an allowed signer.

## Reviewer notes

### Mechanism

The address is a 154-byte clone that delegate-calls template 0x435cc50a with appended arguments, the first being factory 0xab40157d (factory() returns it). Four template functions (0xcc27ebf5, 0x0d217d3b, 0x8187d47f, 0xcf3854b1) pass a rarity struct to one check: rarity function and NFT address must match the clone's arguments, the deadline must not have passed, then OpenZeppelin 4.x ECDSA.recover(hash, v, r, s) (high-s check, no 'v value' string, so 4.7.3 or later) and factory.signerAllowed(signer) (PUSH4 0x2f9c696d shifted left one bit = 0x5f38d2da); false reverts with 'Verified NFT rarity error'. signerAllowed reads factory mapping slot 9; factory function 0xe62b7743(address,bool) writes it after an onlyOwner check (slot 0) and a non-zero check. The factory owner 0x4361ac86 has no code, a nonce of 65, and is an allowed signer. The pool is not paused and holds 0.00996 ETH; the owner holds none of its LP tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: the template has neither 0x1626ba7e nor 0x20c13b0b; the recovered address goes straight to signerAllowed.
- Ruled out: a fixed gas amount: the precompile call passes GAS.
- Ruled out: a closed path: not paused, and the factory owner is a live key without code that is itself an allowed signer.
- Ruled out: a direct path (PQ-19 step 3): the key is an operator's, compared with the factory's stored set; I found no template function taking rarity data without the signer check (four call sites).
- Ruled out: locked funds: 'Only factory owner' functions move ETH, tokens and NFTs out of the pool.
- Ruled out: other clones of this factory (allPoolsLength 15) share its signer list but have their own state.

### Questions

- Which addresses besides the factory owner are allowed signers? Needs the factory's logs of topic 0x32cea7b55f97825e697d4a0a69e6f0f9bed98c2d1978c079bf5a4b58bb7a7bdb up to block 26,438,999.
- Who holds the pool's 0.627 LP tokens, and so whose is its ETH? The factory owner holds none.
- Is the pool still in use? The dossier has no activity data for it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: semimodularaccountbytecode-3751cd30-signed-shortcut-lost
format: 2
title: SemiModularAccount signer loses user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only the signed path if the signer moves its account to real code; it can still call execute directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3751cd305b1ea4d9a2f02f49f24b9cfaf0d5f86a"
  name: SemiModularAccountBytecode
  project: alchemy
  label:
  code: verified
  code_url: https://etherscan.io/address/0x000000000000c5a9089039570dd36455b5c07383#code
  proxy_of: "0x000000000000c5a9089039570dd36455b5c07383"
  copies: 621
  family: "0x3612f3fa5ac5e89b87b284024977e6082441e30ff05f9f8497cd280131a27e16"
  upgradeable: "yes"
  admin:
value:
  usd: 5880
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call execute directly, or store another signer with updateFallbackSignerData, before this signer's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: "0x3751cd305b1ea4d9a2f02f49f24b9cfaf0d5f86a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000000000000000c5a9089039570dd36455b5c07383"
  says: the account's ERC-1967 slot points to SemiModularAccountBytecode
  for:
  - notes
- id: accountid
  call: "0x3751cd305b1ea4d9a2f02f49f24b9cfaf0d5f86a"
  fn: accountId()(string)
  is: alchemy.sma-bytecode.1.0.0
  says: the account names itself alchemy.sma-bytecode.1.0.0
  for:
  - what
  - name
- id: slot-zero
  storage: "0x3751cd305b1ea4d9a2f02f49f24b9cfaf0d5f86a"
  slot: "0x5b9dc9aa943f8fa2653ceceda5e3798f0686455280432166ba472eca0bc17a32"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: no fallback signer is stored, so the logic reads the signer from the clone's own bytecode
  for:
  - evidence-1
  - what
- id: signer
  call: "0x3751cd305b1ea4d9a2f02f49f24b9cfaf0d5f86a"
  fn: getFallbackSignerData()(address,bool)
  is:
  - "0x6447C82Db5dfF546E159dC48D59C5EF2d6391608"
  - false
  says: the fallback signer is the address appended to the clone's bytecode, and fallback signing is enabled
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: fallback-src
  source: "0x000000000000c5a9089039570dd36455b5c07383"
  file: src/account/SemiModularAccountBytecode.sol
  lines:
  - 56
  - 59
  has: bytes memory appendedData = LibClone.argsOnERC1967(address(this), 0, 20);
  says: with no signer stored, the fallback signer is read from the clone's own bytecode
  for:
  - evidence-1
  - what
- id: ecdsa
  source: "0x000000000000c5a9089039570dd36455b5c07383"
  file: src/account/SemiModularAccountBase.sol
  lines:
  - 174
  - 179
  has: if (err == ECDSA.RecoverError.NoError && recovered == owner) {
  says: a user operation or ERC-1271 call is accepted only if ECDSA recovers the fallback signer
  for:
  - evidence-1
  - justification
  - what
- id: runtime-src
  source: "0x000000000000c5a9089039570dd36455b5c07383"
  file: src/account/SemiModularAccountBase.sol
  line: 137
  has: if (msg.sender != fallbackSigner) {
  says: the runtime route accepts a direct call only from the fallback signer, no signature involved
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-signer
  call: "0x3751cd305b1ea4d9a2f02f49f24b9cfaf0d5f86a"
  fn: execute(address,uint256,bytes)(bytes)
  args:
  - "0x0000000000000000000000000000000000000001"
  - "0"
  - 0x
  from: "0x6447c82db5dff546e159dc48d59c5ef2d6391608"
  is: 0x
  says: the fallback signer can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: "0x3751cd305b1ea4d9a2f02f49f24b9cfaf0d5f86a"
  fn: execute(address,uint256,bytes)(bytes)
  args:
  - "0x0000000000000000000000000000000000000001"
  - "0"
  - 0x
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "0xcf7b49f6b61d27f600000000000000000000000000000000000000000000000000000000"
  says: another address cannot call execute
  for:
  - evidence-2
- id: installed
  logs: "0x3751cd305b1ea4d9a2f02f49f24b9cfaf0d5f86a"
  topic: "0xc36a28045e90a1163d24d4216c8cfd8c44c4e835a486fb84d511d6b9e0736db9"
  topics:
  - "0x00000000000000000000000000000000000099de0bf6fa90deb851e2a2df7d83"
  - "0x00000000000000000000000000000000000000000000000000000000000003e8"
  from: 26443361
  to: 26445360
  count: 1
  says: the account also installed SingleSignerValidationModule, entity 1000, signer 0x16f10882...01b1
  for:
  - notes
- id: module-not-direct
  call: "0x3751cd305b1ea4d9a2f02f49f24b9cfaf0d5f86a"
  fn: execute(address,uint256,bytes)(bytes)
  args:
  - "0x0000000000000000000000000000000000000001"
  - "0"
  - 0x
  from: "0x16f10882dabc7d61b87c6f66e9104735294601b1"
  reverts_with: "0xcf7b49f6b61d27f600000000000000000000000000000000000000000000000000000000"
  says: the installed module's own signer has no direct-call route of its own; only the fallback signer does
  for:
  - notes
- id: signer-code
  code: "0x6447c82db5dff546e159dc48d59c5ef2d6391608"
  is: empty
  says: the fallback signer has no code at the block
  for:
  - justification
  - notes
- id: signer-nonce
  nonce: "0x6447c82db5dff546e159dc48d59c5ef2d6391608"
  is: 0
  says: the signer has sent no transaction
  for:
  - notes
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0x3751cd305b1ea4d9a2f02f49f24b9cfaf0d5f86a"
  is: "5883360000"
  says: the account holds 5,883.36 USDT
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; direct calls are unaffected
  for:
  - action
  - justification
  - what
- id: team
  source: "0x000000000000c5a9089039570dd36455b5c07383"
  file: "src/account/SemiModularAccountBytecode.sol"
  line: 3
  has: 'Copyright 2024 Alchemy Insights, Inc.'
  says: 'the implementation''s verified source is Alchemy''s'
  for: [notes]
- id: team-line
  source: "0x000000000000c5a9089039570dd36455b5c07383"
  file: src/account/SemiModularAccountBytecode.sol
  line: 3
  has: "// Copyright 2024 Alchemy Insights, Inc."
  says: the verified source carries Alchemy Insights' copyright
  for: [project]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The fallback signer is read from the clone's bytecode and checked by ECDSA (174-179); runtime calls from that signer pass with no signature; checks ok."
  claims: "06c76df01794602572c325daba3d13682ff81f922b0e8c3d551cc90fc8a80470"
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok, and the new team check reads the verified source line that names the team."
  claims: "144498da7bcb807c267525c69151debc8e6368713ad6ad7f524b9912089829c6"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer is read from proxy bytecode and recovered with ecrecover; the verified source carries Alchemy Insights' copyright, backing the project"
  claims: "e32ef68ef370b436e71727998ee6d3b4f61ad629d92c7a0ab6292f094df07cc4"
related: []
---

## What happens

This account runs SemiModularAccountBytecode; its signer is the address in the clone's own bytecode. User operations and ERC-1271 calls pass only if ECDSA recovers that signer, but the signer can also call execute directly. If its account takes real code, only the signed path breaks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x000000000000c5a9089039570dd36455b5c07383#code) reads the fallback signer from the clone's own bytecode when none is stored.
- A user operation or ERC-1271 call needs ECDSA to recover that signer, but [execute](https://etherscan.io/address/0x000000000000c5a9089039570dd36455b5c07383#code) accepts a direct call from the same signer.
- The [account](https://etherscan.io/address/0x3751cd305b1ea4d9a2f02f49f24b9cfaf0d5f86a) holds 5,883.36 USDT.

## Reviewer notes

### Mechanism

The clone is an ERC-1967 proxy of SemiModularAccountBytecode (0x0000...7383), its bytecode ending in the signer address 0x6447...1608 (LibClone's immutable-args pattern). The fallback signer storage slot is zero, so _retrieveFallbackSignerUnchecked (7-bytecode, 44-60) reads that address from the clone's own code. Fallback user operations and ERC-1271 calls (SemiModularAccountBase, 111-166) end in _checkSignature (168-184): an EOA-type signature needs ECDSA.tryRecover to equal the signer (174-179); a contract-owner signature is refused when the signer is the account itself, which it is not here. The runtime route (137) and every wrapNativeFunction-gated native call (updateFallbackSignerData, upgradeToAndCall, installValidation) accept a direct call only when msg.sender is that same signer, with no signature at all. The account also installed SingleSignerValidationModule (entity 1000, signer 0x16f1...01b1) in its first block, but that signer has no direct-call route of its own (module-not-direct): only the fallback signer does.

### Checks

- Team: line 3 of src/account/SemiModularAccountBytecode.sol in the implementation's verified source reads "Copyright 2024 Alchemy Insights, Inc.".
- Header facts: this address alone, at block 26,590,000; 621 addresses run this code.
- Ruled out: a stored fallback signer: the storage slot is zero; the signer comes only from the clone's bytecode.
- Ruled out: an own-key (PQ-20) reading: the signer is a separate address written into the clone's bytecode, not the clone's own address.
- Ruled out: nothing locks with nobody migrating: exec-signer succeeds and exec-other reverts today, showing the direct route is live now, not only after migration.
- Ruled out: the installed validation module as another direct-call route: module-not-direct reverts the same as a dead address.

### History

- 2026-12-09: scaffolded and judged from the verified source and on-chain calls.
- 2026-12-09: team alchemy confirmed from the implementation's verified source. Checked by fradamt-agent:01a25c0f-b79c (task #750).

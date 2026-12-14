---
id: pixelape-9db28446-signed-shortcut-lost
format: 2
title: Relayed signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses relayed calls; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9db28446fec5f99a7fb991f4cbae2ccb656d9ff9'
  name: PixelApe
  code: verified
  code_url: https://etherscan.io/address/0x9db28446fec5f99a7fb991f4cbae2ccb656d9ff9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaa2e140b2b1c78ef05105c4b8f02079a2ffa6f39'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Send approvals and transfers from the account itself, not as relayed signatures, before moving it to real
  code.
evidence_level: source
checks:
- id: name
  source: '0x9db28446fec5f99a7fb991f4cbae2ccb656d9ff9'
  file: contracts/PixelApe.sol
  line: 11
  has: contract PixelApe is ERC721Tradable {
  says: the contract is declared PixelApe
  for:
  - name
- id: ecrec
  source: '0x9db28446fec5f99a7fb991f4cbae2ccb656d9ff9'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify accepts the signature only if ecrecover returns the named user; this function has no other signature
    check
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0x9db28446fec5f99a7fb991f4cbae2ccb656d9ff9'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: executeMetaTransaction then calls the contract itself with the signed function and the user's address appended
  for:
  - notes
- id: good
  call: '0x9db28446fec5f99a7fb991f4cbae2ccb656d9ff9'
  data: '0x0c53c51c000000000000000000000000e6b2d36dec6f3d62511ddda1121a70e44d6b827200000000000000000000000000000000000000000000000000000000000000a07e0a0ba2ddba00592990f807a2fd6a422fe7e2c4f5affa443697f9f1737581e3375f12aafce1a49c021c0ecb768c57294deab17ecfd8a94b1e418f34c61609f9000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  says: a relayed setApprovalForAll signed by a throwaway key whose account has no code passes
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  for:
  - notes
- id: bad
  call: '0x9db28446fec5f99a7fb991f4cbae2ccb656d9ff9'
  data: '0x0c53c51c000000000000000000000000e6b2d36dec6f3d62511ddda1121a70e44d6b827200000000000000000000000000000000000000000000000000000000000000a07e0a0ba2ddba00592990f807a2fd6a422fe7e2c4f5affa443697f9f1737581e3375f12aafce1a49c021c0ecb768c57294deab17ecfd8a94b1e418f34c61609f9000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000215369676e657220616e64207369676e617475726520646f206e6f74206d6174636800000000000000000000000000000000000000000000000000000000000000'
  says: the same call with a bad signature reverts with 'Signer and signature do not match'
  for:
  - justification
- id: badstub
  call: '0x9db28446fec5f99a7fb991f4cbae2ccb656d9ff9'
  data: '0x0c53c51c000000000000000000000000e6b2d36dec6f3d62511ddda1121a70e44d6b827200000000000000000000000000000000000000000000000000000000000000a07e0a0ba2ddba00592990f807a2fd6a422fe7e2c4f5affa443697f9f1737581e3375f12aafce1a49c021c0ecb768c57294deab17ecfd8a94b1e418f34c61609f9000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  override:
    '0xe6b2d36dec6f3d62511ddda1121a70e44d6b8272':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000215369676e657220616e64207369676e617475726520646f206e6f74206d6174636800000000000000000000000000000000000000000000000000000000000000'
  says: the bad-signature call still reverts when the user's address holds ERC-1271-answering code
  for:
  - justification
  - what
- id: stubok
  call: '0xe6b2d36dec6f3d62511ddda1121a70e44d6b8272'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xe6b2d36dec6f3d62511ddda1121a70e44d6b8272':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the stub code answers isValidSignature with the ERC-1271 magic value
  for:
  - notes
- id: direct
  call: '0x9db28446fec5f99a7fb991f4cbae2ccb656d9ff9'
  from: '0xe6b2d36dec6f3d62511ddda1121a70e44d6b8272'
  reverts: false
  says: the same holder sets the same approval by calling the contract directly and it passes
  data: '0xa22cb46500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  for:
  - action
  - justification
  - what
- id: sale
  call: '0x9db28446fec5f99a7fb991f4cbae2ccb656d9ff9'
  fn: salePublicIsActive()(bool)
  is: true
  says: public minting reads active
  for:
  - what
- id: supply
  call: '0x9db28446fec5f99a7fb991f4cbae2ccb656d9ff9'
  fn: totalPublicSupply()(uint256)
  is: '1181'
  says: 1181 public tokens minted
  for:
  - what
- id: cap
  call: '0x9db28446fec5f99a7fb991f4cbae2ccb656d9ff9'
  fn: maxPublicSupply()(uint256)
  is: '3333'
  says: the public supply cap reads 3333
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9db28446, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover compare (NativeMetaTransaction.sol 96-104) is the only signer check; badstub reverts like bad, direct setApprovalForAll passes; sale/supply/cap read as stated"
  claims: "da5987d682efd3c2a4d1a0a7c9ceabb20abb3aed1388e786c56de95f12c5dea7"
related: []
---

## What happens

Relayed calls pass only if ecrecover returns the named user; the account is never asked. A holder whose account takes real code can no longer relay, but can call directly. Public minting is active, 1181 of 3333 minted.

## Evidence

- [verify](https://etherscan.io/address/0x9db28446fec5f99a7fb991f4cbae2ccb656d9ff9#code) compares the named user with the ecrecover result.

## Reviewer notes

### Mechanism

ecrec: the signer check is a single ecrecover compare. selfcall: the signed call runs through the contract itself. badstub vs bad: one variable differs (code at the user address), both revert. direct: the same act works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: badstub reverts like bad, so the account is not asked.
- Ruled out: Direct path closed: direct passes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

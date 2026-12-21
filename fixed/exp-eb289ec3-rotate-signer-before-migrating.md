---
id: exp-eb289ec3-rotate-signer-before-migrating
format: 2
title: Signature signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code, and the owner can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb289ec32630d4ba3d8a7c00a1db2aa485e33269'
  name: Exp
  code: verified
  code_url: https://etherscan.io/address/0x04681465ef73e3fde5079994c99af9e2248a0992#code
  proxy_of: '0x04681465ef73e3fde5079994c99af9e2248a0992'
  copies: 1
  upgradeable: 'yes'
  admin: '0x42d8379b7c69c33b80ff9568491157b25d47c624'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before the signer's account takes real code.
evidence_level: source
checks:
- id: cname
  source: '0x04681465ef73e3fde5079994c99af9e2248a0992'
  file: contracts/Exp.sol
  has: contract Exp is
  says: the contract declaration
  line: 26
  for:
  - name
- id: cic-head
  source: '0x04681465ef73e3fde5079994c99af9e2248a0992'
  file: contracts/Exp.sol
  has: function createInternetCoin(
  says: the signed function header, carrying whenNotPaused
  line: 241
  for:
  - what
- id: cic-whole
  source: '0x04681465ef73e3fde5079994c99af9e2248a0992'
  file: contracts/Exp.sol
  has: function createInternetCoin(
  says: the whole createInternetCoin body
  lines:
  - 241
  - 249
  for:
  - evidence-1
  - what
- id: recover
  source: '0x04681465ef73e3fde5079994c99af9e2248a0992'
  file: contracts/Exp.sol
  has: .recover(signature)
  says: the signature is recovered with ECDSA
  line: 245
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x04681465ef73e3fde5079994c99af9e2248a0992'
  file: contracts/Exp.sol
  has: == _signer
  says: the recovered address is compared with _signer
  line: 245
  for:
  - evidence-1
  - justification
  - what
- id: sig-decl
  source: '0x04681465ef73e3fde5079994c99af9e2248a0992'
  file: contracts/Exp.sol
  has: address private _signer;
  says: _signer is a private storage variable
  line: 34
  for:
  - notes
- id: dep-head
  source: '0x04681465ef73e3fde5079994c99af9e2248a0992'
  file: contracts/Exp.sol
  has: function depositInternetCoin(
  says: the second signed function header
  line: 252
  for:
  - what
- id: dep-cmp
  source: '0x04681465ef73e3fde5079994c99af9e2248a0992'
  file: contracts/Exp.sol
  has: == _signer
  says: depositInternetCoin compares the recovered address with _signer
  line: 256
  for:
  - what
- id: set-head
  source: '0x04681465ef73e3fde5079994c99af9e2248a0992'
  file: contracts/Exp.sol
  has: function setSignerAddress(address adr) external onlyOwner {
  says: setSignerAddress carries the onlyOwner modifier
  line: 97
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-write
  source: '0x04681465ef73e3fde5079994c99af9e2248a0992'
  file: contracts/Exp.sol
  has: _signer = adr;
  says: setSignerAddress writes _signer
  line: 98
  for:
  - action
  - evidence-2
  - what
- id: impl
  storage: '0xeb289ec32630d4ba3d8a7c00a1db2aa485e33269'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000004681465ef73e3fde5079994c99af9e2248a0992'
  says: the proxy's implementation slot holds the implementation
  for:
  - proxy_of
- id: admin
  storage: '0xeb289ec32630d4ba3d8a7c00a1db2aa485e33269'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000042d8379b7c69c33b80ff9568491157b25d47c624'
  says: the proxy's admin slot
  for:
  - admin
  - upgradeable
- id: upgrade-fn
  source: '0xeb289ec32630d4ba3d8a7c00a1db2aa485e33269'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 91
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy admin can upgrade
  for:
  - upgradeable
- id: signer-slot
  storage: '0xeb289ec32630d4ba3d8a7c00a1db2aa485e33269'
  slot: '0x00000000000000000000000000000000000000000000000000000000000000ff'
  is: '0x000000000000000000000000bc9eebf48b2b8b54f57d6c56f41882424d632ea7'
  says: slot 255 of the proxy at the block
  for:
  - what
- id: valid-sig
  call: '0xeb289ec32630d4ba3d8a7c00a1db2aa485e33269'
  data: '0x2b6d3c4300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000004186cb103a4e57c0344caaee16b8f660d6ddec23d43edee962c7476ebc1ea415442eb011cba9409db668da10637eeaeb56929594a72c82b4744b232e4249a4e0261c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0xeb289ec32630d4ba3d8a7c00a1db2aa485e33269':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000ff': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts: false
  says: with slot 255 set to a throwaway key's address, a signature by that key passes
  for:
  - what
- id: other-sig
  call: '0xeb289ec32630d4ba3d8a7c00a1db2aa485e33269'
  data: '0x2b6d3c4300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000006500000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000004186cb103a4e57c0344caaee16b8f660d6ddec23d43edee962c7476ebc1ea415442eb011cba9409db668da10637eeaeb56929594a72c82b4744b232e4249a4e0261c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0xeb289ec32630d4ba3d8a7c00a1db2aa485e33269':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000ff': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: Invalid signature
  says: the same call with a changed amount reverts Invalid signature
  for:
  - what
- id: stored-sig
  call: '0xeb289ec32630d4ba3d8a7c00a1db2aa485e33269'
  data: '0x2b6d3c4300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000004186cb103a4e57c0344caaee16b8f660d6ddec23d43edee962c7476ebc1ea415442eb011cba9409db668da10637eeaeb56929594a72c82b4744b232e4249a4e0261c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: without the override the same signature reverts Invalid signature
  for:
  - notes
- id: signer-code
  code: '0xbc9eebf48b2b8b54f57d6c56f41882424d632ea7'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0xbc9eebf48b2b8b54f57d6c56f41882424d632ea7'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: paused
  call: '0xeb289ec32630d4ba3d8a7c00a1db2aa485e33269'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: owner
  call: '0xeb289ec32630d4ba3d8a7c00a1db2aa485e33269'
  fn: owner()(address)
  is: '0x7a2708b9cb7951ddc8f7b800a2a22d035cc391ae'
  says: the owner at the block
  for:
  - action
  - what
- id: owner-code
  code: '0x7a2708b9cb7951ddc8f7b800a2a22d035cc391ae'
  is: empty
  says: the owner account holds no code
  for:
  - notes
- id: guard
  call: '0xeb289ec32630d4ba3d8a7c00a1db2aa485e33269'
  fn: setSignerAddress(address)
  args:
  - '0xbc9eebf48b2b8b54f57d6c56f41882424d632ea7'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller that is not the owner is refused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-ok
  call: '0xeb289ec32630d4ba3d8a7c00a1db2aa485e33269'
  from: '0x7a2708b9cb7951ddc8f7b800a2a22d035cc391ae'
  reverts: false
  data: '0x046dc166000000000000000000000000bc9eebf48b2b8b54f57d6c56f41882424d632ea7'
  says: the same call from the owner does not revert
  for:
  - action
  - justification
  - what
- id: erc1271
  bytecode: '0x04681465ef73e3fde5079994c99af9e2248a0992'
  has: '0x1626ba7e'
  absent: true
  says: the implementation's runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb289ec3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing breaks until the signer''s account takes real code, and the owner
    can replace the key. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: recover/cmp/dep-cmp read the ECDSA comparison with _signer; signer-slot with valid-sig/other-sig/stored-sig tie slot 255 to the signer; signer-code/nonce read no code and nonce 0; paused false; set-head/set-write/guard/owner-ok back owner-only replacement. Rule 6: paused read, the remaining key/timestamp guards are stated plainly as an open question of a candidate."
  claims: "29c4f389577f3df729eef609e3b9e768183f03740bc2d6f115822dd5e2fbef3c"
related: []
---

## What happens

createInternetCoin and depositInternetCoin recover a signature with ECDSA and compare the recovered address with the stored signer. The signer is an address with no code that has sent no transaction; paused() reads false. The owner can replace it with setSignerAddress.

## Evidence

- [createInternetCoin](https://etherscan.io/address/0x04681465ef73e3fde5079994c99af9e2248a0992#code) compares the recovered address with the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x04681465ef73e3fde5079994c99af9e2248a0992#code) writes the signer; a caller that is not the owner is refused.

## Reviewer notes

### Mechanism

cic-whole is the whole createInternetCoin body: it recovers (recover) and compares with _signer (cmp); dep-cmp is the same comparison in depositInternetCoin. valid-sig and other-sig differ only in the amount; with the signer slot overridden (signer-slot reads the stored value) the signature passes and the changed one reverts. set-head restricts setSignerAddress to the owner (guard, owner-ok); owner-code shows the owner account holds no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for a signer with code: cic-whole holds one recover compared with _signer, and erc1271 shows the ERC-1271 selector absent from the runtime code.

### Questions

- Whether a given caller's key, timestamp and unused-key inputs pass the guards of createInternetCoin and depositInternetCoin is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

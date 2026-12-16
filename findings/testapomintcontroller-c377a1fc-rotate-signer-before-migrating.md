---
id: testapomintcontroller-c377a1fc-rotate-signer-before-migrating
format: 2
title: Whitelist mint signer must rotate its key before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The signer is a replaceable stored key, recovered with ECDSA.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc377a1fc8526618c4b34f13753a4a2c4520c1eb7'
  name: TestAPOMintController
  code: verified
  code_url: https://etherscan.io/address/0xdb64effe5a3c27d438d7c301044e0cb70a534075#code
  proxy_of: '0xdb64effe5a3c27d438d7c301044e0cb70a534075'
  copies: 2
  family: 05ff6c59bafedd2cae3ceefe5cde3f21
  upgradeable: 'yes'
  admin: '0x9653ece48e6d18ad99a870f4b5a9922a67886f3f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with setDesignatedSigner before its account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0xdb64effe5a3c27d438d7c301044e0cb70a534075'
  file: contracts/TestAPOMintController.sol
  line: 10
  has: contract TestAPOMintController is
  says: the implementation's contract line
  for:
  - name
- id: impl
  storage: '0xc377a1fc8526618c4b34f13753a4a2c4520c1eb7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000db64effe5a3c27d438d7c301044e0cb70a534075'
  says: the EIP-1967 implementation slot holds the implementation
  for:
  - proxy_of
- id: adm
  storage: '0xc377a1fc8526618c4b34f13753a4a2c4520c1eb7'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000009653ece48e6d18ad99a870f4b5a9922a67886f3f'
  says: the EIP-1967 admin slot holds the admin
  for:
  - admin
  - upgradeable
- id: wl
  source: '0xdb64effe5a3c27d438d7c301044e0cb70a534075'
  file: contracts/TestAPOMintController.sol
  line: 115
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: WLMint compares the recovered signer with designatedSigner
  for:
  - evidence-1
  - justification
  - what
- id: wlh
  source: '0xdb64effe5a3c27d438d7c301044e0cb70a534075'
  file: contracts/TestAPOMintController.sol
  line: 108
  has: function WLMint(address _to, whitelist memory _whitelist, uint16 _amount)
  says: WLMint header
  for:
  - evidence-1
  - what
- id: ver
  source: '0xdb64effe5a3c27d438d7c301044e0cb70a534075'
  file: contracts/utils/WhiteListSigner.sol
  line: 56
  has: return ECDSAUpgradeable.recover(digest, _whitelist.signature);
  says: the signature is recovered with ECDSA
  for:
  - justification
  - what
- id: ec
  source: '0xdb64effe5a3c27d438d7c301044e0cb70a534075'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recover calls ecrecover
  for:
  - justification
  - what
- id: setter
  source: '0xdb64effe5a3c27d438d7c301044e0cb70a534075'
  file: contracts/TestAPOMintController.sol
  line: 188
  has: function setDesignatedSigner(address _signer) external onlyOwner {
  says: setDesignatedSigner is guarded by onlyOwner
  for:
  - action
  - justification
  - what
- id: setbody
  source: '0xdb64effe5a3c27d438d7c301044e0cb70a534075'
  file: contracts/TestAPOMintController.sol
  line: 190
  has: designatedSigner = _signer;
  says: it stores the new signer
  for:
  - action
- id: signer
  call: '0xc377a1fc8526618c4b34f13753a4a2c4520c1eb7'
  fn: designatedSigner()(address)
  args: []
  is: '0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6'
  says: the stored signer
  for:
  - action
  - justification
  - what
- id: scode
  code: '0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6'
  is: empty
  says: the signer has no code
  for:
  - what
- id: snonce
  nonce: '0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: owner
  call: '0xc377a1fc8526618c4b34f13753a4a2c4520c1eb7'
  fn: owner()(address)
  args: []
  is: '0x8c3427d4aba9e65fc84bdc74388787c157be311f'
  says: the owner
  for:
  - what
- id: ocode
  code: '0x8c3427d4aba9e65fc84bdc74388787c157be311f'
  is: empty
  says: the owner has no code
  for:
  - what
- id: onon
  nonce: '0x8c3427d4aba9e65fc84bdc74388787c157be311f'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: paused
  call: '0xc377a1fc8526618c4b34f13753a4a2c4520c1eb7'
  fn: paused()(bool)
  args: []
  is: false
  says: not paused
  for:
  - notes
- id: cs
  source: '0xdb64effe5a3c27d438d7c301044e0cb70a534075'
  file: contracts/TestAPOMintController.sol
  lines:
  - 46
  - 50
  has: require(_amount + APO.totalSupply() <= (maxSupply - ownerReserve) + ownerMinted, "Sold out");
  says: the supply guard of WLMint
  for:
  - evidence-2
  - what
- id: ts
  call: '0x98d264edb700b7aaf4519ec9397c3010a80edef7'
  fn: totalSupply()(uint256)
  args: []
  is: 50
  says: total supply 50
  for:
  - evidence-2
  - what
- id: ms
  call: '0xc377a1fc8526618c4b34f13753a4a2c4520c1eb7'
  fn: maxSupply()(uint16)
  args: []
  is: 50
  says: maxSupply 50
  for:
  - evidence-2
  - what
- id: orv
  call: '0xc377a1fc8526618c4b34f13753a4a2c4520c1eb7'
  fn: ownerReserve()(uint16)
  args: []
  is: 10
  says: reserve 10
  for:
  - notes
- id: omt
  call: '0xc377a1fc8526618c4b34f13753a4a2c4520c1eb7'
  fn: ownerMinted()(uint16)
  args: []
  is: 10
  says: minted 10
  for:
  - notes
- id: apo
  call: '0xc377a1fc8526618c4b34f13753a4a2c4520c1eb7'
  fn: APO()(address)
  args: []
  is: '0x98d264edb700b7aaf4519ec9397c3010a80edef7'
  says: the token contract
  for:
  - notes
- id: win
  source: '0xdb64effe5a3c27d438d7c301044e0cb70a534075'
  file: contracts/TestAPOMintController.sol
  line: 120
  has: require(block.timestamp > WL.startTime && block.timestamp <= WL.endTime, "WL sale not active");
  says: WLMint's time window
  for:
  - evidence-2
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  args: []
  is: 1794969479
  says: block time
  for:
  - evidence-2
  - what
- id: wlend
  call: '0xc377a1fc8526618c4b34f13753a4a2c4520c1eb7'
  data: '0x1a1feb92'
  is: '0x000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000064520f580000000000000000000000000000000000000000000000000000000064521cb400000000000000000000000000000000000000000000000000005af3107a4000'
  says: the whitelist sale tuple; its fourth word 0x64521cb4 is 1683102900
  for:
  - evidence-2
  - what
- id: wlset
  source: '0xdb64effe5a3c27d438d7c301044e0cb70a534075'
  file: contracts/TestAPOMintController.sol
  line: 220
  has: function setWLConditions(
  says: setWLConditions header
  for:
  - evidence-3
- id: wlsetg
  source: '0xdb64effe5a3c27d438d7c301044e0cb70a534075'
  file: contracts/TestAPOMintController.sol
  line: 226
  has: ) external onlyOwner {
  says: setWLConditions is onlyOwner
  for:
  - evidence-3
- id: wlendb
  source: '0xdb64effe5a3c27d438d7c301044e0cb70a534075'
  file: contracts/TestAPOMintController.sol
  line: 231
  has: WL.endTime = _endTime;
  says: setWLConditions stores the sale end
  for:
  - evidence-3
- id: maxset
  source: '0xdb64effe5a3c27d438d7c301044e0cb70a534075'
  file: contracts/TestAPOMintController.sol
  line: 197
  has: function setMaxSupply(uint16 _supply) external onlyOwner {
  says: setMaxSupply is onlyOwner
  for:
  - evidence-3
- id: maxb
  source: '0xdb64effe5a3c27d438d7c301044e0cb70a534075'
  file: contracts/TestAPOMintController.sol
  line: 199
  has: maxSupply = _supply;
  says: setMaxSupply stores the cap
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xc377a1fc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer is a replaceable stored key, recovered with ECDSA.; the refuter
    was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: WLMint line 115 compares ECDSA-recovered signer with designatedSigner; signer has no code and nonce 0; setDesignatedSigner is onlyOwner; guards read (sale end 1683102900 < block time 1794969479, supply 50 of 50, paused false) and the card states them with the owner functions that can reopen the sale (setWLConditions, setMaxSupply onlyOwner)."
  claims: "bb421688531bd13d762e7b788de9b2ee0b80b70a4d9bfe51b2d18aeb9c330b76"
related: []
---

## What happens

WLMint recovers a whitelist signature with ECDSA and compares it with designatedSigner. The signer reads an address with no code and no sent transactions; the owner can replace it with setDesignatedSigner. The sale end reads 1683102900, before block time; total supply reads 50, maxSupply 50.

## Evidence

- [WLMint](https://etherscan.io/address/0xdb64effe5a3c27d438d7c301044e0cb70a534075#code) compares the recovered address with designatedSigner.
- [WLMint's sale window and supply lines](https://etherscan.io/address/0xdb64effe5a3c27d438d7c301044e0cb70a534075#code): the sale end reads 1683102900, block time 1794969479, supply 50 of 50.
- [setWLConditions and setMaxSupply](https://etherscan.io/address/0xdb64effe5a3c27d438d7c301044e0cb70a534075#code) are onlyOwner and store the sale end and the supply cap.

## Reviewer notes

### Mechanism

wl, wlh, ver and ec show the signer recovered with ECDSA and compared with the stored signer; setter and setbody show the replacement; signer, scode, snonce read the current signer; owner, ocode read the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: cs, ts, ms, orv, omt: the supply guard line and the values read; win, now, wlend: the window line, block time and sale end read; paused reads false.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

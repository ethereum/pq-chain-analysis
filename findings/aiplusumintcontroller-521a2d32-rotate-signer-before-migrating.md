---
id: aiplusumintcontroller-521a2d32-rotate-signer-before-migrating
format: 2
title: Designated signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Both whitelist mints compare an ECDSA-recovered signer with one stored key that the owner can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x521a2d32cd742601c55e08a4a3f777f7bc85ca98'
  name: AIplusUMintController
  code: verified
  code_url: https://etherscan.io/address/0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18#code
  proxy_of: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  copies: 2
  family: 4c1f1757ccfacd33112da9481d28cc66
  upgradeable: 'yes'
  admin: '0x771dcba99f221159f955c50e456b059b7d11d252'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the designated signer with setDesignatedSigner before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/AIplusUMintController.sol
  has: contract AIplusUMintController is
  says: the contract is named AIplusUMintController
  line: 10
  for:
  - name
- id: wl1h
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/AIplusUMintController.sol
  has: function WL1mint(address to, whitelist memory _whitelist, uint256 _amount)
  says: WL1mint takes a whitelist object with a signature
  line: 122
  for:
  - evidence-1
  - what
- id: wl1
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/AIplusUMintController.sol
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: WL1mint requires the recovered signer to equal the stored designated signer
  line: 129
  for:
  - evidence-1
  - justification
  - what
- id: wl2h
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/AIplusUMintController.sol
  has: function WL2mint(address to, whitelist memory _whitelist, uint256 _amount)
  says: WL2mint takes a whitelist object with a signature
  line: 151
  for:
  - what
- id: wl2
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/AIplusUMintController.sol
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: WL2mint requires the recovered signer to equal the stored designated signer
  line: 158
  for:
  - justification
  - what
- id: ecdsa
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/utils/WhiteListSigner.sol
  has: return ECDSAUpgradeable.recover(digest, _whitelist.signature);
  says: the signer comes from an ECDSA recovery of the signature
  lines:
  - 54
  - 57
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x521a2d32cd742601c55e08a4a3f777f7bc85ca98'
  fn: designatedSigner()(address)
  is: '0x11663c46113b6ba85926cb989e877aa386bf95a3'
  says: the stored designated signer
  for:
  - what
- id: scode
  code: '0x11663c46113b6ba85926cb989e877aa386bf95a3'
  is: empty
  says: the designated signer's account holds no code
  for:
  - what
- id: snonce
  nonce: '0x11663c46113b6ba85926cb989e877aa386bf95a3'
  is: 14
  says: the designated signer's account has sent 14 transactions
  for:
  - what
- id: owner
  call: '0x521a2d32cd742601c55e08a4a3f777f7bc85ca98'
  fn: owner()(address)
  is: '0x11663c46113b6ba85926cb989e877aa386bf95a3'
  says: the owner is the same account as the designated signer
  for:
  - action
  - what
- id: paused
  call: '0x521a2d32cd742601c55e08a4a3f777f7bc85ca98'
  fn: paused()(bool)
  is: false
  says: paused() returns false
  for:
  - notes
- id: ts
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time at the pinned block
  for:
  - what
- id: wl1t
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/AIplusUMintController.sol
  has: require(block.timestamp > WL1.startTime && block.timestamp <= WL1.endTime, "WL1 sale not active");
  says: WL1mint requires the block time to be at or before WL1's end time
  line: 134
  for:
  - what
- id: wl2t
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/AIplusUMintController.sol
  has: require(block.timestamp > WL2.startTime && block.timestamp <= WL2.endTime, "WL2 sale not active");
  says: WL2mint requires the block time to be at or before WL2's end time
  line: 163
  for:
  - what
- id: wl1v
  call: '0x521a2d32cd742601c55e08a4a3f777f7bc85ca98'
  data: '0x8a8c2a97'
  is: '0x00000000000000000000000000000000000000000000000000000000641943720000000000000000000000000000000000000000000000000000000064196da2000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003b0000000000000000000000000000000000000000000000000003ff2e795f50000'
  says: WL1 reads start 1679377266 and end 1679388066, both earlier than the block time
  for:
  - what
- id: wl2v
  call: '0x521a2d32cd742601c55e08a4a3f777f7bc85ca98'
  data: '0x3fd3f824'
  is: '0x0000000000000000000000000000000000000000000000000000000064196da200000000000000000000000000000000000000000000000000000000641997d2000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003b0000000000000000000000000000000000000000000000000003ff2e795f50000'
  says: WL2 reads start 1679388066 and end 1679398866, both earlier than the block time
  for:
  - what
- id: wl1set
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/AIplusUMintController.sol
  has: function setWL1Conditions(
  says: setWL1Conditions is the WL1 setter
  line: 253
  for:
  - what
- id: wl1own
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/AIplusUMintController.sol
  has: external onlyOwner
  says: setWL1Conditions is owner-only
  lines:
  - 253
  - 259
  for:
  - what
- id: wl1end
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/AIplusUMintController.sol
  has: WL1.endTime = _endTime;
  says: setWL1Conditions assigns a new WL1 end time
  line: 264
  for:
  - what
- id: wl2set
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/AIplusUMintController.sol
  has: function setWL2Conditions(
  says: setWL2Conditions is the WL2 setter
  line: 270
  for:
  - what
- id: wl2own
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/AIplusUMintController.sol
  has: external onlyOwner
  says: setWL2Conditions is owner-only
  lines:
  - 270
  - 276
  for:
  - what
- id: wl2end
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/AIplusUMintController.sol
  has: WL2.endTime = _endTime;
  says: setWL2Conditions assigns a new WL2 end time
  line: 281
  for:
  - what
- id: sigset
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/AIplusUMintController.sol
  has: function setDesignatedSigner(address _signer) external onlyOwner {
  says: setDesignatedSigner is owner-only
  line: 237
  for:
  - action
  - evidence-2
  - justification
- id: sigasg
  source: '0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18'
  file: contracts/AIplusUMintController.sol
  has: designatedSigner = _signer;
  says: setDesignatedSigner stores the new designated signer
  line: 239
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x521a2d32, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Both whitelist mints compare an ECDSA-recovered signer with one stored key
    that the owner can replace.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WL1mint/WL2mint require ECDSA-recovered signer == designatedSigner (source lines 129,158); signer reads code-free, nonce 14, block time after both end times, owner setters stated."
  claims: "0895e87039d6c5668c7c2aff211867a346e0a5f5ad0a356dcf13313bead60d4e"
related: []
---

## What happens

WL1mint and WL2mint recover the whitelist signature with ECDSA and require it to equal the stored designated signer. That signer reads as a code-free account with 14 transactions, and is also the owner. The block time reads after the WL1 and WL2 end times; owner setters can set new ones.

## Evidence

- [WL1mint](https://etherscan.io/address/0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18#code) requires the recovered signer to equal designatedSigner.
- [setDesignatedSigner](https://etherscan.io/address/0xda4ce608d51a515ec49ab1bd69aa6ef3f6aa8a18#code) lets the owner store a new designated signer.

## Reviewer notes

### Mechanism

Checks wl1 and wl2 compare the recovered signer with designatedSigner; ecdsa shows the recovery. signer, scode, snonce and owner read the stored key. ts, wl1v, wl2v, wl1t and wl2t give the block time and the sale end times; paused reads false.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Pause: paused reads false (check paused).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

---
id: galakticgifts-4bdb1fd0-rotate-signer-before-migrating
format: 2
title: Snapshot free-mint owner key must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The signature is compared with the stored owner, which transferOwnership can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4bdb1fd06b5c958aa33252e4b540cff3e5f7ba90'
  name: GalakticGifts
  code: verified
  code_url: https://etherscan.io/address/0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1#code
  proxy_of: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  copies: 2
  family: 0fb056deaeb71c874ca87a0de1a504fc
  upgradeable: 'yes'
  admin: '0xfe9c68190d6db940d124f680eabdeb0c23c71752'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move ownership with transferOwnership to a new account before the owner's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  file: contracts/GalakticGifts.sol
  line: 23
  has: contract GalakticGifts is GalakticBase
  says: the implementation's contract declaration line
  for:
  - name
- id: hdr
  source: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  file: contracts/GalakticGifts.sol
  line: 136
  has: function snapshotFreeMint(
  says: the signed function is snapshotFreeMint
  for:
  - what
- id: whole
  source: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  file: contracts/GalakticGifts.sol
  lines:
  - 136
  - 162
  has: ECDSAUpgradeable.recover(messageHash, signature) == owner
  says: 'the whole function body: the recovered address is compared with owner, and the body has an ECDSA recovery'
  for:
  - evidence-1
- id: cmp
  source: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  file: contracts/GalakticGifts.sol
  line: 152
  has: ECDSAUpgradeable.recover(messageHash, signature) == owner,
  says: the recovered address is compared with the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  file: contracts/GalakticGifts.sol
  line: 161
  has: _mint(msg.sender, giftIdx, amount, '');
  says: a matching signature mints the gift to the caller
  for:
  - what
- id: pause-use
  source: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  file: contracts/GalakticGifts.sol
  line: 140
  has: ) external whenNotPaused {
  says: the signed function carries the whenNotPaused modifier
  for:
  - notes
- id: pause-mod
  source: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  file: contracts/Helpers/Base.sol
  line: 37
  has: '!paused || owner == msg.sender || pausers[msg.sender],'
  says: the modifier passes when the flag is false or the caller is the owner or a pauser
  for:
  - notes
- id: time
  source: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  file: contracts/GalakticGifts.sol
  line: 144
  has: block.timestamp >= gifts[giftIdx].mintableAt,
  says: the signed function requires the gift's mintableAt to have been reached
  for:
  - notes
- id: mintable
  source: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  file: contracts/GalakticGifts.sol
  line: 148
  has: gifts[giftIdx].mintable,
  says: the signed function requires the gift's mintable flag
  for:
  - notes
- id: used
  source: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  file: contracts/GalakticGifts.sol
  line: 156
  has: '!usedSignature[signature],'
  says: the signed function requires the signature bytes not to be used before
  for:
  - notes
- id: mint-hdr
  source: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  file: contracts/GalakticGifts.sol
  line: 124
  has: ) external onlyOwner {
  says: the direct mint function is guarded by onlyOwner
  for:
  - notes
- id: mint-name
  source: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  file: contracts/GalakticGifts.sol
  line: 120
  has: function mint(
  says: the direct mint function is mint
  for:
  - notes
- id: own-mod
  source: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  file: contracts/Helpers/Base.sol
  line: 21
  has: 'require(owner == msg.sender, ''Ownable: caller is not the owner'');'
  says: onlyOwner requires the caller to be the stored owner
  for:
  - action
  - justification
- id: transfer-hdr
  source: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  file: contracts/Helpers/Base.sol
  line: 55
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership is guarded by onlyOwner
  for:
  - action
  - justification
- id: owner
  call: '0x4bdb1fd06b5c958aa33252e4b540cff3e5f7ba90'
  fn: owner()(address)
  is: '0x8fC83d5dB716d2ED579e1aB07473512BE259E78a'
  says: the stored owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x8fc83d5db716d2ed579e1ab07473512be259e78a'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x8fc83d5db716d2ed579e1ab07473512be259e78a'
  is: 101
  says: the owner account has sent 101 transactions at the block
  for:
  - what
- id: paused
  call: '0x4bdb1fd06b5c958aa33252e4b540cff3e5f7ba90'
  fn: paused()(bool)
  is: false
  says: the pause flag reads false
  for:
  - what
- id: gift1
  call: '0x4bdb1fd06b5c958aa33252e4b540cff3e5f7ba90'
  data: '0xd60659350000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000062f58aa8000000000000000000000000000000000000000000000000000000000000003c516d5a3579586935526362614834347368326534646b67386954724d31425858654a6a323966347153424a5952482f7061696e7463616e2e6a736f6e00000000'
  says: gift 1 reads mintable true, snapshot true, ggPer 5, mintableAt 1660258984
  for:
  - what
- id: counter
  call: '0x4bdb1fd06b5c958aa33252e4b540cff3e5f7ba90'
  fn: getCurrentCounter()(uint256)
  is: 1
  says: the gift counter reads 1
  for:
  - notes
- id: erc1271
  bytecode: '0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  has: '0x1626ba7e'
  absent: true
  says: the implementation's runtime code does not contain the ERC-1271 selector
  for:
  - notes
- id: impl-slot
  storage: '0x4bdb1fd06b5c958aa33252e4b540cff3e5f7ba90'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005f658e80bd7ee938fa1dcccfde76a2f47adf30d1'
  says: the proxy's implementation slot holds the implementation address
  for:
  - proxy_of
- id: admin-slot
  storage: '0x4bdb1fd06b5c958aa33252e4b540cff3e5f7ba90'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000fe9c68190d6db940d124f680eabdeb0c23c71752'
  says: the proxy's admin slot holds the admin address
  for:
  - admin
  - upgradeable
- id: upgrade-hdr
  source: '0x4bdb1fd06b5c958aa33252e4b540cff3e5f7ba90'
  file: contracts/proxy/AdminUpgradeabilityProxy.sol
  line: 88
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy has an admin-guarded upgradeTo
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x4bdb1fd0, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signature is compared with the stored owner, which transferOwnership
    can replace. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: snapshotFreeMint (GalakticGifts.sol:136-162) mints when ECDSA recovery == owner (line 152); owner read with no code, nonce 101; pause false; guards stated; transferOwnership onlyOwner."
  claims: "fa43b98dd15bc2ab11b66ee8d51476c1ad795597ef2e1dce678fb327337b10fd"
related: []
---

## What happens

snapshotFreeMint mints to the caller when its signature recovers to the stored owner. The owner is an address with no code that has sent 101 transactions. The pause flag reads false; gift 1 reads mintable true.

## Evidence

- [snapshotFreeMint](https://etherscan.io/address/0x5f658e80bd7ee938fa1dcccfde76a2f47adf30d1#code) compares the recovered address with the owner.

## Reviewer notes

### Mechanism

whole: the function recovers the signature with ECDSA and compares the recovered address with owner (cmp), then mints to the caller (act). Guards read: pause-use, pause-mod, paused, time, mintable, gift1, used. Setter: transfer-hdr with own-mod.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch for an owner with code: whole shows the function body; erc1271 shows the selector absent from the implementation's code.
- Ruled out: Direct twin: mint-hdr, mint-name show an owner-guarded mint.

### Questions

- Whether any signature bytes were already used (usedSignature is keyed by caller-supplied bytes) and which gift ids a signature can name were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

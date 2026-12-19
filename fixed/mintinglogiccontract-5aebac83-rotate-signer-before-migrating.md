---
id: mintinglogiccontract-5aebac83-rotate-signer-before-migrating
format: 2
title: Stored signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the stored signer moves to real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5aebac83989ddefa5c48977183b192ffffc6338c'
  name: mintingLogicContract
  code: verified
  code_url: https://etherscan.io/address/0x039205adc5d334916633212b52a76352ef3dac4b#code
  proxy_of: '0x039205adc5d334916633212b52a76352ef3dac4b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5ce936dc75dd2ce0739cce4feb848615c7312444'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the designated signer with setDesignatedSigner before moving its account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0x5aebac83989ddefa5c48977183b192ffffc6338c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000039205adc5d334916633212b52a76352ef3dac4b'
  says: the proxy's EIP-1967 implementation slot holds the implementation address
  for:
  - notes
- id: verify
  source: '0x039205adc5d334916633212b52a76352ef3dac4b'
  file: contracts/utils/WhiteListSigner.sol
  says: _verify recovers the signer of the signed digest with ECDSAUpgradeable.recover
  has: return ECDSAUpgradeable.recover(digest, _whitelist.signature);
  lines:
  - 52
  - 55
  for:
  - justification
  - what
- id: ec
  source: '0x039205adc5d334916633212b52a76352ef3dac4b'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  says: tryRecover, in full, returns the ecrecover result
  has: address signer = ecrecover(hash, v, r, s);
  lines:
  - 132
  - 158
  for:
  - justification
  - what
- id: cmp
  source: '0x039205adc5d334916633212b52a76352ef3dac4b'
  file: contracts/mintingLogicContract.sol
  says: mintMasterList requires the recovered signer to equal designatedSigner
  has: require (getSigner(_signature) == designatedSigner, "Incorrect signature");
  lines:
  - 82
  - 89
  for:
  - evidence-1
  - justification
  - what
- id: cmp2
  source: '0x039205adc5d334916633212b52a76352ef3dac4b'
  file: contracts/mintingLogicContract.sol
  says: mintReserveList requires the recovered signer to equal designatedSigner
  has: require (getSigner(_signature) == designatedSigner, "Incorrect signature");
  lines:
  - 123
  - 131
  for:
  - what
- id: setter
  source: '0x039205adc5d334916633212b52a76352ef3dac4b'
  file: contracts/mintingLogicContract.sol
  says: setDesignatedSigner replaces the signer and carries onlyOwner
  has: function setDesignatedSigner(address _signer) external onlyOwner {
  lines:
  - 78
  - 80
  for:
  - action
  - justification
  - what
- id: guard
  source: '0x039205adc5d334916633212b52a76352ef3dac4b'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  says: the owner check compares the caller with owner()
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  lines:
  - 55
  - 57
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x5aebac83989ddefa5c48977183b192ffffc6338c'
  fn: designatedSigner()(address)
  is: '0x0FF1f05f6405df77B7bB9edeEe227c0C8fc51ed3'
  says: the stored signer reads this address
  for:
  - action
  - what
- id: owner
  call: '0x5aebac83989ddefa5c48977183b192ffffc6338c'
  fn: owner()(address)
  is: '0x0FF1f05f6405df77B7bB9edeEe227c0C8fc51ed3'
  says: the owner reads the same address as the signer
  for:
  - action
  - justification
  - what
- id: scode
  code: '0x0ff1f05f6405df77b7bb9edeee227c0c8fc51ed3'
  is: empty
  says: the signer holds no code
  for:
  - action
  - what
- id: snonce
  nonce: '0x0ff1f05f6405df77b7bb9edeee227c0c8fc51ed3'
  min: 1
  says: the signer has sent transactions
  for:
  - notes
- id: pub
  call: '0x5aebac83989ddefa5c48977183b192ffffc6338c'
  fn: isPublicMinting()(bool)
  is: 'false'
  says: the public minting flag reads false
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5aebac83989ddefa5c48977183b192ffffc6338c'
  is: '0'
  says: its ETH balance reads 0
  for:
  - notes
- id: gate1
  source: '0x039205adc5d334916633212b52a76352ef3dac4b'
  file: contracts/mintingLogicContract.sol
  line: 108
  has: if (masterList.masterListMintingCount >= 1) {
  says: a single mintMasterList mint needs the master list count to be at least 1
  for:
  - what
- id: gate2
  source: '0x039205adc5d334916633212b52a76352ef3dac4b'
  file: contracts/mintingLogicContract.sol
  line: 128
  has: require (reserveList.reserveListMintingCount >= _amount, "Minting limit over");
  says: mintReserveList needs the reserve list count to be at least the amount
  for:
  - what
- id: mcount
  call: '0x5aebac83989ddefa5c48977183b192ffffc6338c'
  fn: masterList()(uint256,uint256,uint256,uint256,uint256)
  is:
  - '1'
  - '1'
  - '100000000000000000'
  - '5000'
  - '1671436727'
  says: the master list count reads 5000
  for:
  - what
- id: rcount
  call: '0x5aebac83989ddefa5c48977183b192ffffc6338c'
  fn: reserveList()(uint256,uint256,uint256,uint256)
  is:
  - '2'
  - '3500'
  - '100000000000000000'
  - '1671436727'
  says: the reserve list count reads 3500
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5aebac83, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the stored signer moves to real code; the owner can replace
    it first.; the refuter was agree, with no objections. The wording the refuter or reviewer remarked on was fixed
    by the author after that answer and the reviewer accepts it later, so no new refuter was run.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: cmp/cmp2 (mintingLogicContract.sol:82-131) compare the ECDSA signer with designatedSigner; setter/guard show the owner replaces it; mcount 5000, rcount 3500, gates at 108/128 state live."
  claims: "7674864181fb1cdfabd6898a6b1806c5d22a740c631c5a03354452bf171bd55e"
related: []
---

## What happens

mintMasterList and mintReserveList recover a signer with ECDSA and require it to equal designatedSigner. The signer and the owner read the same address, which holds no code. The master list count reads 5000 and the reserve list count 3500. The owner replaces the signer with setDesignatedSigner.

## Evidence

- [mintMasterList](https://etherscan.io/address/0x039205adc5d334916633212b52a76352ef3dac4b#code) requires getSigner(_signature) to equal designatedSigner.

## Reviewer notes

### Mechanism

verify: _verify ends in ECDSAUpgradeable.recover. ec: tryRecover returns the ecrecover result. cmp, cmp2: both mint functions compare it with designatedSigner. setter, guard: setDesignatedSigner carries onlyOwner, whose check compares the caller with owner().

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: impl: the proxy's implementation slot holds the source address.
- Ruled out: pub: the public minting flag reads false.
- Ruled out: bal: the ETH balance reads 0.
- Ruled out: gate1, gate2: the source lines the counts are compared in.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

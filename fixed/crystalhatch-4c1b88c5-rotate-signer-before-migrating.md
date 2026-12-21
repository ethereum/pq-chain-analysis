---
id: crystalhatch-4c1b88c5-rotate-signer-before-migrating
format: 2
title: Trusted signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures from the stored signer stop counting if its account takes real code; the owner can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c1b88c5326bd782aafa019cd518550ba20a3da1'
  name: CrystalHatch
  code: verified
  code_url: https://etherscan.io/address/0x0ab2839961f55185501aec13aa7c4612796c7856#code
  proxy_of: '0x0ab2839961f55185501aec13aa7c4612796c7856'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa529c9e0a4ea973848ba7a335df2ddbed97daacf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with setTrustedSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x0ab2839961f55185501aec13aa7c4612796c7856'
  file: contracts/crystal-hatch/CrystalHatch.sol
  line: 12
  has: contract CrystalHatch is
  says: the implementation's contract is declared with this name
  for:
  - name
- id: impl
  storage: '0x4c1b88c5326bd782aafa019cd518550ba20a3da1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000ab2839961f55185501aec13aa7c4612796c7856'
  says: the EIP-1967 implementation slot holds the implementation address
  for:
  - proxy_of
- id: admin
  storage: '0x4c1b88c5326bd782aafa019cd518550ba20a3da1'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000a529c9e0a4ea973848ba7a335df2ddbed97daacf'
  says: the EIP-1967 admin slot holds the admin address
  for:
  - admin
  - upgradeable
- id: signer-decl
  source: '0x0ab2839961f55185501aec13aa7c4612796c7856'
  file: contracts/crystal-hatch/CrystalHatch.sol
  line: 18
  has: address public trustedSigner;
  says: the stored signer is the public variable trustedSigner
  for:
  - what
- id: hatch-header
  source: '0x0ab2839961f55185501aec13aa7c4612796c7856'
  file: contracts/crystal-hatch/CrystalHatch.sol
  line: 87
  has: function hatch(
  says: hatch takes a signature and an expiry
  for:
  - what
- id: soft-header
  source: '0x0ab2839961f55185501aec13aa7c4612796c7856'
  file: contracts/crystal-hatch/CrystalHatch.sol
  line: 61
  has: function hatchSoftminted(
  says: hatchSoftminted takes a signature and an expiry
  for:
  - what
- id: hatch-body
  source: '0x0ab2839961f55185501aec13aa7c4612796c7856'
  file: contracts/crystal-hatch/CrystalHatch.sol
  lines:
  - 87
  - 110
  has: signatureVerification(
  says: hatch calls signatureVerification and requires it to return true
  for:
  - what
- id: soft-body
  source: '0x0ab2839961f55185501aec13aa7c4612796c7856'
  file: contracts/crystal-hatch/CrystalHatch.sol
  lines:
  - 61
  - 84
  has: signatureVerification(
  says: hatchSoftminted calls signatureVerification and requires it to return true
  for:
  - what
- id: sigfn
  source: '0x0ab2839961f55185501aec13aa7c4612796c7856'
  file: contracts/crystal-hatch/CrystalHatch.sol
  lines:
  - 156
  - 187
  has: ecrecover(
  says: signatureVerification recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0ab2839961f55185501aec13aa7c4612796c7856'
  file: contracts/crystal-hatch/CrystalHatch.sol
  line: 178
  has: trustedSigner ==
  says: the recovered address is compared with trustedSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0ab2839961f55185501aec13aa7c4612796c7856'
  file: contracts/crystal-hatch/CrystalHatch.sol
  line: 179
  has: ecrecover(
  says: the signature is passed to ecrecover
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x0ab2839961f55185501aec13aa7c4612796c7856'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation dispatches no isValidSignature(bytes32,bytes) selector
  for:
  - justification
  - what
- id: setter
  source: '0x0ab2839961f55185501aec13aa7c4612796c7856'
  file: contracts/crystal-hatch/CrystalHatch.sol
  line: 221
  has: function setTrustedSigner(address _trustedSigner) external onlyOwner {
  says: setTrustedSigner carries onlyOwner
  for:
  - action
  - evidence-2
  - justification
- id: modifier
  source: '0x0ab2839961f55185501aec13aa7c4612796c7856'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 49
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - evidence-2
- id: owner
  call: '0x4c1b88c5326bd782aafa019cd518550ba20a3da1'
  fn: owner()(address)
  is: '0xe0d4fec206b035dc5e6a331dc4d196b094842208'
  says: the owner address
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xe0d4fec206b035dc5e6a331dc4d196b094842208'
  is: empty
  says: the owner's account holds no code
  for:
  - action
  - evidence-2
- id: signer
  call: '0x4c1b88c5326bd782aafa019cd518550ba20a3da1'
  fn: trustedSigner()(address)
  is: '0x350e6a2b55455417308aac9578423b713ef2c159'
  says: the stored signer
  for:
  - what
- id: scode
  code: '0x350e6a2b55455417308aac9578423b713ef2c159'
  is: empty
  says: the stored signer's account holds no code
  for:
  - what
- id: snonce
  nonce: '0x350e6a2b55455417308aac9578423b713ef2c159'
  is: 0
  says: the stored signer's account has sent no transaction
  for:
  - what
- id: whennotpaused
  source: '0x0ab2839961f55185501aec13aa7c4612796c7856'
  file: contracts/crystal-hatch/CrystalHatch.sol
  line: 91
  has: whenNotPaused
  says: hatch carries whenNotPaused
  for:
  - what
- id: paused
  call: '0x4c1b88c5326bd782aafa019cd518550ba20a3da1'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: cap-line
  source: '0x0ab2839961f55185501aec13aa7c4612796c7856'
  file: contracts/crystal-hatch/CrystalHatch.sol
  line: 93
  has: ++numOfHatches < maxNumOfHatches
  says: hatch requires the counter after incrementing to be below the maximum
  for:
  - what
- id: hatches
  call: '0x4c1b88c5326bd782aafa019cd518550ba20a3da1'
  fn: numOfHatches()(uint256)
  is: 98
  says: numOfHatches reads 98
  for:
  - what
- id: maxhatches
  call: '0x4c1b88c5326bd782aafa019cd518550ba20a3da1'
  fn: maxNumOfHatches()(uint256)
  is: 1000
  says: maxNumOfHatches reads 1000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x4c1b88c5, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures from the stored signer stop counting if its account takes real
    code; the owner can replace it first. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: compare (CrystalHatch.sol:178) matches ecrecover to trustedSigner 0x350e\u2026c159 (no code, nonce 0); setTrustedSigner is onlyOwner (owner has no code); paused false, 98 of 1000 hatches."
  claims: "4dd9d63624f5e30344f6751eb29d3d064a927a01ed9c8960df0151eac7cb13a6"
related: []
---

## What happens

Hatching needs a signature that recovers to the stored trusted signer. That signer's account holds no code and has sent no transaction. A signer whose account takes real code stops counting. The contract is not paused and reads 98 hatches of a 1000 maximum.

## Evidence

- [The signature check](https://etherscan.io/address/0x0ab2839961f55185501aec13aa7c4612796c7856#code) compares the recovered address with the stored signer.
- [The setter](https://etherscan.io/address/0x0ab2839961f55185501aec13aa7c4612796c7856#code) carries onlyOwner; the owner's account holds no code.

## Reviewer notes

### Mechanism

hatch-body and soft-body show both hatch functions requiring signatureVerification; sigfn, compare and recover show the signature recovered with ecrecover and the result compared with trustedSigner; setter and modifier show the owner-only replacement; owner and ownercode show the owner and that its account holds no code; signer, scode and snonce show the stored signer and its account state; paused, whennotpaused, cap-line, hatches and maxhatches show the guards read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271 looks for the isValidSignature(bytes32,bytes) selector in the implementation and finds none.

### Questions

- The expiry argument and the token a caller burns are caller inputs; they were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

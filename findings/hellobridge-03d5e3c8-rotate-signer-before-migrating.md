---
id: hellobridge-03d5e3c8-rotate-signer-before-migrating
format: 2
title: Bridge withdrawal signers must rotate keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Claims match two ECDSA-recovered signers to stored addresses; owner-only setters replace them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f'
  name: HelloBridge
  code: verified
  code_url: https://etherscan.io/address/0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f#code
  copies: 3
  family: 36c3d8f5ba4485a5e684798eeb14ace1
  admin: '0xc2285a8c0408d47e3b5e611ca3db078d51af3259'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f'
  file: contracts/HelloBridge.sol
  line: 34
  has: contract HelloBridge is Ownable(msg.sender)
  says: the contract is named HelloBridge
  for:
  - name
- id: rec
  source: '0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f'
  file: contracts/HelloBridge.sol
  line: 216
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - what
- id: claim1
  source: '0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f'
  file: contracts/HelloBridge.sol
  line: 333
  has: if (recoverSigner(ethSignedHash, signature1) != withdrawSigner1)
  says: the first recovered address is compared with withdrawSigner1
  for:
  - evidence-1
  - justification
  - what
- id: claim2
  source: '0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f'
  file: contracts/HelloBridge.sol
  line: 337
  has: if (recoverSigner(ethSignedHash, signature2) != withdrawSigner2)
  says: the second recovered address is compared with withdrawSigner2
  for:
  - evidence-1
  - justification
  - what
- id: cpausesrc
  source: '0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f'
  file: contracts/HelloBridge.sol
  line: 314
  has: if (claimPaused) _revert(Paused.selector);
  says: claimFromChain reverts when claimPaused is set
  for:
  - what
- id: cpause
  call: '0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f'
  fn: claimPaused()(bool)
  is: false
  says: claimPaused reads false
  for:
  - what
- id: set1
  source: '0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f'
  file: contracts/HelloBridge.sol
  line: 362
  has: function setWithdrawSigner(address _withdrawSigner) external onlyOwner
  says: setWithdrawSigner is owner-only
  for:
  - justification
  - what
- id: set2
  source: '0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f'
  file: contracts/HelloBridge.sol
  line: 370
  has: function setWithdrawSigner2(address _withdrawSigner2) external onlyOwner
  says: setWithdrawSigner2 is owner-only
  for:
  - justification
  - what
- id: no1271
  selector: '0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the runtime code has no isValidSignature selector
  for:
  - notes
- id: w1
  call: '0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f'
  fn: withdrawSigner1()(address)
  is: '0x2B68B27f36B1c44eC6C878A83C8a3F919C1D07E0'
  says: the first stored signer
  for:
  - what
- id: w2
  call: '0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f'
  fn: withdrawSigner2()(address)
  is: '0xC52DD6a52400763AF5673633C4887c9d643AA6a5'
  says: the second stored signer
  for:
  - what
- id: s1code
  code: '0x2b68b27f36b1c44ec6c878a83c8a3f919c1d07e0'
  is: empty
  says: the first signer has no code
  for:
  - what
- id: s2code
  code: '0xc52dd6a52400763af5673633c4887c9d643aa6a5'
  is: empty
  says: the second signer has no code
  for:
  - what
- id: s1n
  nonce: '0x2b68b27f36b1c44ec6c878a83c8a3f919c1d07e0'
  is: 0
  says: the first signer has sent no transaction
  for:
  - what
- id: s2n
  nonce: '0xc52dd6a52400763af5673633c4887c9d643aa6a5'
  is: 0
  says: the second signer has sent no transaction
  for:
  - what
- id: own
  call: '0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f'
  fn: owner()(address)
  is: '0xC2285a8c0408d47e3B5E611CA3DB078D51AF3259'
  says: the owner address
  for:
  - notes
- id: ownercode
  code: '0xc2285a8c0408d47e3b5e611ca3db078d51af3259'
  is: contract
  says: the owner has code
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
- who: r-0x03d5e3c8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording (minor): the card does not say the bridge holds about 392,447 HELLO tokens (unpriced), nor
    that the owner is a 2-signer-threshold contract; not wrong, only unstated'
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Claims match two ECDSA-recovered signers to stored addresses; owner-only
    setters replace them. (candidate); the refuter was agree, with these remarks the reader accepted as wording
    or stated limits: wording (minor): the card does not say the bridge holds about 392,447 HELLO tokens (unpriced),
    nor that the owner is a 2-signer-threshold contract; not wrong, only unstated.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimFromChain (HelloBridge.sol:308-337) compares two ecrecover results with withdrawSigner1/2; setters onlyOwner (362,370); signers no code, nonce 0; claimPaused false."
  claims: "2de70dc9884819127a3be221c456dc3669a1f60b0a762917642f8fcfdea9282a"
related: []
---

## What happens

Claiming from another chain needs two signatures that ECDSA-recover to the two stored withdrawal signers. Both signers read as accounts with no code and no sent transactions; the claim pause flag reads false. Each signer has an owner-only setter.

## Evidence

- [claimFromChain](https://etherscan.io/address/0x03d5e3c80ad9cfbf9db8bbd906d2dac7c1230a9f#code) compares each recovered address with a stored signer.

## Reviewer notes

### Mechanism

claimFromChain recovers each of two signatures with ecrecover (check rec) and compares the results with withdrawSigner1 and withdrawSigner2 (claim1, claim2). The setters are owner-only (set1, set2).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 branch: the isValidSignature selector is absent from the runtime code (no1271).

### Questions

- How the owner, an account with code (ownercode), reaches the signer setters is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

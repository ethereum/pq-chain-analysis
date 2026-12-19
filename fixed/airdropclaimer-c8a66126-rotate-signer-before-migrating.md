---
id: airdropclaimer-c8a66126-rotate-signer-before-migrating
format: 2
title: Claim signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: claimReward recovers the signature with ECDSA and compares it to signerAddress, which setSigner can
  replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8a66126189b99d6cf7c6e25182737324246c57a'
  name: AirdropClaimer
  code: verified
  code_url: https://etherscan.io/address/0xc8a66126189b99d6cf7c6e25182737324246c57a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x84ae5ca286019cd16547a8667f78700cb55e0769'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner to replace the signer key before that key's account takes real code.
evidence_level: source
checks:
- id: cname
  source: '0xc8a66126189b99d6cf7c6e25182737324246c57a'
  file: contracts/AirdropClaimer.sol
  line: 10
  has: contract AirdropClaimer is
  says: the contract is named AirdropClaimer
  for:
  - name
- id: claim
  source: '0xc8a66126189b99d6cf7c6e25182737324246c57a'
  file: contracts/AirdropClaimer.sol
  line: 43
  has: function claimReward(
  says: claimReward is the signed function
  for:
  - evidence-1
- id: recover
  source: '0xc8a66126189b99d6cf7c6e25182737324246c57a'
  file: contracts/AirdropClaimer.sol
  line: 61
  has: address recoveredSigner = hash.recover(signature);
  says: the signature is recovered with ECDSA recover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xc8a66126189b99d6cf7c6e25182737324246c57a'
  file: contracts/AirdropClaimer.sol
  line: 62
  has: require(recoveredSigner == signerAddress, "Invalid signature");
  says: the recovered address must equal signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc8a66126189b99d6cf7c6e25182737324246c57a'
  file: contracts/AirdropClaimer.sol
  line: 34
  has: function setSigner(address _newSigner) external onlyOwner
  says: setSigner is guarded by onlyOwner
  for:
  - action
  - justification
  - what
- id: setter2
  source: '0xc8a66126189b99d6cf7c6e25182737324246c57a'
  file: contracts/AirdropClaimer.sol
  line: 36
  has: signerAddress = _newSigner;
  says: setSigner stores the new signer
  for:
  - what
- id: owner
  call: '0xc8a66126189b99d6cf7c6e25182737324246c57a'
  fn: owner()(address)
  is: '0x84Ae5ca286019cD16547A8667F78700cb55e0769'
  says: owner() reads this address
  for:
  - action
- id: signer
  call: '0xc8a66126189b99d6cf7c6e25182737324246c57a'
  fn: signerAddress()(address)
  is: '0x3AD6e669da8519Fa940b9b33c7467dF37700737a'
  says: signerAddress reads this address
  for:
  - what
- id: signercode
  code: '0x3ad6e669da8519fa940b9b33c7467df37700737a'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0x3ad6e669da8519fa940b9b33c7467df37700737a'
  is: 0
  says: the signer account nonce reads 0
  for:
  - what
- id: active
  call: '0xc8a66126189b99d6cf7c6e25182737324246c57a'
  fn: isAirdropActive()(bool)
  is: 'false'
  says: isAirdropActive reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xc8a66126, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: claimReward recovers the signature with ECDSA and compares it to signerAddress,
    which setSigner can replace.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimReward (AirdropClaimer.sol:61-62) recovers with ECDSA and requires equality with signerAddress; setSigner (l.34-36, onlyOwner) replaces it; signer and isAirdropActive reads match."
  claims: "642cf1ad91edf31285e0bc6c9465815e2a4f6287ec048477bc1839d0febc07f4"
related: []
---

## What happens

claimReward recovers the signature with recover and requires it to equal signerAddress. setSigner, guarded by onlyOwner, replaces signerAddress. signerAddress reads an account with no code and nonce 0; isAirdropActive reads false.

## Evidence

- [claimReward](https://etherscan.io/address/0xc8a66126189b99d6cf7c6e25182737324246c57a#code) recovers the signer and compares it to signerAddress.

## Reviewer notes

### Mechanism

recover and compare: claimReward recovers and requires equality with signerAddress. setter and setter2: setSigner replaces it under onlyOwner. owner: the owner() read. signer, signercode, signernonce, active: the state read at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

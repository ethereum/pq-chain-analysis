---
id: kyccrowdsale-56a9a9b7-rotate-signer-before-migrating
format: 2
title: KYC purchase signature is checked against one stored signer
status: candidate
severity: INFORMATIONAL
justification: The signed purchase trusts one stored key; setSignerAddress carries the onlyOwner modifier.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56a9a9b7de3f4a6ffe1f61319aa33b49ede13590'
  name: KYCCrowdsale
  code: verified
  code_url: https://etherscan.io/address/0x56a9a9b7de3f4a6ffe1f61319aa33b49ede13590#code
  copies: 2
  family: 0822ae39fc7308e44d97716dd4b0aa17
  admin: '0x7bb187351421c3affda57c7a5132e304f73167c8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: hdr
  source: '0x56a9a9b7de3f4a6ffe1f61319aa33b49ede13590'
  file: KYCCrowdsale.sol
  line: 939
  has: function buyWithKYCData(bytes dataframe
  says: the signed purchase function header
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x56a9a9b7de3f4a6ffe1f61319aa33b49ede13590'
  file: KYCCrowdsale.sol
  line: 960
  has: require(ecrecover(hash, v, r, s) == signerAddress);
  says: the recovered address is compared with signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: decl
  source: '0x56a9a9b7de3f4a6ffe1f61319aa33b49ede13590'
  file: KYCCrowdsale.sol
  line: 922
  has: address public signerAddress;
  says: signerAddress is a stored address
  for:
  - what
- id: setter
  source: '0x56a9a9b7de3f4a6ffe1f61319aa33b49ede13590'
  file: KYCCrowdsale.sol
  line: 985
  has: function setSignerAddress(address _signerAddress) onlyOwner {
  says: setSignerAddress carries onlyOwner
  for:
  - justification
- id: name
  source: '0x56a9a9b7de3f4a6ffe1f61319aa33b49ede13590'
  file: KYCCrowdsale.sol
  line: 919
  has: contract KYCCrowdsale is
  says: the contract declaration
  for:
  - name
- id: buycall
  source: '0x56a9a9b7de3f4a6ffe1f61319aa33b49ede13590'
  file: KYCCrowdsale.sol
  line: 968
  has: buyTokens(msg.sender, customerId, tokensTotal)
  says: the signed branch calls buyTokens
  for:
  - what
- id: buy
  source: '0x56a9a9b7de3f4a6ffe1f61319aa33b49ede13590'
  file: KYCCrowdsale.sol
  lines:
  - 414
  - 419
  has: if(getState() == State.PreFunding) {
  says: buyTokens tests getState against PreFunding, then Funding (line 419)
  for:
  - what
- id: buy-else
  source: '0x56a9a9b7de3f4a6ffe1f61319aa33b49ede13590'
  file: KYCCrowdsale.sol
  lines:
  - 419
  - 425
  has: // Unwanted state
  says: the else branch of that test throws
  for:
  - what
- id: enum
  source: '0x56a9a9b7de3f4a6ffe1f61319aa33b49ede13590'
  file: KYCCrowdsale.sol
  line: 342
  has: enum State{Unknown, Preparing, PreFunding, Funding, Success
  says: state 4 is Success
  for:
  - what
- id: state
  call: '0x56a9a9b7de3f4a6ffe1f61319aa33b49ede13590'
  fn: getState()(uint8)
  is: 4
  says: getState reads 4 at the block
  for:
  - what
- id: signer
  call: '0x56a9a9b7de3f4a6ffe1f61319aa33b49ede13590'
  fn: signerAddress()(address)
  is: '0x8f0b56f2bee0c22d2568ef949cbc6bc1594c6278'
  says: the stored signer at the block
  for:
  - justification
  - what
- id: signer-code
  code: '0x8f0b56f2bee0c22d2568ef949cbc6bc1594c6278'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0x8f0b56f2bee0c22d2568ef949cbc6bc1594c6278'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: owner
  call: '0x56a9a9b7de3f4a6ffe1f61319aa33b49ede13590'
  fn: owner()(address)
  is: '0x7bb187351421c3affda57c7a5132e304f73167c8'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x7bb187351421c3affda57c7a5132e304f73167c8'
  is: contract
  says: the owner account holds code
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
- who: r-0x56a9a9b7, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording: what-3 could say the owner can still reopen the sale (finalized false); action left empty'
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed purchase trusts one stored key; setSignerAddress carries the
    onlyOwner modifier. (candidate); the refuter was agree, with these remarks the reader accepted as wording or
    stated limits: wording: what-3 could say the owner can still reopen the sale (finalized false); action left
    empty.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a source or call check: ecrecover compared with signerAddress (line 960), stored signer read with no code and nonce 0, buyTokens else branch throws (lines 419-425, source read), getState reads 4 = Success (enum line 342). Candidate states what it reads and keeps the owner-contract and early-participant questions open."
  claims: "922832ef8717425b4c8d558d429d8458ab613d14b18edb52c7118a6184b83e4d"
related: []
---

## What happens

buyWithKYCData compares the address ecrecover returns with signerAddress. signerAddress reads an account with no code and no sent transactions. buyTokens throws unless getState is PreFunding or Funding; getState reads Success.

## Evidence

- [buyWithKYCData](https://etherscan.io/address/0x56a9a9b7de3f4a6ffe1f61319aa33b49ede13590#code) compares the recovered address with signerAddress.

## Reviewer notes

### Mechanism

hdr and ecr: buyWithKYCData recovers with ecrecover and compares with signerAddress (decl). setter: setSignerAddress has the onlyOwner modifier. signer, signer-code, signer-nonce: the stored signer reads an account with no code and nonce 0. buycall, buy, buy-else, state, enum: the signed branch calls buyTokens, which tests getState against two values and has an else branch; getState reads 4 (Success).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: owner-code: the owner account holds code, so how it reaches setSignerAddress is not read.

### Questions

- The owner (read by the owner check) holds code; how it reaches the onlyOwner setter is not read.
- The early-participant branch of buyWithKYCData (no signature) is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

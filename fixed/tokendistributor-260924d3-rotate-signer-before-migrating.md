---
id: tokendistributor-260924d3-rotate-signer-before-migrating
format: 2
title: Claim signer must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims fail once the signer's account has real code; the operator can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x260924d36380cadf882d1a1514fba2eae26bbb91'
  name: TokenDistributor
  code: verified
  code_url: https://etherscan.io/address/0x260924d36380cadf882d1a1514fba2eae26bbb91#code
  copies: 12
  family: ef167be567ecbb60d5b275ad49b31445
  upgradeable: 'no'
  admin: '0xa883b2753df16010d412754b8841f4aa82c81bf7'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Use setSigner to replace the claim signer before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x260924d36380cadf882d1a1514fba2eae26bbb91'
  file: src/TokenDistributor.sol
  line: 286
  has: if (ECDSA.recover(digest, signature) != _signer) revert InvalidSignature();
  says: claim pays only when the signature recovers the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: batch
  source: '0x260924d36380cadf882d1a1514fba2eae26bbb91'
  file: src/TokenDistributor.sol
  line: 337
  has: if (ECDSA.recover(digest, signature) != _signer) revert InvalidSignature();
  says: batchClaim pays only when the signature recovers the stored signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0x260924d36380cadf882d1a1514fba2eae26bbb91'
  file: src/TokenDistributor.sol
  lines:
  - 190
  - 194
  has: function setSigner(address _signer) external onlyOperator {
  says: the operator replaces the signer, never with the zero address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyop
  source: '0x260924d36380cadf882d1a1514fba2eae26bbb91'
  file: src/TokenDistributor.sol
  line: 151
  has: if (msg.sender != operator) revert OnlyOperator();
  says: only the operator can call the operator functions
  for:
  - action
  - evidence-1
  - justification
  - what
- id: settime
  source: '0x260924d36380cadf882d1a1514fba2eae26bbb91'
  file: src/TokenDistributor.sol
  lines:
  - 206
  - 208
  has: function setTime(uint256 _startTime, uint256 _duration) external onlyOperator {
  says: the operator sets the claim window, starting in the future
  for:
  - what
- id: validate
  source: '0x260924d36380cadf882d1a1514fba2eae26bbb91'
  file: src/TokenDistributor.sol
  lines:
  - 385
  - 388
  has: if (_signer == ZERO_ADDRESS) revert SignerNotSet();
  says: a claim reverts while no signer is set, and while no start time is set
  for:
  - evidence-2
  - what
- id: withdraw
  source: '0x260924d36380cadf882d1a1514fba2eae26bbb91'
  file: src/TokenDistributor.sol
  lines:
  - 173
  - 181
  has: if (block.timestamp <= endTime) revert InvalidTime();
  says: the owner withdraws the balance whenever no claim window is running
  for:
  - whose
- id: signer0
  call: '0x260924d36380cadf882d1a1514fba2eae26bbb91'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set
  for:
  - evidence-2
  - what
- id: start0
  call: '0x260924d36380cadf882d1a1514fba2eae26bbb91'
  fn: startTime()(uint64)
  is: 0
  says: no claim window is set
  for:
  - evidence-2
  - what
- id: end0
  call: '0x260924d36380cadf882d1a1514fba2eae26bbb91'
  fn: endTime()(uint64)
  is: 0
  says: no claim window end is set, so the owner can withdraw now
  for:
  - whose
- id: operator
  call: '0x260924d36380cadf882d1a1514fba2eae26bbb91'
  fn: operator()(address)
  is: '0x7a39c61adbd6d4767d858da6ce2ae3253780ea2e'
  says: the operator that sets the signer and the window
  for:
  - action
  - what
- id: opcode
  code: '0x7a39c61adbd6d4767d858da6ce2ae3253780ea2e'
  is: empty
  says: the operator is an account without code
  for:
  - justification
  - what
- id: opnonce
  nonce: '0x7a39c61adbd6d4767d858da6ce2ae3253780ea2e'
  min: 110
  says: the operator account has sent 110 transactions, so it is live
  for:
  - justification
  - what
- id: owner
  call: '0x260924d36380cadf882d1a1514fba2eae26bbb91'
  fn: owner()(address)
  is: '0xa883b2753df16010d412754b8841f4aa82c81bf7'
  says: the owner that withdraws the balance
  for:
  - whose
- id: token
  call: '0x260924d36380cadf882d1a1514fba2eae26bbb91'
  fn: token()(address)
  is: '0x812ba41e071c7b7fa4ebcfb62df5f45f6fa853ee'
  says: the token it distributes
  for:
  - what
- id: bal
  call: '0x812ba41e071c7b7fa4ebcfb62df5f45f6fa853ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x260924d36380cadf882d1a1514fba2eae26bbb91'
  is: 1000000000
  says: it holds one Neiro (9 decimals)
  for:
  - whose
- id: sym
  call: '0x812ba41e071c7b7fa4ebcfb62df5f45f6fa853ee'
  fn: symbol()(string)
  is: Neiro
  says: the distributed token is Neiro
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
- who: r-260924d3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenDistributor: claims pay only on an ECDSA signature from the stored signer, which the operator
    replaces with setSigner. PQ-17 notice, INFORMATIONAL from LOW. Dormant: signer and start time were never set,
    so no claim has paid; the live operator can set both. Holds 1 Neiro the owner can withdraw. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires the stored signer, settable only by the owner's setSigner; signer and start time unset at the block; operator live"
  claims: "85c2cca659e7762e5c7720ae0339f02f8fa487f778844ec2ade24ca075c31d6d"
related: []
---

## What happens

It pays Neiro to users who show a claim signed by a stored signer key, which the operator can replace. No signer or claim window is set yet, so no claim can succeed; the live operator can set both. A signer whose account takes real code stops signing claims; an EIP-7702 delegation still works.

## Evidence

- [claim and batchClaim](https://etherscan.io/address/0x260924d36380cadf882d1a1514fba2eae26bbb91#code) pay only when ECDSA recovers the stored signer; the operator replaces it with setSigner.
- [signer and startTime](https://etherscan.io/address/0x260924d36380cadf882d1a1514fba2eae26bbb91#readContract) are both zero, so every claim reverts before a signature is checked.

## Reviewer notes

### Mechanism

claim (lines 250-298) and batchClaim (lines 312-340) call _validateClaim (lines 384-391), which reverts when the stored signer is zero or the start time is unset, then hash the EIP-712 message and require ECDSA.recover(digest, signature) to equal the stored signer (lines 286 and 337); tokens go to the user named in the message. setSigner (lines 190-194) is onlyOperator and refuses the zero address; operator is immutable (line 69), an account without code with nonce 110. At the block signer() and startTime() return zero: since setSigner refuses zero and setTime needs a future start, neither was ever set, so no claim has ever been paid. The operator can set both at any time, after which the notice applies: once the signer's account has real code, ECDSA.recover no longer returns it and every claim reverts with InvalidSignature until the operator sets a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for the signer: claim and batchClaim use only ECDSA.recover (lines 286, 337).
- Ruled out: a closed path: the signer is unset, but the operator is an account without code that has sent 110 transactions and can call setSigner and setTime.
- Ruled out: a direct path for users: none; the owner's withdraw (lines 173-182) returns the balance to the owner only, it does not pay claimants.
- Ruled out: a rated issue: no fixed gas amount for the recovery; OpenZeppelin ECDSA uses the precompile with all gas.
- Ruled out: the row's activity figures (7,591 transactions, recoveries in 14 days) cannot be this address's paid claims: with signer and start time never set every claim reverts before recovery; they are likely the code family's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

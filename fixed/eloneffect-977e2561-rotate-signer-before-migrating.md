---
id: eloneffect-977e2561-rotate-signer-before-migrating
format: 2
title: 'ElonEffect: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The signed presale mint is closed while both sale flags are off. Delegates reopen it with setActive.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x977e25619f0068a9150e2a99abebcee559133ae1'
  name: ElonEffect
  code: verified
  code_url: https://etherscan.io/address/0x977e25619f0068a9150e2a99abebcee559133ae1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9ff7f56df5d80337a580c61c611a70f7de47cf0e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignedConfig before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x977e25619f0068a9150e2a99abebcee559133ae1'
  file: contracts/Blimpie/Signed.sol
  line: 29
  has: address extracted = getSigner( createHash( data ), signature );
  says: isAuthorizedSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x977e25619f0068a9150e2a99abebcee559133ae1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x977e25619f0068a9150e2a99abebcee559133ae1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x977e25619f0068a9150e2a99abebcee559133ae1'
  file: contracts/Blimpie/Signed.sol
  line: 30
  has: return extracted == _signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x977e25619f0068a9150e2a99abebcee559133ae1'
  file: contracts/Blimpie/Signed.sol
  line: 15
  has: function setSignedConfig
  says: setSignedConfig changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-1
  source: '0x977e25619f0068a9150e2a99abebcee559133ae1'
  file: contracts/ElonEffect.sol
  line: 93
  has: 'revert( "ElonEffect: sale is not active" );'
  says: Mint rejects every order while no sale flag is on
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x977e25619f0068a9150e2a99abebcee559133ae1'
  file: contracts/ElonEffect.sol
  line: 89
  has: else if( isPresaleActive ){
  says: The signature check runs only in the presale branch
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x977e25619f0068a9150e2a99abebcee559133ae1'
  file: contracts/ElonEffect.sol
  line: 130
  has: function setActive(bool isClaimActive_, bool isPresaleActive_, bool isMainsaleActive_) external onlyDelegates
  says: Only delegates can switch the sale flags
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3b
  source: '0x977e25619f0068a9150e2a99abebcee559133ae1'
  file: contracts/Blimpie/Delegated.sol
  line: 16
  has: _delegates[owner()] = true;
  says: The owner is a delegate by construction
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  call: '0x977e25619f0068a9150e2a99abebcee559133ae1'
  fn: isPresaleActive()(bool)
  is: false
  says: Presale flag at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x977e25619f0068a9150e2a99abebcee559133ae1'
  fn: isMainsaleActive()(bool)
  is: false
  says: Mainsale flag at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0x977e25619f0068a9150e2a99abebcee559133ae1'
  fn: totalSupply()(uint256)
  is: 137
  says: Supply at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6b
  call: '0x977e25619f0068a9150e2a99abebcee559133ae1'
  fn: MAX_SUPPLY()(uint256)
  is: 8888
  says: Supply cap at the block, 137 of 8,888 remain
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-7
  call: '0x977e25619f0068a9150e2a99abebcee559133ae1'
  fn: owner()(address)
  is: '0x9ff7f56df5d80337a580c61c611a70f7de47cf0e'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Signed.sol:29-30 recovers with ECDSA against stored _signer, no 1271 selector in code; setSignedConfig (line 15, onlyOwner) rotates it and the owner is a live EOA (nonce 22)."
  claims: "46ba3134cd69cce913fc593563a4242960c544147fd4b32a06155b28a06e2485"
- who: "parithosh:01a25aa1-74eb, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both sale flags off close the presale mint and delegates reopen it with setActive; the signer compared at Signed.sol:30 is stored and onlyOwner-replaceable"
  claims: "51e5a4636f0f7ae79c2acc7988d01de67771436482a33df1ecdbbdbb7dd1312d"
related: []
---

## What happens

ElonEffect's mint reverts while both sale flags are off, so its signature branch cannot run. Delegates reopen the presale with setActive. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [mint](https://etherscan.io/address/0x977e25619f0068a9150e2a99abebcee559133ae1#code) rejects every order while no sale flag is on; the signature branch needs the presale flag, and delegates reopen it with setActive.
- [setSignedConfig](https://etherscan.io/address/0x977e25619f0068a9150e2a99abebcee559133ae1#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

isAuthorizedSigner (contracts/Blimpie/Signed.sol, line 28) recovers a signer on line 29 and tests it on line 30 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignedConfig (contracts/Blimpie/Signed.sol, line 15) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Dormant: the signed presale mint reverts "sale is not active" at the block: both flags are off. 137 of 8,888 remain, so supply does not close it; delegates reopen with setActive (onlyDelegates).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.

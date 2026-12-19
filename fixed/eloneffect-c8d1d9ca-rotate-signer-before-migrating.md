---
id: eloneffect-c8d1d9ca-rotate-signer-before-migrating
format: 2
title: 'ElonEffect: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The signed presale mint is bypassed while the mainsale flag is on. Delegates reopen the presale with setActive.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9'
  name: ElonEffect
  code: verified
  code_url: https://etherscan.io/address/0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9ff7f56df5d80337a580c61c611a70f7de47cf0e'
value:
  usd: 209
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSignedConfig before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9'
  file: contracts/Blimpie/Signed.sol
  line: 29
  has: address extracted = getSigner( createHash( data ), signature );
  says: isAuthorizedSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9'
  file: contracts/Blimpie/Signed.sol
  line: 30
  has: return extracted == _signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9'
  file: contracts/Blimpie/Signed.sol
  line: 15
  has: function setSignedConfig
  says: setSignedConfig changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xfe8148c69ce6c25dc16659675b152ed7413d5465'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9'
  file: contracts/ElonEffect.sol
  line: 98
  has: if( isMainsaleActive ){
  says: Mint's mainsale branch runs no signature check
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9'
  file: contracts/ElonEffect.sol
  line: 101
  has: else if( isPresaleActive ){
  says: The signature check runs only in the presale branch
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9'
  file: contracts/ElonEffect.sol
  line: 142
  has: function setActive(bool isClaimActive_, bool isPresaleActive_, bool isMainsaleActive_) external onlyDelegates
  says: Only delegates can switch the sale flags
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3b
  source: '0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9'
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
  call: '0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9'
  fn: isPresaleActive()(bool)
  is: false
  says: Presale flag at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9'
  fn: isMainsaleActive()(bool)
  is: true
  says: Mainsale flag at the block, so mint skips the check
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9'
  fn: totalSupply()(uint256)
  is: 390
  says: Supply at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6b
  call: '0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9'
  fn: MAX_SUPPLY()(uint256)
  is: 8888
  says: Supply cap at the block, 390 of 8,888 remain
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-7
  call: '0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9'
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
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25aa1-74eb, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mainsale is on and mint skips the signature branch while the presale flag is off; delegates reopen the presale with setActive, and the stored signer is onlyOwner-replaceable"
  claims: "d768773e9c2f481fd87e949326c20152fb7c3a966c1eb77fc8d2a71b1a946b21"
related: []
---

## What happens

ElonEffect's mint runs on the mainsale flag and skips its signature check; the signed presale branch is off. Delegates reopen the presale with setActive. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [mint](https://etherscan.io/address/0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9#code) needs no signature while the mainsale flag is on; the signature branch needs the presale flag, and delegates reopen it with setActive.
- [setSignedConfig](https://etherscan.io/address/0xc8d1d9ca193751e879a20ab4e4a330284ec17fc9#code) changes the signer; only the owner can call it.
- The address recovered in its latest signature check on record is [0xfe81…5465](https://etherscan.io/address/0xfe8148c69ce6c25dc16659675b152ed7413d5465), an account without code.

## Reviewer notes

### Mechanism

isAuthorizedSigner (contracts/Blimpie/Signed.sol, line 28) recovers a signer on line 29 and tests it on line 30 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignedConfig (contracts/Blimpie/Signed.sol, line 15) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Dormant: the signed presale branch cannot run at the block: the presale flag is off and the mainsale flag is on, so mint skips the check; delegates reopen the presale with setActive (onlyDelegates). 390 of 8,888 remain, so supply does not close the mint.
- On record: it last recovered a signature on 2022-05-04, recovering 0xfe81…5465; 3 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.

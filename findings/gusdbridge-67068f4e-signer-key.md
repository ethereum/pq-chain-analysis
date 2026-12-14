---
id: gusdbridge-67068f4e-signer-key
format: 2
title: GusdBridge pays out any token it holds on one signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: One forged signer key pays out what users deposited; no upgrade, so the owner must move funds and redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x67068f4ef4c03eb7b8649b34b2d520dabf11f721"
  name: "GusdBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x67068f4ef4c03eb7b8649b34b2d520dabf11f721#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x493de36c0a35fb03f039d7535db539302fd03bd5"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the deposits out with the owner's failsafe and deploy a bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0x67068f4ef4c03eb7b8649b34b2d520dabf11f721'
  file: GusdBridge.sol
  line: 684
  has: address src = verifySignature(messageHash, signature);
  says: claim recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0x67068f4ef4c03eb7b8649b34b2d520dabf11f721'
  file: GusdBridge.sol
  line: 685
  has: 'require(signer == src, " claim: unauthorized");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - what
  - evidence-1
- id: setter
  source: '0x67068f4ef4c03eb7b8649b34b2d520dabf11f721'
  file: GusdBridge.sol
  line: 712
  has: function setSigner
  says: setSigner changes the signer
  for:
  - evidence-3
  - notes
- id: signer
  call: '0x67068f4ef4c03eb7b8649b34b2d520dabf11f721'
  fn: signer()(address)
  is: '0x59411306fc453b7143a4a32311e364acea644c1e'
  says: The signer it keeps in storage is 0x59411306fc453b7143a4a32311e364acea644c1e at the block
  for:
  - notes
- id: pay
  source: '0x67068f4ef4c03eb7b8649b34b2d520dabf11f721'
  file: GusdBridge.sol
  line: 686
  has: token.safeTransfer(_user,amount);
  says: a signed claim pays the token, user and amount the caller names
  for:
  - what
  - evidence-2
  - justification
- id: deposit
  source: '0x67068f4ef4c03eb7b8649b34b2d520dabf11f721'
  file: GusdBridge.sol
  line: 672
  has: token.safeTransferFrom(msg.sender,address(this),_amount);
  says: users deposit the tokens the bridge holds
  for:
  - whose
  - evidence-2
- id: failsafe
  source: '0x67068f4ef4c03eb7b8649b34b2d520dabf11f721'
  file: GusdBridge.sol
  line: 717
  has: function failsafe(IERC20 token,address user,uint amount)public onlyOwner{
  says: the owner can move any token out without a signature
  for:
  - evidence-3
  - action
- id: noupgrade
  source: '0x67068f4ef4c03eb7b8649b34b2d520dabf11f721'
  file: GusdBridge.sol
  line: 627
  has: contract GusdBridge is Ownable {
  says: the bridge inherits no upgrade mechanism
  for:
  - evidence-3
  - justification
- id: debit
  source: '0x67068f4ef4c03eb7b8649b34b2d520dabf11f721'
  file: GusdBridge.sol
  line: 687
  has: users[msg.sender] -= amount;
  says: claim debits the caller's deposit count, which any token deposited raises (checked arithmetic, Solidity 0.8.4)
  for:
  - notes
- id: unlocked
  call: '0x67068f4ef4c03eb7b8649b34b2d520dabf11f721'
  fn: lockStatus()(bool)
  is: false
  says: the bridge is not locked at the block, so claim runs
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-75f5-7758-8658-351f94a2aa31, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers ECDSA to the stored signer (684-685) and pays the caller-named token (686); deposits fill it; unlocked at block; only Ownable, no upgrade \u2014 PQ-4 fits"
  claims: "eda6e35d47d0bc5985f364d8d4927ee36b7240004829daf96c433e9fbd2a3d63"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (GusdBridge.sol:677-690) recovers ECDSA (684), requires stored signer (685), pays caller-named token (686); hash omits token (705-708); live, unlocked, no upgrade, owner failsafe (717)."
  claims: "9d304d72aa56360cabf6c17317ee5f4cee9a89668b74e17a88ed467f76c92b15"
related: []
---

## What happens

This bridge holds tokens users deposit and pays a claim when its one stored signer signs the user, amount and time with ECDSA; the signed message does not name the token. A quantum attacker who derives the signer key can sign claims that pay out any token the bridge holds.

## Evidence

- [claim](https://etherscan.io/address/0x67068f4ef4c03eb7b8649b34b2d520dabf11f721#code) recovers the signature with ECDSA and requires the stored signer.
- It then [pays the token and amount](https://etherscan.io/address/0x67068f4ef4c03eb7b8649b34b2d520dabf11f721#code) to the user named; users' deposits fill the bridge.
- The [bridge](https://etherscan.io/address/0x67068f4ef4c03eb7b8649b34b2d520dabf11f721#code) has no upgrade; setSigner installs another ECDSA key, and failsafe lets the owner move tokens.

## Reviewer notes

### Mechanism

claim (GusdBridge.sol 677-690, any caller while not locked) hashes user, amount and time, refuses a hash used before, recovers the signature with ECDSA (684) and requires signer (685), then pays token.safeTransfer(_user, amount) (686), for whatever token the caller passes, and debits users[msg.sender] (687, checked arithmetic), so the caller must first have deposited at least that amount of any token. lockStatus is false at the block; the owner's contractLock (726) can stop claims and deposits. deposit (670-675) takes users' tokens in. setSigner (712) and failsafe (717) are onlyOwner, and the contract inherits only Ownable. It holds no ETH and no priced token at the block; other tokens were not read. The owner also has failsafe (717), which moves any token without a signature, and addToken (only adds tokens); the fix is the owner moving funds to a new deployment. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is the owner moving funds and a new deployment.

### Checks

- eth_getCode at block 26,600,000: 4,998 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x493de36c0a35fb03f039d7535db539302fd03bd5
- Sourcify/Blockscout for 0x67068f4ef4c03eb7b8649b34b2d520dabf11f721: verified, name GusdBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): lock and deposit-count guards added; MEDIUM kept, confirmed.

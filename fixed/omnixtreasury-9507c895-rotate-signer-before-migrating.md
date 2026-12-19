---
id: omnixtreasury-9507c895-rotate-signer-before-migrating
format: 2
title: Claim signer must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the verifier's account takes real code; the owner can set a new verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9507c89539231fd433deff4b2a0e7ec31b208d28'
  name: OmnixTreasury
  code: verified
  code_url: https://etherscan.io/address/0x9507c89539231fd433deff4b2a0e7ec31b208d28#code
  copies: 12
  family: fadfeead5236f4194006cb00f11b3449
  upgradeable: 'no'
  admin: '0x2e611f1c54dbb0821bdfbd1df12de429f97ee3f7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Set a new verifier with setVerifier before moving the verifier's account to real code.
evidence_level: source
checks:
- id: rec
  source: '0x9507c89539231fd433deff4b2a0e7ec31b208d28'
  file: contracts/standard/Contract.sol
  line: 147
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x9507c89539231fd433deff4b2a0e7ec31b208d28'
  file: contracts/standard/Contract.sol
  line: 139
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered address must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: wd
  source: '0x9507c89539231fd433deff4b2a0e7ec31b208d28'
  file: contracts/standard/Contract.sol
  lines:
  - 174
  - 177
  has: verify(verifier, msg.sender, _amount, _message, _nonce, _signature)
  says: withdraw requires a signature of the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: mark
  source: '0x9507c89539231fd433deff4b2a0e7ec31b208d28'
  file: contracts/standard/Contract.sol
  lines:
  - 185
  - 190
  has: claimed[messageHash] = true;
  says: after the check withdraw only marks the hash claimed and emits Withdraw; no transfer follows
  for:
  - what
- id: set
  source: '0x9507c89539231fd433deff4b2a0e7ec31b208d28'
  file: contracts/standard/Contract.sol
  lines:
  - 194
  - 196
  has: function setVerifier(address _verifier) external onlyOwner {
  says: the owner can replace the verifier
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x9507c89539231fd433deff4b2a0e7ec31b208d28'
  fn: owner()(address)
  is: '0x2e611f1c54dbb0821bdfbd1df12de429f97ee3f7'
  says: the owner that can call setVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verifier
  call: '0x9507c89539231fd433deff4b2a0e7ec31b208d28'
  fn: verifier()(address)
  is: '0x2e611f1c54dbb0821bdfbd1df12de429f97ee3f7'
  says: the verifier is the same account as the owner
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0x2e611f1c54dbb0821bdfbd1df12de429f97ee3f7'
  is: empty
  says: the owner and verifier account has no code at the block
  for:
  - evidence-2
- id: paused
  call: '0x9507c89539231fd433deff4b2a0e7ec31b208d28'
  fn: paused()(bool)
  is: 'false'
  says: claims are not paused
  for:
  - evidence-2
- id: token
  call: '0x9507c89539231fd433deff4b2a0e7ec31b208d28'
  fn: token()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no deposit token is set
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9507c89539231fd433deff4b2a0e7ec31b208d28'
  is: '0'
  says: it holds no ETH at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews: []
related:
- accesscontrol-3918bfe2-rotate-signer-before-migrating
---

## What happens

This contract records a payout claim only when its stored verifier signs it with ECDSA; a claim marks the message used and emits an event, and moves no tokens. If the verifier's account takes real code, every claim is refused until the owner sets a new verifier.

## Evidence

- [withdraw](https://etherscan.io/address/0x9507c89539231fd433deff4b2a0e7ec31b208d28#code) accepts a claim only if ecrecover returns the stored verifier; the owner can replace it with setVerifier.
- At the [contract](https://etherscan.io/address/0x9507c89539231fd433deff4b2a0e7ec31b208d28) claims are not paused, no deposit token is set and it holds no ETH; owner and verifier are one account without code.

## Reviewer notes

### Mechanism

The same code family as 0x3918bfe2b5f6ec85a52c6a629be18032a5c76e83 (code hash 0xdf541f7392e43373ebb6d80b3a728d43397a1a32564d9502b946cde509431ca1), whose reviewed card (accesscontrol-3918bfe2-rotate-signer-before-migrating) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (owner, verifier, bal) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-16: Written by script from the reviewed card of the same code (accesscontrol-3918bfe2-rotate-signer-before-migrating), by tools/copies.py; no reader has read this address.

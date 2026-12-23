---
id: accesscontrol-3918bfe2-rotate-signer-before-migrating
format: 2
title: Claim signer must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop if the verifier's account takes real code; the owner can set a new verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3918bfe2b5f6ec85a52c6a629be18032a5c76e83'
  name: AccessControl
  code: verified
  code_url: https://etherscan.io/address/0x3918bfe2b5f6ec85a52c6a629be18032a5c76e83#code
  copies: 12
  family: fadfeead5236f4194006cb00f11b3449
  upgradeable: 'no'
  admin: '0x110ff9d66a652cc5523074a7f10827bbc5cb02ba'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new verifier with setVerifier before moving the verifier's account to real code.
evidence_level: source
checks:
- id: rec
  source: '0x3918bfe2b5f6ec85a52c6a629be18032a5c76e83'
  file: contracts/standard/Contract.sol
  line: 157
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x3918bfe2b5f6ec85a52c6a629be18032a5c76e83'
  file: contracts/standard/Contract.sol
  line: 149
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered address must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: wd
  source: '0x3918bfe2b5f6ec85a52c6a629be18032a5c76e83'
  file: contracts/standard/Contract.sol
  lines:
  - 183
  - 186
  has: verify(verifier, msg.sender, _amount, _message, _nonce, _signature)
  says: withdraw requires a signature of the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: mark
  source: '0x3918bfe2b5f6ec85a52c6a629be18032a5c76e83'
  file: contracts/standard/Contract.sol
  lines:
  - 193
  - 198
  has: claimed[messageHash] = true;
  says: after the check withdraw only marks the hash claimed and emits Withdraw; no transfer follows
  for:
  - what
- id: set
  source: '0x3918bfe2b5f6ec85a52c6a629be18032a5c76e83'
  file: contracts/standard/Contract.sol
  lines:
  - 204
  - 206
  has: function setVerifier(address _verifier) external onlyOwner {
  says: the owner can replace the verifier
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x3918bfe2b5f6ec85a52c6a629be18032a5c76e83'
  fn: owner()(address)
  is: '0x110ff9d66a652cc5523074a7f10827bbc5cb02ba'
  says: the owner that can call setVerifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: verifier
  call: '0x3918bfe2b5f6ec85a52c6a629be18032a5c76e83'
  fn: verifier()(address)
  is: '0x110ff9d66a652cc5523074a7f10827bbc5cb02ba'
  says: the verifier is the same account as the owner
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0x110ff9d66a652cc5523074a7f10827bbc5cb02ba'
  is: empty
  says: the owner and verifier account has no code at the block
  for:
  - evidence-2
- id: paused
  call: '0x3918bfe2b5f6ec85a52c6a629be18032a5c76e83'
  fn: paused()(bool)
  is: 'false'
  says: claims are not paused
  for:
  - evidence-2
- id: token
  call: '0x3918bfe2b5f6ec85a52c6a629be18032a5c76e83'
  fn: token()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no deposit token is set
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3918bfe2b5f6ec85a52c6a629be18032a5c76e83'
  is: '0'
  says: the contract holds no ETH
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
reviews:
- who: r-3918bfe2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AccessControl (claim contract), used alone and not paused: withdraw accepts a claim only when
    ecrecover returns the stored verifier, with no ERC-1271 path, then marks it claimed and emits Withdraw; it moves
    no tokens (no token set, 0 ETH). A verifier whose account takes real code stops counting, so it is a PQ-17 migration
    notice, INFORMATIONAL, re-rated from LOW: the owner, the same live account, replaces it with setVerifier first.
    The refuter agreed with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ecrecover must equal stored verifier, claims not paused, no token and no ETH held, live owner (same account) can replace verifier. INFORMATIONAL PQ-17 fits."
  claims: "d9529e77af141eebb434b6324054dac63482638a9b1e622fdd59f53aee2c7252"
related: []
---

## What happens

This contract records a payout claim only when its stored verifier signs it with ECDSA; a claim marks the message used and emits an event, and moves no tokens. If the verifier's account takes real code, every claim is refused until the owner sets a new verifier.

## Evidence

- [withdraw](https://etherscan.io/address/0x3918bfe2b5f6ec85a52c6a629be18032a5c76e83#code) accepts a claim only if ecrecover returns the stored verifier; the owner can replace it with setVerifier.
- At the [contract](https://etherscan.io/address/0x3918bfe2b5f6ec85a52c6a629be18032a5c76e83) claims are not paused, no deposit token is set and it holds no ETH; owner and verifier are one account without code.

## Reviewer notes

### Mechanism

withdraw (lines 177-198) calls verify with the stored verifier and msg.sender. verify (lines 138-150) hashes to, amount, message and nonce, prefixes it as an Ethereum signed message and compares recoverSigner's result with the verifier. recoverSigner (lines 152-158) splits a 65-byte signature and calls ecrecover. On a match, withdraw marks the message hash claimed and emits Withdraw; it transfers nothing. setVerifier (lines 204-206) is onlyOwner. At the block owner and verifier are the same account 0x110ff9d66a652cc5523074a7f10827bbc5cb02ba, an account without code with nonce 14. The contract is not paused, token is the zero address (so deposit reverts until the owner sets one) and it holds no ETH. Under EIP-8151 ecrecover returns nothing for a verifier with real code, so every withdraw reverts with invalid signature until the owner sets another verifier; an EIP-7702 delegation still recovers. The owner check uses msg.sender, so the same account can still call setVerifier after moving to real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a verifier with code: verify compares only the ecrecover result (line 149) and splitSignature requires exactly 65 bytes (line 163).
- Ruled out: a direct path: no function marks a claim without the verifier's signature; owner functions only pause, set the verifier or token, and withdraw tokens or ETH to the owner (lines 200-218).
- Ruled out: a proxy or implementation: the tool read no proxy slots and no DELEGATECALL; review/data/runs.tsv.gz lists no proxy, delegate or EIP-7702 runner for this address, which runs alone; 11 other addresses run the same code and get their own rows.
- Ruled out: a fixed gas amount or a check that breaks by itself: ecrecover is called through Solidity's builtin with all remaining gas (line 157).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

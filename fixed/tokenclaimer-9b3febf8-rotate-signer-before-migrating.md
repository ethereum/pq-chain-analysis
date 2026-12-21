---
id: tokenclaimer-9b3febf8-rotate-signer-before-migrating
format: 2
title: TokenClaimer signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop if a signer's account takes real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b3febf8d47ab9c8165e61455a25566d31bdda9d'
  name: TokenClaimer
  code: verified
  code_url: https://etherscan.io/address/0x9b3febf8d47ab9c8165e61455a25566d31bdda9d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x94e83d882056acdf31f0643bf7c7ee5bd9a2a672'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer with revokeSigner and addSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9b3febf8d47ab9c8165e61455a25566d31bdda9d'
  file: TokenClaimer.sol
  lines:
  - 1315
  - 1318
  has: _signers[1] = ethHash.recover(signature2);
  says: both signatures are recovered with ECDSA over an eth_sign hash
  for:
  - evidence-1
  - justification
  - what
- id: repeat
  source: '0x9b3febf8d47ab9c8165e61455a25566d31bdda9d'
  file: TokenClaimer.sol
  line: 1319
  has: 'require(_signers[0] != _signers[1], "TokenClaimer: Repeated signers");'
  says: the two recovered signers must differ
  for:
  - what
- id: bad
  source: '0x9b3febf8d47ab9c8165e61455a25566d31bdda9d'
  file: TokenClaimer.sol
  line: 1320
  has: 'require(isSigners(_signers), "TokenClaimer: Bad signers");'
  says: both recovered addresses must be in the stored signer set, else the claim reverts
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x9b3febf8d47ab9c8165e61455a25566d31bdda9d'
  file: TokenClaimer.sol
  lines:
  - 1389
  - 1412
  has: token.safeTransfer(msg.sender, amount);
  says: claim, guarded by the two-signature check, pays the token to the caller
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x9b3febf8d47ab9c8165e61455a25566d31bdda9d'
  file: TokenClaimer.sol
  line: 257
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with no ERC-1271 fallback
  for:
  - what
- id: rotate
  source: '0x9b3febf8d47ab9c8165e61455a25566d31bdda9d'
  file: TokenClaimer.sol
  lines:
  - 1342
  - 1352
  has: function revokeSigner(address _signer) external onlyOwner {
  says: the owner can remove a signer and add another (at most two)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set
  call: '0x9b3febf8d47ab9c8165e61455a25566d31bdda9d'
  fn: isSigners(address[])(bool)
  args:
  - - '0xe40c278ba600a58850b7d69550230791a6dce2dc'
    - '0x6791e236542519b66fef331c14c5d80e111ca736'
  is: true
  says: the stored signer set holds these two addresses at the block
  for:
  - what
- id: signer1-code
  code: '0xe40c278ba600a58850b7d69550230791a6dce2dc'
  is: empty
  says: the first signer has no code at the block
  for:
  - notes
- id: signer2-code
  code: '0x6791e236542519b66fef331c14c5d80e111ca736'
  is: empty
  says: the second signer has no code at the block
  for:
  - notes
- id: paused
  call: '0x9b3febf8d47ab9c8165e61455a25566d31bdda9d'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - notes
- id: owner
  call: '0x9b3febf8d47ab9c8165e61455a25566d31bdda9d'
  fn: owner()(address)
  is: '0x94e83d882056acdf31f0643bf7c7ee5bd9a2a672'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x94e83d882056acdf31f0643bf7c7ee5bd9a2a672'
  is: empty
  says: the owner is a plain key account
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x94e83d882056acdf31f0643bf7c7ee5bd9a2a672'
  min: 22
  says: the owner key has sent transactions
  for:
  - action
- id: sweep
  source: '0x9b3febf8d47ab9c8165e61455a25566d31bdda9d'
  file: TokenClaimer.sol
  lines:
  - 1375
  - 1379
  has: token.safeTransfer(msg.sender, balance);
  says: the owner can withdraw any token balance without a signature
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9b3febf8d47ab9c8165e61455a25566d31bdda9d'
  is: 8885
  says: the address holds 0.008885 USDT
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9b3febf8d47ab9c8165e61455a25566d31bdda9d'
  is: 0
  says: the address holds no ETH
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
- who: r-9b3febf8, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: TokenClaimer pays a claim only on plain ECDSA signatures from both stored
    signers (no ERC-1271); the owner can replace a signer with revokeSigner and addSigner.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isSigned (TokenClaimer.sol:1310-1322) requires two distinct ECDSA-recovered stored signers; owner-only addSigner/revokeSigner (1342-1352) rotate them; node reads match"
  claims: "281b712eceaf24d1835980cf661a1a17de64797267de3bec00ae05f3804b4c0c"
related: []
---

## What happens

TokenClaimer pays a token claim only when two different keys of its stored signer set both sign it with ECDSA. A signer whose account takes real code stops counting, so claims stop; an EIP-7702 delegation keeps working. The owner can swap signers.

## Evidence

- [claim](https://etherscan.io/address/0x9b3febf8d47ab9c8165e61455a25566d31bdda9d#code) recovers two signatures with ECDSA and requires both signers to be in the stored set.
- [revokeSigner and addSigner](https://etherscan.io/address/0x9b3febf8d47ab9c8165e61455a25566d31bdda9d#code) let the owner, a plain key account, replace a signer.

## Reviewer notes

### Mechanism

claim (lines 1389-1421) runs the isSigned modifier (lines 1310-1322): it hashes token, claimId, amount and the caller as an eth_sign message, recovers both signatures with OpenZeppelin ECDSA.recover (plain ecrecover, line 257), requires the two recovered addresses to differ and both to be in the stored signer set (isSigners, lines 1354-1361), then pays the caller with safeTransfer. At the block the set holds two addresses, 0xe40c278ba600a58850b7d69550230791a6dce2dc and 0x6791e236542519b66fef331c14c5d80e111ca736, both without code; the contract is not paused. revokeSigner and addSigner (lines 1342-1352, onlyOwner, at most two signers) replace a signer; the owner at the block is 0x94e83d882056acdf31f0643bf7c7ee5bd9a2a672, an account without code that has sent 22 transactions. allTokensToOwner (lines 1375-1379) lets the owner withdraw any token balance without a signature, so a stalled claim path locks nothing the owner cannot take out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isSigned only uses ECDSA.recover, which calls ecrecover and nothing else (lines 216-261, 1310-1322).
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's built-in, which forwards all gas (line 257).
- Ruled out: a paused or closed claim path: paused() is false at the block, and both stored signers are accounts without code.
- Ruled out: locked funds: the owner can withdraw any token with allTokensToOwner without a signature (lines 1375-1379); the address holds 0.008885 USDT of the priced tokens and no ETH; unpriced tokens were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

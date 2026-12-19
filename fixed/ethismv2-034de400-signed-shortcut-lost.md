---
id: ethismv2-034de400-signed-shortcut-lost
format: 2
title: Ethism gasless token creation stops for creators whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path is lost; a creator with real code can still create a token by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x034de400a1adf5e215d75b04a095f10786687b9f'
  name: EthismV2
  code: verified
  code_url: https://etherscan.io/address/0x034de400a1adf5e215d75b04a095f10786687b9f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0b0ac2ebb54ae5eb9977124953e1835a6ef7afa5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell creators whose accounts take real code to call createToken directly; their gasless signatures stop
  counting.
evidence_level: source
checks:
- id: recover
  source: '0x034de400a1adf5e215d75b04a095f10786687b9f'
  file: contracts/EthismV2.sol
  lines:
  - 274
  - 275
  has: require(signer == metaTx.creator, "Invalid signature");
  says: the gasless path recovers the signer with ECDSA and requires it to be the named creator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gasless-fn
  source: '0x034de400a1adf5e215d75b04a095f10786687b9f'
  file: contracts/EthismV2.sol
  lines:
  - 281
  - 286
  has: address newToken = _executeCreateToken(
  says: a valid signature creates a token for the creator
  for:
  - what
- id: direct-fn
  source: '0x034de400a1adf5e215d75b04a095f10786687b9f'
  file: contracts/EthismV2.sol
  lines:
  - 181
  - 195
  has: address newToken = (address)(new Token(name, symbol, TOTAL_SUPPLY));
  says: createToken deploys a token on a direct call
  for:
  - what
- id: direct-owner
  source: '0x034de400a1adf5e215d75b04a095f10786687b9f'
  file: contracts/EthismV2.sol
  line: 206
  has: msg.sender, // owner
  says: the direct call makes the caller the pool owner without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0x034de400a1adf5e215d75b04a095f10786687b9f'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: count
  call: '0x034de400a1adf5e215d75b04a095f10786687b9f'
  fn: tokenCount()(uint256)
  args: []
  is: 45
  says: 45 tokens have been created
  for:
  - what
- id: owner
  call: '0x034de400a1adf5e215d75b04a095f10786687b9f'
  fn: owner()(address)
  args: []
  is: '0x0b0ac2ebb54ae5eb9977124953e1835a6ef7afa5'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  code: '0x0b0ac2ebb54ae5eb9977124953e1835a6ef7afa5'
  is: empty
  says: the owner has no code
  for:
  - what
- id: owner-live
  nonce: '0x0b0ac2ebb54ae5eb9977124953e1835a6ef7afa5'
  min: 108
  says: the owner has sent transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-034de400, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EthismV2: createTokenGasless accepts only an ECDSA signature recovering to the named creator, with
    no ERC-1271 path, beside a direct createToken that makes the caller the pool owner: PQ-19, INFORMATIONAL. Not
    paused, 45 tokens created at the block. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createTokenGasless requires ECDSA.recover == metaTx.creator (EthismV2.sol:274-275, no ERC-1271); createToken makes msg.sender owner (206); paused() false, owner live"
  claims: "610b0d84e85e5460c5ec5b36978fa2e9859ee1b200e44c628d19e86f5c514c3e"
related: []
---

## What happens

EthismV2 creates launch tokens either by a direct call or by a relayed call that carries the creator's ECDSA signature. A creator whose account moves to real code loses the relayed path only; an EIP-7702 delegation keeps working. The contract is not paused and has created 45 tokens.

## Evidence

- [createTokenGasless](https://etherscan.io/address/0x034de400a1adf5e215d75b04a095f10786687b9f#code) recovers the signer with ECDSA and requires it to equal the creator named in the request.
- [createToken](https://etherscan.io/address/0x034de400a1adf5e215d75b04a095f10786687b9f#code) makes the caller the pool owner with no signature.

## Reviewer notes

### Mechanism

createTokenGasless (lines 243-297) checks the deadline and the creator's nonce, builds an EIP-712 digest of the request, recovers the signer with OpenZeppelin ECDSA.recover (line 274) and requires it to equal metaTx.creator (line 275). It then calls _executeCreateToken, which deploys the token and records the creator as pool owner (line 317). createToken (lines 181-238) does the same for msg.sender (line 206), with an optional first buy, and needs no signature. Under EIP-8151 a creator whose account has real code recovers nothing, so its gasless request reverts; it can still call createToken itself. Nothing is locked: the signed path only creates a new pool. At the block the contract is not paused, has created 45 tokens, and its owner is an account with no code that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for creators with code: the signature goes through OpenZeppelin ECDSA.recover only (line 274), which has no contract-signature branch.
- Ruled out: a rated issue: no fixed gas amount is given to the precompile; the recovery is a plain library call, and no other function recovers a signature.
- Ruled out: a closed path: paused() is false at the block and tokenCount is 45; the owner can pause or unpause.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

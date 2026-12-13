---
id: noiatoken-a8c8cfb1-signed-shortcut-lost
format: 2
title: NOIA holders whose accounts take real code lose pre-signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the signed transfer stops for a holder whose account takes real code; a direct transfer still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8c8cfb141a3bb59fea1e2ea6b79b5ecbcd7b6ca'
  name: NOIAToken
  code: verified
  code_url: https://etherscan.io/address/0xa8c8cfb141a3bb59fea1e2ea6b79b5ecbcd7b6ca#code
  copies: 2
  family: adef2e3ac278f1d4a168bf1a700cbb7a
  admin: '0xe3409dabdc6420f3a4f7aaf9fed37d3075d6178e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 191
impact: liveness
action: Tell holders that pre-signed transfers stop once their account takes real code; they send with transfer
  instead.
evidence_level: source
checks:
- id: recover
  source: '0xa8c8cfb141a3bb59fea1e2ea6b79b5ecbcd7b6ca'
  file: NOIAToken.sol
  line: 822
  has: address from = hashedParams.toEthSignedMessageHash().recover(_signature);
  says: transferPreSigned recovers the sender from an ECDSA signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  source: '0xa8c8cfb141a3bb59fea1e2ea6b79b5ecbcd7b6ca'
  file: NOIAToken.sol
  line: 823
  has: require(from != address(0), "Invalid signature");
  says: a signature that recovers no address is rejected
  for:
  - evidence-1
  - justification
  - what
- id: movefrom
  source: '0xa8c8cfb141a3bb59fea1e2ea6b79b5ecbcd7b6ca'
  file: NOIAToken.sol
  lines:
  - 833
  - 835
  has: _transfer(from, msg.sender, _fee);
  says: value and fee come out of the signer's own balance; the fee goes to the caller
  for:
  - what
  - whose
- id: direct
  source: '0xa8c8cfb141a3bb59fea1e2ea6b79b5ecbcd7b6ca'
  file: NOIAToken.sol
  lines:
  - 423
  - 424
  has: _transfer(msg.sender, recipient, amount);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: enabled
  call: '0xa8c8cfb141a3bb59fea1e2ea6b79b5ecbcd7b6ca'
  fn: etherlessTransferEnabled()(bool)
  is: true
  says: the signed transfer is switched on at the block
  for:
  - what
- id: switch
  source: '0xa8c8cfb141a3bb59fea1e2ea6b79b5ecbcd7b6ca'
  file: NOIAToken.sol
  lines:
  - 716
  - 722
  has: function disableEtherlessTransfer() public onlyOwner {
  says: the owner can switch the signed transfer off and on
  for:
  - notes
- id: owner
  call: '0xa8c8cfb141a3bb59fea1e2ea6b79b5ecbcd7b6ca'
  fn: owner()(address)
  is: '0xe3409dabdc6420f3a4f7aaf9fed37d3075d6178e'
  says: the owner at the block
  for:
  - notes
- id: ownercode
  code: '0xe3409dabdc6420f3a4f7aaf9fed37d3075d6178e'
  is: empty
  says: the owner is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a8c8cfb1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NOIAToken (verified): transferPreSigned accepts only an ECDSA signature from the holder, no ERC-1271;
    direct transfer stays open; signed transfers enabled, owner can toggle. PQ-19, INFORMATIONAL (re-rated from
    LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferPreSigned recovers the holder via ECDSA (NOIAToken.sol:822-823, enabled at block) while transfer (729, 423) moves tokens directly: a PQ-19 signed shortcut lost"
  claims: "55c68b7851fea9e6308c99f6b8fcb024345b492f89a87ea2946e5df198d5807d"
related: []
---

## What happens

The NOIA token lets a relayer move a holder's tokens with the holder's ECDSA signature, for a fee in tokens. A holder whose account takes real code no longer passes that check; an EIP-7702 delegation keeps working, and a direct transfer still works.

## Evidence

- [transferPreSigned](https://etherscan.io/address/0xa8c8cfb141a3bb59fea1e2ea6b79b5ecbcd7b6ca#code) recovers the sender with ECDSA and rejects a signature that recovers no address.
- [transfer](https://etherscan.io/address/0xa8c8cfb141a3bb59fea1e2ea6b79b5ecbcd7b6ca#code) moves the caller's own tokens with no signature.

## Reviewer notes

### Mechanism

transferPreSigned (lines 808-841) hashes the selector, the token, recipient, value, fee and nonce, recovers the signer with ECDSA (line 822) and reverts when the result is the zero address (line 823). It then moves value and fee out of the signer's balance (lines 829-837). Under EIP-8151 a signer whose account has real code recovers to nothing and the call reverts. The path is gated by etherlessTransferEnabled, true at the block; the owner, an account without code, can turn it off and on (lines 716-722). transfer (lines 423-426, overridden at 729) and approve/transferFrom move tokens by a direct call from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: ECDSA.recover (lines 165-203) only calls ecrecover and transferPreSigned has no other check.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover in 0.5.10, which forwards the available gas.
- Ruled out: a closed path: etherlessTransferEnabled is true at the block, and the owner can switch it either way.
- Ruled out: a signature another party relies on later: the signature is consumed in the same call that moves the tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

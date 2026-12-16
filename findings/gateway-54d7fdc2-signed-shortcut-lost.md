---
id: gateway-54d7fdc2-signed-shortcut-lost
format: 2
title: Account owners who move to real code lose signed batches through this gateway
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner moves to real code; that owner can still send the same batch directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54d7fdc2cce45878df9df81a9802e33d29f274e1'
  name: Gateway
  code: verified
  code_url: https://etherscan.io/address/0x54d7fdc2cce45878df9df81a9802e33d29f274e1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell account owners to send batches directly with sendBatchFromAccount before moving their own account to
  real code.
evidence_level: source
checks:
- id: rec
  source: '0x54d7fdc2cce45878df9df81a9802e33d29f274e1'
  file: src/gateway/Gateway.sol
  lines:
  - 180
  - 187
  has: ).recoverAddress(senderSignature);
  says: delegateBatch recovers the sender from the signature over the batch
  for:
  - evidence-1
  - justification
  - what
- id: rec2
  source: '0x54d7fdc2cce45878df9df81a9802e33d29f274e1'
  file: src/gateway/Gateway.sol
  lines:
  - 228
  - 236
  has: ).recoverAddress(senderSignature);
  says: delegateBatchWithGasPrice recovers the sender the same way
  for:
  - what
- id: ecr
  source: '0x54d7fdc2cce45878df9df81a9802e33d29f274e1'
  file: src/common/libs/SignatureLib.sol
  line: 39
  has: result = ecrecover(messageHash, v, r, s);
  says: recoverAddress is a plain ecrecover with no code check
  for:
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x54d7fdc2cce45878df9df81a9802e33d29f274e1'
  file: src/gateway/Gateway.sol
  lines:
  - 379
  - 385
  has: personalAccountRegistry.verifyAccountOwner(account, sender) ||
  says: a sender other than the account must be an owner of it in one of the two registries
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: send
  source: '0x54d7fdc2cce45878df9df81a9802e33d29f274e1'
  file: src/gateway/Gateway.sol
  lines:
  - 389
  - 396
  has: (succeeded,) = to[i].call(abi.encodePacked(data[i], account, sender));
  says: _sendBatch calls each target of the batch with the account and sender appended
  for:
  - what
- id: direct
  source: '0x54d7fdc2cce45878df9df81a9802e33d29f274e1'
  file: src/gateway/Gateway.sol
  lines:
  - 137
  - 142
  has: function sendBatchFromAccount(
  says: sendBatchFromAccount is a public function taking an account and a batch, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct2
  source: '0x54d7fdc2cce45878df9df81a9802e33d29f274e1'
  file: src/gateway/Gateway.sol
  lines:
  - 144
  - 149
  has: msg.sender,
  says: sendBatchFromAccount passes the caller as the sender to the same _sendBatch
  for:
  - action
  - evidence-2
  - justification
  - what
- id: preg
  call: '0x54d7fdc2cce45878df9df81a9802e33d29f274e1'
  fn: personalAccountRegistry()(address)
  is: '0x15a6fb5580d88ca7efce51f89c58f428f6719fcd'
  says: the gateway checks owners in PersonalAccountRegistry 0x15a6fb55
  for:
  - notes
- id: init
  call: '0x54d7fdc2cce45878df9df81a9802e33d29f274e1'
  fn: isInitialized()(bool)
  is: true
  says: initialize has run, so the registries cannot be set again
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-54d7fdc2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: #2921: INFORMATIONAL notice: an owner whose account takes code loses the signed delegateBatch path
    but can still send the batch directly; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBatch recovers the sender by plain ecrecover (Gateway.sol:180-187, SignatureLib.sol:39); sendBatchFromAccount (137-149) runs the same _sendBatch owner check for the caller"
  claims: "58d2aa438c3e4a5ce69c7f1763fb5e5fb2f10048ea77cf2be40ef7461c858cbd"
related: [personalaccountregistry-15a6fb55-signed-shortcut-lost]
---

## What happens

This gateway runs batches of calls for an account. Anyone can relay a batch an account owner signed with ECDSA, or the owner can send it directly. An owner whose account takes real code loses the signed batch; an EIP-7702 delegation keeps working, and direct sending stays open.

## Evidence

- [delegateBatch](https://etherscan.io/address/0x54d7fdc2cce45878df9df81a9802e33d29f274e1#code) recovers the sender from an ECDSA signature and runs the batch only if that sender owns the account.
- [sendBatchFromAccount](https://etherscan.io/address/0x54d7fdc2cce45878df9df81a9802e33d29f274e1#code) runs the same batch for an owner who calls it directly, with no signature.

## Reviewer notes

### Mechanism

delegateBatch (Gateway.sol, lines 166-197) and delegateBatchWithGasPrice (lines 214-246) hash the batch as typed data and recover the sender with SignatureLib.recoverAddress, a plain ecrecover with all gas (SignatureLib.sol, line 39). _sendBatch (lines 358-403) requires the sender to be the account itself or an owner of it in the PersonalAccountRegistry (0x15a6fb55) or the ExternalAccountRegistry (0x502bbbcc), both set once by initialize, which has run (isInitialized is true), then calls each target with the account and sender appended. sendBatch (lines 113-125) and sendBatchFromAccount (lines 137-150) pass msg.sender as the sender instead, with no signature, through the same owner check. Under EIP-8151 an owner whose account takes real code recovers to nothing, so its delegated batches fail the owner check; it keeps sending the same batch itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a break with nobody migrating: the recovery is a plain ecrecover with all gas forwarded, no fixed gas amount (SignatureLib.sol, line 39).
- Ruled out: an ERC-1271 path for owners with code: _sendBatch compares the recovered address with the registries' owner lists only (lines 379-385).
- Ruled out: a signature another party holds and acts on later: a delegated batch runs in the same call that checks it, so nothing is rechecked later.
- Ruled out: the owner keys' own signatures in the PersonalAccountRegistry: that is its own card (personalaccountregistry-15a6fb55-signed-shortcut-lost); its nonce is 1, so no personal account has been deployed through it.
- Ruled out: changing the registries: initialize runs once (onlyInitializer clears the initializer) and isInitialized is true at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

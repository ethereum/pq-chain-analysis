---
id: unorderedforwarder-c97b5287-signed-shortcut-lost
format: 2
title: A meta-transaction forwarder stops relaying for signers with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its own account to real code; with nobody migrating it works as before.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc97b52877aa14987198ea8cabaa678b566baadf1'
  name: UnorderedForwarder
  code: verified
  code_url: https://etherscan.io/address/0xc97b52877aa14987198ea8cabaa678b566baadf1#code
  copies: 3
  family: 079f077e225e020a181e213bb7c67c16
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: recover
  source: '0xc97b52877aa14987198ea8cabaa678b566baadf1'
  file: contracts/common/meta-transactions/UnorderedForwarder.sol
  line: 78
  has: mtxHash.recover(signature) == mtx.from,
  says: the request's digest is recovered with ECDSA and must equal its from address
  for:
  - evidence-1
  - justification
  - what
- id: call-verify
  source: '0xc97b52877aa14987198ea8cabaa678b566baadf1'
  file: contracts/common/meta-transactions/UnorderedForwarder.sol
  line: 132
  has: bytes32 mtxHash = verify(mtx, signature);
  says: every relayed request is verified before the call
  for:
  - what
- id: append
  source: '0xc97b52877aa14987198ea8cabaa678b566baadf1'
  file: contracts/common/meta-transactions/UnorderedForwarder.sol
  lines:
  - 136
  - 137
  has: abi.encodePacked(mtx.data, mtx.from)
  says: the relayed call carries the signer's address for the target to treat as sender
  for:
  - what
- id: ecdsa-zero
  source: '0xc97b52877aa14987198ea8cabaa678b566baadf1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 171
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero result from ecrecover is turned into an invalid-signature error
  for:
  - evidence-1
  - justification
  - what
- id: all-gas
  source: '0xc97b52877aa14987198ea8cabaa678b566baadf1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call that gets all remaining gas
  for:
  - justification
- id: no-1271
  selector: '0xc97b52877aa14987198ea8cabaa678b566baadf1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the forwarder never asks a signer with code through ERC-1271
  for:
  - evidence-1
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
- who: reader-155, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ECDSA-only ERC-2771 forwarder with no owner and no ERC-1271 path, a migration notice, INFORMATIONAL
    (was LOW). The refuter was unsure whether the targets accept a direct call. Reader resolution: an index of mainnet
    transactions, internal calls and code shows the forwarder was never called and no contract embeds its address,
    so no target is known; the card names none and claims no direct path. Its open questions moved to the ruled-out
    notes.'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "399a16d5ff3ea2917eba9f20f0ffb76487b7d2a151364d2574f7f804be9a4b3a"
related: []
---

## What happens

This forwarder relays a call to a target for an account that signed the request with ECDSA, and passes that account on as the sender. An account that moves to real code can no longer sign here, so its requests are refused; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0xc97b52877aa14987198ea8cabaa678b566baadf1#code) recovers the signer with ECDSA and requires it to equal the request's from address, with no other way to accept a signer.

## Reviewer notes

### Mechanism

execute and batchExecute (lines 88-117) call _execute (lines 119-154): the transaction's gas price must lie in the request's range (line 125) and the forwarder must hold the request's value (line 130), then verify (lines 52-86) requires the request not to have expired (line 74), recovers the EIP-712 digest with OpenZeppelin ECDSA and requires it to equal mtx.from (line 78), and refuses a hash already executed (line 83). The target is then called with mtx.from appended (line 137, ERC-2771), so the target treats mtx.from as the sender. OpenZeppelin's tryRecover calls ecrecover with all gas and turns a zero result into a revert (ECDSA.sol lines 169-171). Under EIP-8151 a mtx.from with real code recovers nothing and the request reverts. Every guard is set per request by its signer or by the relayer's gas price; the contract stores no key, no owner, no pause flag, and is not a proxy, so the relayed path stays open to anyone.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 52-86) and the isValidSignature selector is absent from the runtime code.
- Ruled out: breaks by itself: the recovery gets all gas through OpenZeppelin's ecrecover call (ECDSA.sol line 169); no fixed gas amount is given.
- Ruled out: a key the forwarder trusts: it stores no signer; the recovered address is the request's own from.
- Ruled out: a fault usable today: the forwarder holds 0 ETH and doesNotReduceEthBalance (lines 46-50) keeps its balance from falling during a call.
- Ruled out: use: the dossier lists no transaction to this address in the 90 days to the block; an explorer lists only its creation transaction (2022-09-01), which is a lead and not a check, so the card states no dormancy.
- Ruled out: who trusts this forwarder: an index of mainnet transactions, internal calls and deployed code (XATU, a lead read by the reader) shows no call to it ever and no contract code embedding its address, so no target is known; the card names none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

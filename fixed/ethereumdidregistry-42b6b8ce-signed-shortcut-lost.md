---
id: ethereumdidregistry-42b6b8ce-signed-shortcut-lost
format: 2
title: Identity owners whose accounts take real code lose signed DID updates
status: confirmed
severity: INFORMATIONAL
justification: Signed updates stop for an owner that moves to real code; that owner still makes them by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  name: EthereumDIDRegistry
  code: verified
  code_url: https://etherscan.io/address/0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell identity owners that once their accounts take real code, signed updates fail and they must send changes
  by direct call.
evidence_level: source
checks:
- id: recover
  source: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  file: contracts/EthereumDIDRegistry.sol
  line: 48
  has: address signer = ecrecover(hash, sigV, sigR, sigS);
  says: checkSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  file: contracts/EthereumDIDRegistry.sol
  line: 49
  has: require(signer == identityOwner(identity), "bad_signature");
  says: the recovered signer must be the identity's owner, else bad_signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-of
  source: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  file: contracts/EthereumDIDRegistry.sol
  lines:
  - 39
  - 45
  has: return identity;
  says: an identity's owner is the stored owner, or the identity itself when none is set
  for:
  - evidence-1
  - what
- id: only-owner
  source: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  file: contracts/EthereumDIDRegistry.sol
  line: 13
  has: require (actor == identityOwner(identity), "bad_actor");
  says: every change requires the actor to be the identity's owner
  for:
  - evidence-2
  - what
- id: signed-owner
  source: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  file: contracts/EthereumDIDRegistry.sol
  lines:
  - 69
  - 72
  has: changeOwner(identity, checkSignature(identity, sigV, sigR, sigS, hash), newOwner);
  says: changeOwnerSigned changes the owner on the owner's signature
  for:
  - what
- id: signed-delegate
  source: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  file: contracts/EthereumDIDRegistry.sol
  lines:
  - 84
  - 87
  has: addDelegate(identity, checkSignature(identity, sigV, sigR, sigS, hash), delegateType, delegate, validity);
  says: addDelegateSigned adds a delegate on the owner's signature
  for:
  - what
- id: signed-revdel
  source: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  file: contracts/EthereumDIDRegistry.sol
  lines:
  - 99
  - 102
  has: revokeDelegate(identity, checkSignature(identity, sigV, sigR, sigS, hash), delegateType, delegate);
  says: revokeDelegateSigned revokes a delegate on the owner's signature
  for:
  - what
- id: signed-attr
  source: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  file: contracts/EthereumDIDRegistry.sol
  lines:
  - 113
  - 116
  has: setAttribute(identity, checkSignature(identity, sigV, sigR, sigS, hash), name, value, validity);
  says: setAttributeSigned sets an attribute on the owner's signature
  for:
  - what
- id: signed-revattr
  source: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  file: contracts/EthereumDIDRegistry.sol
  lines:
  - 127
  - 130
  has: revokeAttribute(identity, checkSignature(identity, sigV, sigR, sigS, hash), name, value);
  says: revokeAttributeSigned revokes an attribute on the owner's signature
  for:
  - what
- id: direct-owner
  source: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  file: contracts/EthereumDIDRegistry.sol
  lines:
  - 65
  - 67
  has: changeOwner(identity, msg.sender, newOwner);
  says: changeOwner passes the caller as actor, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-delegate
  source: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  file: contracts/EthereumDIDRegistry.sol
  lines:
  - 80
  - 82
  has: addDelegate(identity, msg.sender, delegateType, delegate, validity);
  says: addDelegate passes the caller as actor, with no signature
  for:
  - action
  - evidence-2
  - what
- id: direct-revdel
  source: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  file: contracts/EthereumDIDRegistry.sol
  lines:
  - 95
  - 97
  has: revokeDelegate(identity, msg.sender, delegateType, delegate);
  says: revokeDelegate passes the caller as actor, with no signature
  for:
  - evidence-2
  - what
- id: direct-attr
  source: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  file: contracts/EthereumDIDRegistry.sol
  lines:
  - 109
  - 111
  has: setAttribute(identity, msg.sender, name, value, validity);
  says: setAttribute passes the caller as actor, with no signature
  for:
  - action
  - evidence-2
  - what
- id: direct-revattr
  source: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  file: contracts/EthereumDIDRegistry.sol
  lines:
  - 123
  - 125
  has: revokeAttribute(identity, msg.sender, name, value);
  says: revokeAttribute passes the caller as actor, with no signature
  for:
  - evidence-2
  - what
- id: sim-zero
  call: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  fn: changeOwnerSigned(address,uint8,bytes32,bytes32,address)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2222222222222222222222222222222222222222'
  reverts_with: bad_signature
  says: a signature that recovers zero is refused with bad_signature for identity 0x1111...1111
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sim-direct
  call: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  data: '0xf00d4b5d00000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: changeOwner called by the identity 0x1111...1111 itself succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sim-other
  call: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  data: '0xf00d4b5d00000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: bad_actor
  says: changeOwner called by another account reverts with bad_actor
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the runtime code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the runtime code
  for:
  - notes
- id: gas
  bytecode: '0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90'
  has: 6020604051602081039080840390855afa
  says: the recovery's STATICCALL is given all remaining gas (GAS before STATICCALL)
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
- who: r-42b6b8ce, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EthereumDIDRegistry 0x42b6b8ce (verified source, the same source as filed card 0x485cfb9c). Five
    signed functions (changeOwnerSigned, addDelegateSigned, revokeDelegateSigned, setAttributeSigned, revokeAttributeSigned)
    recover the signer with ecrecover and require it to equal identityOwner(identity), which is the stored owner
    or else the identity itself. A recovery of zero reverts with bad_signature (simulated at block 26438999). Each
    signed function has a direct twin gated on msg.sender being the identity''s owner; the simulation shows the
    owner''s own call succeeding and another caller reverting with bad_actor. There is no ERC-1271 selector, no
    admin, pause or upgrade path, and the recovery gets all remaining gas. The path is live at the block. Moved
    from rotate-signer to PQ-19 signed-shortcut-lost, INFORMATIONAL, liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish live ECDSA-only signed updates and five surviving direct twins, matching PQ-19; no duplicate is listed."
  claims: "f1a99dca62cf416ec37bc3b1c1e6627d5e108c57d0aa8ac996433ab4a69e6dcc"
related: []
---

## What happens

This registry lets an identity's owner change its owner, delegates and attributes by direct call or by an ECDSA signature anyone may submit. An owner whose account takes real code loses the signed path; an EIP-7702 delegation keeps it. Direct calls still work.

## Evidence

- [checkSignature](https://etherscan.io/address/0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90#code) recovers the signer with ECDSA and reverts with bad_signature unless it is the identity's owner.
- The [direct functions](https://etherscan.io/address/0x42b6b8ce7b93ccdba5182159a89eca990d5e0d90#code) make the same five changes when the caller is the identity's owner, with no signature.

## Reviewer notes

### Mechanism

Five signed functions (changeOwnerSigned, addDelegateSigned, revokeDelegateSigned, setAttributeSigned, revokeAttributeSigned) hash the request with the registry's address and the owner's nonce and call checkSignature (lines 47-52). It recovers the signer with ecrecover and requires it to equal identityOwner(identity): the stored owner, or the identity itself when none is set (lines 39-45); then it raises the signer's nonce and the internal function runs with the signer as actor. Each internal function has the onlyOwner modifier (line 13: actor must be identityOwner, else bad_actor), and each has a public twin that passes msg.sender as actor (changeOwner, addDelegate, revokeDelegate, setAttribute, revokeAttribute). Under EIP-8151 ecrecover returns zero for an owner whose account has real code; that owner is a nonzero address, so the require reverts with bad_signature, the same revert a call at the block gives for a signature that recovers zero. The owner keeps every act by calling the twin itself; an account with an EIP-7702 delegation still recovers. The signed path is live at the block: the code has no pause, admin or other guard beyond the signature and owner checks, and is not upgradeable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key-rotation notice: each signed function has a public twin gated on the caller being the identity's owner (lines 65-67, 80-82, 95-97, 109-111, 123-125), so the signed path is a shortcut beside a direct one.
- Ruled out: an ERC-1271 path for an owner with code: checkSignature has none (lines 47-52), and neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: the recovery's STATICCALL is given all remaining gas (GAS before STATICCALL).
- Ruled out: a closed or guarded path: the source has no pause, owner or admin; the scaffold read no proxy and no upgrade function.
- Ruled out: implementation code behind proxies: the contract has no initializer and works standalone at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

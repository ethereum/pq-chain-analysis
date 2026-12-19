---
id: eip712coordinator-a612fca4-rotate-signer-before-migrating
format: 2
title: Subscription signer key stops working once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signer's signature stops if its account takes real code; the subscribing contract can replace
  its signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  name: EIP712Coordinator
  code: verified
  code_url: https://etherscan.io/address/0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell subscribing contracts to replace their Delegator signer before the signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  file: src/EIP712Coordinator.sol
  line: 153
  has: address recoveredSigner = ECDSA.recover(digest, v, r, s);
  says: the delegated subscription creation recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: signer
  source: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  file: src/EIP712Coordinator.sol
  line: 156
  has: address delegatedSigner = Delegator(sub.owner).signer();
  says: the recovered address must equal the signer the subscribing contract exposes
  for:
  - action
  - evidence-1
  - what
- id: mismatch
  source: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  file: src/EIP712Coordinator.sol
  lines:
  - 159
  - 161
  has: if (recoveredSigner != delegatedSigner) { revert SignerMismatch(); }
  says: a signature from any other address is refused
  for:
  - evidence-1
  - what
- id: public
  source: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  file: src/EIP712Coordinator.sol
  line: 106
  has: ) public returns (uint32, bool) {
  says: anyone can call createSubscriptionDelegatee
  for:
  - evidence-1
  - what
- id: ecdsa-gas
  source: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 177
  - 178
  has: gas(), // Amount of gas left for the transaction. 1, // Address of `ecrecover`.
  says: the recovery forwards all remaining gas to the ecrecover precompile
  for:
  - what
- id: ecdsa-revert
  source: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 186
  - 189
  has: if iszero(returndatasize()) { mstore(0x00, 0x8baa579f) // `InvalidSignature()`. revert(0x1c, 0x04) }
  says: Solady's recover reverts InvalidSignature when ecrecover returns no data
  for:
  - justification
  - what
- id: invalid-sig
  bytecode: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  has: 8baa579f
  says: the deployed code carries the InvalidSignature revert selector
  for:
  - what
- id: no-1271
  bytecode: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-3
- id: direct
  source: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  file: src/Coordinator.sol
  line: 343
  has: function createSubscription(
  says: createSubscription creates a subscription without a signature
  for:
  - evidence-2
  - what
- id: direct-owner
  source: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  file: src/Coordinator.sol
  line: 365
  has: 'owner: msg.sender,'
  says: the caller of createSubscription becomes the subscription's owner
  for:
  - evidence-2
  - what
- id: delegatee-sel
  selector: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  fn: createSubscriptionDelegatee(uint32,uint32,(address,uint32,uint32,uint32,uint16,uint48,uint32,string,bytes),uint8,bytes32,bytes32)
  says: the deployed code has createSubscriptionDelegatee
  for:
  - evidence-1
  - what
- id: direct-sel
  selector: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  fn: createSubscription(string,bytes,uint48,uint32,uint32,uint32,uint16)
  says: the deployed code has createSubscription
  for:
  - evidence-2
  - what
- id: id
  call: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  fn: id()(uint32)
  is: 2
  says: the subscription counter is 2, so one subscription has been created
  for:
  - evidence-3
- id: id-init
  source: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  file: src/Coordinator.sol
  line: 75
  has: uint32 public id = 1;
  says: the subscription counter starts at 1
  for:
  - evidence-3
- id: id-inc
  source: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  file: src/EIP712Coordinator.sol
  line: 167
  has: subscriptionId = id++;
  says: each new subscription takes the next counter value
  for:
  - evidence-3
- id: sub1
  call: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  fn: subscriptions(uint32)(address,uint32,uint32,uint32,uint16,uint48,uint32,string,bytes)
  args:
  - 1
  is:
  - '0x5CBE5aeef459fCF20B3811F636DDD33f9aA1641e'
  - 1712748239
  - 0
  - 1
  - 10
  - 40000000
  - 400000000
  - hello-world
  - '0x68656c6c6f2d776f726c64'
  says: subscription 1 is owned by 0x5CBE5aeef459fCF20B3811F636DDD33f9aA1641e
  for:
  - evidence-3
- id: owner-code
  code: '0x5cbe5aeef459fcf20b3811f636ddd33f9aa1641e'
  is: empty
  says: the subscription owner is an account with no code
  for:
  - evidence-3
- id: owner-nonce
  call: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  fn: maxSubscriberNonce(address)(uint32)
  args:
  - '0x5CBE5aeef459fCF20B3811F636DDD33f9aA1641e'
  is: 0
  says: the delegated-nonce record for the subscription owner is zero
  for:
  - notes
- id: upgrade-slot
  storage: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: update-signer
  source: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  file: src/pattern/Delegator.sol
  lines:
  - 35
  - 37
  has: function _updateSigner(address newSigner) internal { signer = newSigner; }
  says: Delegator provides an internal function that sets the signer
  for:
  - action
  - justification
- id: deliver
  source: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  file: src/EIP712Coordinator.sol
  line: 213
  has: (uint32 subscriptionId, bool cached) = createSubscriptionDelegatee(nonce, expiry, sub, v, r, s);
  says: deliverComputeDelegatee reaches the same signature check
  for:
  - notes
- id: only-active
  source: '0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d'
  file: src/EIP712Coordinator.sol
  line: 211
  has: ) external onlyActiveNode {
  says: deliverComputeDelegatee is restricted to active nodes
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns empty output from ecrecover unless the recovered code is empty or an EIP-7702 delegation
    indicator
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
- who: r-a612fca4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-19 needs the same act to stay open by a direct call for the account whose signature
    is lost; here the recovered address is Delegator(sub.owner).signer(), a stored signer key, and createSubscription
    makes the caller the owner, so the signer cannot create the subscribing contract''s subscription; patterns.md
    step 3 makes this PQ-17 (rotate-signer-before-migrating), not PQ-19.; justification: the direct createSubscription
    call does not keep the same act open for the migrating signer: Coo (the card was edited after this answer)'
- who: reader-121, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EIP712Coordinator lets anyone create a subscription for a subscribing contract from an EIP-712 signature
    that must recover to Delegator(sub.owner).signer(), the subscribing contract''s stored signer; under EIP-8151
    that signature is refused once the signer''s account takes real code (an EIP-7702 delegation still works). Migration
    notice, PQ-17, INFORMATIONAL: the signer key is stored in the subscribing contract''s Delegator and can be replaced
    through it before migrating; nothing is locked and the contract holds nothing. The refuter objected that the
    card was PQ-19 and that the direct createSubscription call does not keep the act open for the signer: createSubscription
    sets owner to msg.sender, so a signer calling it gets its own subscription, and the base Delegator exposes no
    function calling it. I corrected the draft: pattern PQ-17, issue rotate-signer-before-migrating, title, justification
    (the key is stored in the subscribing contract), action (tell subscribing contracts to replace their Delegator
    signer), what sentence 3 (the direct call makes the caller the owner, not the subscribing contract), mechanism
    and ruled_out; re-submitted to ACCEPTED and verified the card.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The coordinator requires the recovered signer to equal Delegator(sub.owner).signer() and refuses a signer with real code; the key can be rotated through the subscribing contract."
  claims: "9e3c6730fb085afa490e95a16966c6e36aad93899bd6f18830ecff3f3c635d9e"
related: []
---

## What happens

Anyone can create a subscription for a subscribing contract from an EIP-712 signature of its signer. If that signer's account takes real code, the signature is refused; an EIP-7702 delegation keeps working. The direct createSubscription call makes the caller the owner, not the subscribing contract.

## Evidence

- [createSubscriptionDelegatee](https://etherscan.io/address/0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d#code) recovers the signer with ECDSA and requires the signer the subscribing contract names.
- [createSubscription](https://etherscan.io/address/0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d#code) creates a subscription owned by the caller, with no signature.
- [The contract](https://etherscan.io/address/0xa612fca4652ef94ae3d0e0aefedb1932c5f1b61d#code) has one subscription, owned by an account with no code; no ERC-1271 selector is in the code.

## Reviewer notes

### Mechanism

createSubscriptionDelegatee (src/EIP712Coordinator.sol lines 99-186) is public. It builds an EIP-712 digest over the subscription, nonce and expiry (lines 124-149), recovers the signer with Solady ECDSA.recover (line 153), reads Delegator(sub.owner).signer() (line 156) and reverts SignerMismatch unless they are equal (lines 159-161), then stores the subscription with owner sub.owner (line 171). Solady's recover calls the ecrecover precompile with all gas (ECDSA.sol lines 176-183) and reverts InvalidSignature when it returns nothing (lines 186-189). Under EIP-8151 ecrecover returns nothing for an account with real code, so a signer whose account takes real code can no longer authorise a subscription; an EIP-7702 delegation still recovers. deliverComputeDelegatee (lines 200-227) reaches the same check and is restricted to active nodes. The signer is stored in the subscribing contract's Delegator (Delegator.sol line 14, set by the constructor and internal _updateSigner, lines 35-37); the base exposes no function that calls createSubscription. The direct path, createSubscription (Coordinator.sol lines 343-380), needs no signature and sets owner to msg.sender (line 365), so a signer calling it gets a subscription owned by itself, not by the subscribing contract it signs for. At block 26,438,999 id() is 2, so one subscription exists; subscription 1 is owned by 0x5CBE5aeef459fCF20B3811F636DDD33f9aA1641e, an account with no code, and its delegated-nonce record is zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is in the code (no-1271, no-1271-legacy), and no branch asks the signer's account.
- Ruled out: a fixed or capped gas amount: the recovery forwards all remaining gas to the ecrecover precompile (ecdsa-gas), and the deployed code carries Solady's revert on empty output (invalid-sig).
- Ruled out: a signature rechecked after another party acted on it: the signature is recovered in the same call that creates the subscription (recover, public).
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty and the code has no upgradeTo selector (upgrade-slot, no-upgrade); the dossier lists no copy running this code.
- Ruled out: a direct call that does the same act for the signer: createSubscription sets owner to msg.sender (direct-owner), so the signer calling it gets its own subscription, not the subscribing contract's; the base Delegator exposes only signer and the internal _updateSigner and no function that calls createSubscription (update-signer).
- Ruled out: a replay: the dossier lists no replay for this contract; the finding rests on source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

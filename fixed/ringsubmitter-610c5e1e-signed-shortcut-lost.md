---
id: ringsubmitter-610c5e1e-signed-shortcut-lost
format: 2
title: Ring trades stop taking signed orders from accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only an owner who moves to real code loses signed orders; it can still register its order hash by
  a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x610c5e1eb8e97a38c1706af02b0caa778f74127c'
  name: RingSubmitter
  code: verified
  code_url: https://etherscan.io/address/0x610c5e1eb8e97a38c1706af02b0caa778f74127c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell order owners to register order hashes in the order registry before moving their accounts to real code.
evidence_level: source
checks:
- id: ownersig
  source: '0x610c5e1eb8e97a38c1706af02b0caa778f74127c'
  file: RingSubmitter.sol
  lines:
  - 1552
  - 1558
  has: order.valid = order.valid && MultihashUtil.verifySignature( order.owner, order.hash, order.sig ); require(order.valid,
    'INVALID_SIGNATURE');
  says: an order with a signature counts only if the signature recovers to the order owner
  for:
  - evidence-1
  - justification
  - what
- id: registrypath
  source: '0x610c5e1eb8e97a38c1706af02b0caa778f74127c'
  file: RingSubmitter.sol
  lines:
  - 1543
  - 1551
  has: if (order.sig.length == 0) { bool registered = ctx.orderRegistry.isOrderHashRegistered( order.owner, order.hash
    );
  says: an order without a signature counts if the owner registered its hash in the order registry
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x610c5e1eb8e97a38c1706af02b0caa778f74127c'
  file: RingSubmitter.sol
  lines:
  - 952
  - 957
  has: return signer == ecrecover(
  says: the signature check is a plain ecrecover compared with the owner
  for:
  - evidence-1
  - what
- id: registry
  call: '0x610c5e1eb8e97a38c1706af02b0caa778f74127c'
  fn: orderRegistryAddress()(address)
  is: '0x362eD516f2E8eEab895043AF976864126BdD9C7b'
  says: the order registry this contract asks
  for:
  - action
- id: regstore
  call: '0x362ed516f2e8eeab895043af976864126bdd9c7b'
  fn: isOrderHashRegistered(address,bytes32)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  override:
    '0x362ed516f2e8eeab895043af976864126bdd9c7b':
      stateDiff:
        '0xcc0b946ebca1c3db8daace49d660afee5b7d198df9ea8a7736f8b8bf9cf04a32': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: true
  says: the registry answers from slot-0 mapping [owner][hash], the entry registerOrderHash sets for msg.sender
  for:
  - action
  - justification
  - what
- id: regcall
  call: '0x362ed516f2e8eeab895043af976864126bdd9c7b'
  data: '0x71c288211111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: any account can call registerOrderHash(bytes32) directly at the block; it does not revert
  for:
  - action
  - justification
- id: delegate
  call: '0x48c40e8b9f45e199238e3131b232adf12d88ea2c'
  fn: isAddressAuthorized(address)(bool)
  args:
  - '0x610c5e1eb8e97a38c1706af02b0caa778f74127c'
  is: true
  says: the trade delegate still lets this contract move tokens
  for:
  - notes
- id: delegatelive
  call: '0x48c40e8b9f45e199238e3131b232adf12d88ea2c'
  fn: suspended()(bool)
  is: false
  says: the trade delegate is not suspended
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-610c5e1e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: RingSubmitter orders checked by plain ecrecover against the owner; the owner can
    instead register the order hash by a direct call to the order registry (bytecode and test calls). LOW -> INFORMATIONAL.
    Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ringsubmitter-610c5e1e-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "b5dc468b907612def165000380bbe92b65dfd8ed660868c5495145b55808b9c4"
related: []
---

## What happens

This exchange contract settles rings of orders. It takes an order its owner signed with ECDSA, or one the owner registered on chain. An owner whose account takes real code can no longer sign orders; an EIP-7702 delegation keeps working, and registered orders still settle.

## Evidence

- [checkOwnerSignature](https://etherscan.io/address/0x610c5e1eb8e97a38c1706af02b0caa778f74127c#code) accepts an order registered by its owner, else requires the owner's ECDSA signature.

## Reviewer notes

### Mechanism

submitRings (lines 3630-3750) deserializes orders, reads fills and cancellations from the trade history, then calls check() on each new order (line 3684), which calls checkOwnerSignature (lines 1536-1560). With an empty sig it accepts the order if the order registry says the owner registered the hash (isOrderHashRegistered(order.owner, hash)) or the order book has it; otherwise MultihashUtil.verifySignature (lines 916-980) requires ecrecover == order.owner and reverts INVALID_SIGNATURE. The registry at orderRegistryAddress (unverified, 1,807 bytes) stores hashMap[msg.sender][hash] = true in registerOrderHash (bytecode at 0x2c3-0x304: CALLER, slot 0 mapping, SSTORE 1), and isOrderHashRegistered reads that slot. The miner signs the mining hash, or sends the transaction itself (line 1066). An optional dual-author signs the mining hash with ECDSA (lines 1562-1577); the order owner chooses that address, and may leave it empty. At the block the trade delegate and trade history authorize this contract and are not suspended; ringIndex is 23 and its reentry bit is clear.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: verifySignature has none (lines 916-980); the on-chain registry path is the second path, and it needs no signature.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas; no constant gas below 6,100 is passed.
- Ruled out: a closed path: the delegate and trade history both answer isAddressAuthorized(this) true and suspended() false at the block; RingSubmitter has no pause.
- Ruled out: a rechecked signature (PQ-15): the signature is the owner's own order; migrating only stops new fills of that owner's orders, which the owner could already cancel.
- Ruled out: the dual-author key: a relayer's key the owner names in the order; if it takes real code, orders naming it fail with INVALID_DUAL_AUTH_SIGNATURE, but the owner can name another or none.
- Ruled out: holdings: the contract holds 0 priced value; it moves owners' tokens through the delegate, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

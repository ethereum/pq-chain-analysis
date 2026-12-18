---
id: rebalancer-aebcc85a-signed-shortcut-lost
format: 2
title: Rebalancer depositors whose accounts take real code lose the signed close
status: confirmed
severity: INFORMATIONAL
justification: A depositor loses only the signed close, and only by moving its account to real code; the direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaebcc85a5594e687f6b302405e6e92d616826e03'
  name: Rebalancer
  label: 'SmarDex: USDN Dip Accumulator'
  code: verified
  code_url: https://etherscan.io/address/0xaebcc85a5594e687f6b302405e6e92d616826e03#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1e3e1128f6bc2264a19d7a065982696d356879c5'
value:
  usd: 17063
  whose: users
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Tell depositors that a signed close stops once their account takes real code; they close by calling initiateClosePosition
  themselves.
evidence_level: source
checks:
- id: recover
  source: '0xaebcc85a5594e687f6b302405e6e92d616826e03'
  file: src/Rebalancer/Rebalancer.sol
  line: 714
  has: if (ECDSA.recover(digest, signature) != depositOwner_) {
  says: the delegated close is accepted only when the recovered address is the depositor
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xaebcc85a5594e687f6b302405e6e92d616826e03'
  file: src/Rebalancer/Rebalancer.sol
  lines:
  - 743
  - 744
  has: data.user = msg.sender;
  says: with empty delegation data the position closed is the caller's own
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-fn
  source: '0xaebcc85a5594e687f6b302405e6e92d616826e03'
  file: src/Rebalancer/Rebalancer.sol
  line: 492
  has: function initiateClosePosition(
  says: the public close function takes optional delegation data
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xaebcc85a5594e687f6b302405e6e92d616826e03'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xaebcc85a5594e687f6b302405e6e92d616826e03'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: held
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaebcc85a5594e687f6b302405e6e92d616826e03'
  is: 7604221049935312471
  says: the rebalancer holds 7.604 wstETH
  for:
  - whose
- id: pending
  call: '0xaebcc85a5594e687f6b302405e6e92d616826e03'
  fn: getPendingAssetsAmount()(uint128)
  is: 7604221049935312471
  says: all of it is pending deposits of users
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aebcc85a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SmarDex Rebalancer: delegated close needs ECDSA.recover == depositor (Rebalancer.sol 694-719), empty
    delegation data closes for msg.sender; INFORMATIONAL PQ-19 as filed; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Rebalancer.sol:714 requires ECDSA.recover == depositOwner, no 1271; lines 743-744 give the direct close; all checks ok"
  claims: "67f809a58d90543d38f6c7b1bbb4097bce46c9aaf2c5d027daa93df40ee6c145"
related: []
---

## What happens

The rebalancer lets another caller close a depositor's position when that caller holds the depositor's ECDSA signature. A depositor whose account takes real code can no longer sign this; an EIP-7702 delegation keeps working. Closing by a direct call from the depositor still works.

## Evidence

- [_verifyInitiateCloseDelegation](https://etherscan.io/address/0xaebcc85a5594e687f6b302405e6e92d616826e03#code) accepts a delegated close only if ECDSA.recover returns the depositor; it has no ERC-1271 branch.
- [initiateClosePosition](https://etherscan.io/address/0xaebcc85a5594e687f6b302405e6e92d616826e03#code) with empty delegation data closes for the caller itself, so a depositor can close without a signature.

## Reviewer notes

### Mechanism

initiateClosePosition (Rebalancer.sol, line 492) passes delegationData to _initiateClosePosition. With empty delegationData the user is msg.sender (lines 743-744). Otherwise _verifyInitiateCloseDelegation (lines 694-719) decodes (depositOwner, signature), builds an EIP-712 digest that binds amount, to, userMinPrice, deadline, depositOwner, msg.sender as closer and the owner's nonce, and requires ECDSA.recover(digest, signature) == depositOwner (line 714). There is no ERC-1271 call. Under EIP-8151 an owner with real code recovers nothing, so a signed close fails; the owner's own call needs no signature. The contract is not locked at the block: getCloseLockedUntil is below the block time.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the bytecode and the source imports only ECDSA.recover, so a signer with code is not asked another way.
- Ruled out: direct-path: initiateClosePosition with empty delegationData acts for msg.sender (lines 743-744), so the act stays open by a direct call.
- Ruled out: path-closed: getCloseLockedUntil (1794708647) is earlier than the block time (1794969479), the contract is not upgradeable and its owner can still set parameters; 25 calls in the 90 days before the block.
- Ruled out: breaks-by-itself: no fixed gas amount; ECDSA.recover forwards all gas to the precompile, so nothing fails without a migration.
- Ruled out: wrong-code: not a proxy; the code at the address is the verified Rebalancer source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

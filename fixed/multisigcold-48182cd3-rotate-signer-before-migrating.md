---
id: multisigcold-48182cd3-rotate-signer-before-migrating
format: 2
title: 'Unarmed MultiSigCold copy: its future manager keys must rotate before migrating'
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant, not closed: anyone can arm it; the installed keys'' holders must rotate before their accounts
  take code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48182cd3643849aef7ab12b13e92ebb8f002ed1c'
  name: MultiSigCold
  code: verified
  code_url: https://etherscan.io/address/0x48182cd3643849aef7ab12b13e92ebb8f002ed1c#code
  copies: 4
  family: 6bd9d641ffcdd4229c3db0eda7725aa5
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: family-code
  code: '0x48182cd3643849aef7ab12b13e92ebb8f002ed1c'
  is: contract
  bytes: 19503
  says: 'the address runs 19,503 bytes of contract code at the block, not a delegation: the code the study''s scan
    counted'
  for:
  - what
- id: managers-empty
  call: '0x48182cd3643849aef7ab12b13e92ebb8f002ed1c'
  fn: getManagerInfo()(uint,uint,address[])
  is:
  - '0'
  - '0'
  - []
  says: the stored manager list is empty and the stored required signature count is 0 at the block
  for:
  - what
- id: owner-unset
  call: '0x48182cd3643849aef7ab12b13e92ebb8f002ed1c'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner that the manager initialization requires is unset at the block
  for:
  - what
- id: init-owner-open
  source: '0x48182cd3643849aef7ab12b13e92ebb8f002ed1c'
  file: MultiSigCold.sol
  lines:
  - 76
  - 79
  has: _owner = msg.sender;
  says: the owner initializer takes the caller as owner with no other guard, so the unset slot is claimable by anyone
  for:
  - evidence-1
  - justification
  - what
- id: init-never-ran
  storage: '0x48182cd3643849aef7ab12b13e92ebb8f002ed1c'
  slot: '4'
  is: 0
  says: the initialization flag slot is still 0 (the inherited reentrancy guard holds slot 0, the manager info slots
    1 to 3)
  for:
  - notes
- id: init-writer
  source: '0x48182cd3643849aef7ab12b13e92ebb8f002ed1c'
  file: MultiSigCold.sol
  lines:
  - 95
  - 101
  has: status=10;
  says: the manager initialization, callable only by the owner, is the writer whose value the flag slot above still
    lacks
  for:
  - evidence-1
  - what
- id: pools-unset
  call: '0x48182cd3643849aef7ab12b13e92ebb8f002ed1c'
  fn: getColdPool()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no merchant cold pool is configured at the block
  for:
  - notes
- id: utc-unset
  call: '0x48182cd3643849aef7ab12b13e92ebb8f002ed1c'
  fn: multiSigUtc()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the UTC multisig whose manager list the fee-rate setter checks against is unset at the block
  for:
  - notes
- id: no-operator
  call: '0x48182cd3643849aef7ab12b13e92ebb8f002ed1c'
  fn: operatorCount()(uint)
  is: '0'
  says: no operator is registered at the block
  for:
  - notes
- id: never-created
  nonce: '0x48182cd3643849aef7ab12b13e92ebb8f002ed1c'
  is: 1
  says: the account's transaction count is 1, the value a contract starts with when created; the pool-creating functions
    would have raised it
  for:
  - notes
- id: holds-no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x48182cd3643849aef7ab12b13e92ebb8f002ed1c'
  is: '0'
  says: the address holds no ETH at the block
  for:
  - notes
- id: recovery-compare
  source: '0x48182cd3643849aef7ab12b13e92ebb8f002ed1c'
  file: MultiSig.sol
  lines:
  - 227
  - 232
  has: if (currentOwner != managers[j]) revert InvalidSignature();
  says: each signature is recovered with ecrecover and must match a stored manager address, in increasing order
  for:
  - evidence-2
  - justification
  - what
- id: utc-extra
  source: '0x48182cd3643849aef7ab12b13e92ebb8f002ed1c'
  file: MultiSigCold.sol
  lines:
  - 402
  - 408
  has: if (currentOwner != utcManagers[j]) revert Web3PayManagerError();
  says: the fee-rate setter adds one signature checked against the UTC multisig's stored manager list
  for:
  - notes
- id: balanceof-not-recovery
  source: '0x48182cd3643849aef7ab12b13e92ebb8f002ed1c'
  file: MultiSigCold.sol
  lines:
  - 305
  - 313
  has: staticcall(gas(), _token, ptr, 0x24, ptr, 0x20)
  says: the balance helper's raw call goes to the token argument and reads balanceOf; it is not a signature recovery
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-48182cd3-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: not-affected is wrong - the manager set is unset but settable by anyone (initOwner,
    MultiSigCold.sol 76-79, hands the unset owner slot to any caller; initManagers, 95-101, is its only writer,
    and addManager cannot seed an empty list, MultiSig.sol 134-140), so the signed path is dormant, not closed,
    and the row should stay a PQ-17 migration notice (INFORMATIONAL) that states the dormancy; disproof: the notice
    should say who can reopen and what comes first - whoever claims the owner and  (the card was edited after this
    answer)'
- who: reader-88, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiSigCold copy, corrected from the author''s removal to a dormant PQ-17 migration notice while
    settling: the first refuter agreed with the removal, but the second refuted it on the reopened ground — the
    owner slot is claimable by anyone (initOwner, MultiSigCold.sol 76-79, no other guard), initManagers (owner-only,
    95-101) is the only writer of the manager list, and addManager/rmManager keep a set replaceable, so the dormant
    path can reopen; settled precedent keeps such rows as notices and removes only rows whose zero owner no setter
    can reach. The card states the dormancy: at block 26,438,999 the copy is unarmed (owner zero, manager list empty,
    initialization flag 0, no pool or operator, no ETH, creation nonce only), and whoever arms it installs fresh
    manager keys whose holders must rotate them before those accounts take real code; both signature checks compare
    recovered addresses with the stored manager list in increasing order. The first refuter''s answer identified
    the other three family copies: armed EIP-1167 clones delegatecalling into this address (0x82d891b7, 0xe5cf33ae,
    0xeb0b836d), in use at the block, each getting its own row (added below). Reader corrections: verdict finding
    (PQ-17, INFORMATIONAL, liveness), the removal question answered by the refuter''s identification, evidence bullets
    linked; the first refuter''s agreement is kept as refute-before-edit.json.'
- who: "reader-88"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node reads and source confirm the unarmed state (owner zero, managers empty, init flag slot 0) and both ecrecover checks compare with the stored manager list, replaceable by addManager/rmManager."
  claims: "8ff37189e64f2b24e1eb5ffe5be0eaeb1013718c6723176669108005e507ad17"
related: []
---

## What happens

This address runs cold-pool code whose signature checks compare recovered addresses with a stored manager list. Nothing is armed at the block: no owner, no managers; anyone can claim the owner and install a set. Whoever holds a later set's keys must rotate them before those accounts take code.

## Evidence

- [initOwner](https://etherscan.io/address/0x48182cd3643849aef7ab12b13e92ebb8f002ed1c#code) hands the unset owner slot to any caller; initManagers, callable only by the owner, seeds the manager list the checks compare with.
- The [signature check](https://etherscan.io/address/0x48182cd3643849aef7ab12b13e92ebb8f002ed1c#code) requires each recovered address to match a stored manager, in increasing order.

## Reviewer notes

### Mechanism

The two signature checks (MultiSig.sol 227-232 and the UTC multisig's own list) recover each signature with ecrecover and require the recovered address to equal a stored manager, in increasing order. The manager list is written only by initManagers (owner-only, MultiSigCold.sol 95-101), and the owner it needs is claimed by whoever calls initOwner first (lines 76-79, no other guard); addManager and rmManager then keep the set replaceable. At block 26,438,999 the copy is unarmed: owner zero, manager list empty, initialization flag 0, no pool or operator configured, no ETH, and the creation nonce only. So the signed path is dormant, not closed: whoever arms the copy installs fresh manager keys, and those holders must rotate them before their accounts take real code. Three armed clones of this family (EIP-1167 accounts delegatecalling into this address) are in use and get their own rows.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: A removal: the zero owner is claimable by design, so the dormant path can reopen; settled precedent keeps such rows as notices and removes only rows whose zero owner no setter can reach.
- Ruled out: A proxy or upgrade path: no proxy points at this address and the code is standalone; the three armed copies are EIP-1167 clones that delegatecall into it.
- Ruled out: A fixed-gas recovery: the precompile calls take all remaining gas.
- Ruled out: A signature checked after the fact: both checks run inside the call that uses them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: initOwner is genuinely open to any caller while the owner slot is unset, exactly as this card's title and evidence already state (dormant, not closed). Holds.

---
id: esmet-ab1231f5-signed-shortcut-lost
format: 2
title: 'Uninitialized ESMET: signed delegation stops for accounts that take real code'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to set its delegate, and only by taking real code; the direct
  call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab1231f553206916c3e582de91aee08dd52169b5'
  name: ESMET
  code: verified
  code_url: https://etherscan.io/address/0xab1231f553206916c3e582de91aee08dd52169b5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to set their delegate by calling delegate directly before their account takes real code.
evidence_level: source
checks:
- id: code
  code: '0xab1231f553206916c3e582de91aee08dd52169b5'
  is: contract
  bytes: 13405
  says: the address holds 13,405 bytes of verified ESMET code
  for:
  - notes
- id: impl-slot
  storage: '0xab1231f553206916c3e582de91aee08dd52169b5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero, so this address is not a proxy
  for:
  - upgradeable
- id: admin-slot
  storage: '0xab1231f553206916c3e582de91aee08dd52169b5'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is zero
  for:
  - upgradeable
- id: beacon-slot
  storage: '0xab1231f553206916c3e582de91aee08dd52169b5'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the EIP-1967 beacon slot is zero
  for:
  - upgradeable
- id: eip1822-slot
  storage: '0xab1231f553206916c3e582de91aee08dd52169b5'
  slot: '0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7'
  is: 0
  says: the EIP-1822 implementation slot is zero
  for:
  - upgradeable
- id: zos-slot
  storage: '0xab1231f553206916c3e582de91aee08dd52169b5'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: 0
  says: the ZeppelinOS implementation slot is zero
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - upgradeable
- id: no-upgrade-and-call
  selector: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgradeToAndCall function
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: upgrade(address,address)
  absent: true
  says: the runtime code has no upgrade function
  for:
  - upgradeable
- id: no-1271
  selector: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: fn-sig
  selector: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the signed delegate function
  for:
  - what
- id: fn-direct
  selector: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: delegate(address)
  says: the runtime code has the direct delegate function
  for:
  - evidence-2
  - what
- id: sig
  source: '0xab1231f553206916c3e582de91aee08dd52169b5'
  file: contracts/GovernanceToken.sol
  line: 133
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: refuse
  source: '0xab1231f553206916c3e582de91aee08dd52169b5'
  file: contracts/GovernanceToken.sol
  line: 134
  has: 'require(signatory != address(0), "ESMET::delegateBySig: invalid signature");'
  says: a signature that recovers no address is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegator
  source: '0xab1231f553206916c3e582de91aee08dd52169b5'
  file: contracts/GovernanceToken.sol
  lines:
  - 133
  - 137
  has: return _delegate(signatory, delegatee);
  says: the recovered address is the delegator whose delegate is set
  for:
  - what
- id: direct
  source: '0xab1231f553206916c3e582de91aee08dd52169b5'
  file: contracts/GovernanceToken.sol
  lines:
  - 111
  - 113
  has: function delegate(address delegatee) external { _delegate(msg.sender, delegatee); }
  says: delegate sets the caller's own delegate with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: write
  source: '0xab1231f553206916c3e582de91aee08dd52169b5'
  file: contracts/ESMET.sol
  lines:
  - 230
  - 236
  has: _delegates[delegator] = delegatee; emit DelegateChanged(delegator, currentDelegate, delegatee); _moveVotingPower(currentDelegate,
    delegatee, balanceOf(delegator));
  says: setting a delegate writes the delegate mapping and moves voting power
  for:
  - justification
  - what
- id: power
  source: '0xab1231f553206916c3e582de91aee08dd52169b5'
  file: contracts/ESMET.sol
  lines:
  - 66
  - 67
  has: return locked[account_] + boosted[account_];
  says: a holder's voting power is its locked plus boosted MET
  for:
  - what
- id: supply-def
  source: '0xab1231f553206916c3e582de91aee08dd52169b5'
  file: contracts/ESMET.sol
  lines:
  - 132
  - 133
  has: return totalBoosted + totalLocked;
  says: totalSupply is the sum of the locked and the boosted amounts
  for:
  - notes
- id: init-body
  source: '0xab1231f553206916c3e582de91aee08dd52169b5'
  file: contracts/ESMET.sol
  lines:
  - 42
  - 46
  has: ) external initializer { require(address(esMET721_) != address(0), "esMET721-is-null"); require(treasury_
    != address(0), "treasury-is-null"); __Governable_init();
  says: initialize requires a non-zero escrow and treasury and sets the governor when it runs
  for:
  - what
- id: gov-init
  source: '0xab1231f553206916c3e582de91aee08dd52169b5'
  file: contracts/access/Governable.sol
  lines:
  - 29
  - 31
  has: function __Governable_init() internal onlyInitializing { governor = _msgSender();
  says: initializing sets the governor to the caller
  for:
  - what
- id: name
  call: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: name()(string)
  is: ''
  says: name() returns an empty string at the block
  for:
  - evidence-3
  - what
- id: symbol
  call: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: symbol()(string)
  is: ''
  says: symbol() returns an empty string at the block
  for:
  - notes
- id: decimals
  call: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: decimals()(uint8)
  is: 0
  says: decimals() returns zero at the block
  for:
  - notes
- id: governor
  call: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: governor()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: governor() is the zero address at the block
  for:
  - evidence-3
  - what
- id: treasury
  call: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: treasury()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: treasury() is the zero address at the block
  for:
  - notes
- id: esmet721
  call: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: esMET721()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: esMET721() is the zero address at the block
  for:
  - notes
- id: rewards
  call: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: rewards()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: rewards() is the zero address at the block
  for:
  - notes
- id: exitpenalty
  call: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: exitPenalty()(uint256)
  is: 0
  says: exitPenalty() is zero at the block
  for:
  - notes
- id: supply
  call: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() is zero at the block
  for:
  - notes
- id: locked
  call: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: totalLocked()(uint256)
  is: 0
  says: totalLocked() is zero at the block
  for:
  - notes
- id: met
  call: '0x2ebd53d035150f328bd754d6dc66b99b0edb89aa'
  fn: balanceOf(address)(uint256)
  args:
  - '0xab1231f553206916c3e582de91aee08dd52169b5'
  is: 0
  says: the contract holds no MET at the block
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xab1231f553206916c3e582de91aee08dd52169b5'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: init-open
  call: '0xab1231f553206916c3e582de91aee08dd52169b5'
  fn: initialize(string,string,uint8,address,address)()
  args:
  - X
  - X
  - 0
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: initialize succeeds from a plain address at the block, so anyone can still set the contract up
  for:
  - evidence-3
  - what
- id: live
  call: '0xab1231f553206916c3e582de91aee08dd52169b5'
  data: '0xc3cda520000000000000000000000000106edec773d500abcfbf1174ce4048591da2ed2800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b55d77f58eb0a7b5b699add077788652f0b190e08fe7587e2fc8183067c4249c014230d2cab9617a559ea0eecb59144c9b672b9c5ef54f23e9078ca3f1acce207'
  is: 0x
  says: a valid delegateBySig signature is accepted at the block
  for:
  - notes
- id: direct-call
  call: '0xab1231f553206916c3e582de91aee08dd52169b5'
  data: '0x5c19a95c000000000000000000000000106edec773d500abcfbf1174ce4048591da2ed28'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: 0x
  says: a direct delegate call goes through at the block
  for:
  - action
  - evidence-2
  - what
- id: votes-move
  source: '0xab1231f553206916c3e582de91aee08dd52169b5'
  file: contracts/GovernanceToken.sol
  lines:
  - 147
  - 159
  has: _writeCheckpoint(_checkpoints[src], _subtract, amount);
  says: moving voting power only writes vote checkpoints; no MET moves
  for:
  - justification
  - what
- id: lock-met
  source: '0xab1231f553206916c3e582de91aee08dd52169b5'
  file: contracts/ESMET.sol
  lines:
  - 284
  - 290
  has: MET.safeTransferFrom(_msgSender(), address(this), amount_); uint256 _lockedAmount = MET.balanceOf(address(this))
    - balanceBefore_; uint256 _boostedAmount = (_lockedAmount * lockPeriod_ * MAXIMUM_BOOST) / MAXIMUM_LOCK_PERIOD;
    locked[to_] += _lockedAmount; boosted[to_] += _boostedAmount;
  says: locked and boosted voting power comes from MET transferred into the contract
  for:
  - what
- id: eip-8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns the address only for empty code or an EIP-7702 delegation
  for:
  - action
  - justification
  - what
- id: live-fresh
  call: '0xab1231f553206916c3e582de91aee08dd52169b5'
  data: '0xc3cda520000000000000000000000000106edec773d500abcfbf1174ce4048591da2ed2800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b542b3c7e8870feff08d738d5d1e510ee643b4c15b91e1c59b7e9474c0bc53dd05cb8aee3809f59cf880c2dccaf6d6a7336b2c5cbcd147f637823a21dec620103'
  is: 0x
  says: a delegateBySig signature from fresh account 0x6b107170d3308ab9d1f80158389dd78f07968c9f is accepted at the
    block
  for:
  - evidence-3
- id: fresh-code
  code: '0x6b107170d3308ab9d1f80158389dd78f07968c9f'
  is: empty
  says: the fresh signer holds no code at the block
  for:
  - evidence-3
- id: fresh-nonce
  nonce: '0x6b107170d3308ab9d1f80158389dd78f07968c9f'
  is: 0
  says: the fresh signer has account nonce 0 at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-ab1231f5, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3 / live check: the live signature recovers to 0x70997970c51812dc3a010c7d01b50e0d17dc79c8,
    which at the block has a 23-byte EIP-7702 delegation (0xef01008a67b5020ee254ef48e3b6a04927f39baf7e408a) and
    account nonce 5486, so it is not a fresh account; the check should use a signature from an empty-code account
    (as live-fresh does) or the bullet should not say ''fresh account''. (the card was edited after this answer)'
- who: reader-121, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ESMET at 0xab1231f5 is the same escrow code as 0xa9515623: delegateBySig recovers the signer with
    ecrecover and sets its delegate, while delegate sets the caller''s own delegate directly; under EIP-8151 the
    signed path stops for holders whose accounts take real code (an EIP-7702 delegation keeps working). Migration
    notice, PQ-19, INFORMATIONAL: nothing is locked. At the block the contract is uninitialized (governor, treasury,
    esMET721 zero, name empty, totalSupply and totalLocked zero, no ETH or MET) and initialize still succeeds from
    a plain address, so it is a dormant deployment anyone can set up; it is not a proxy, no upgrade selector exists,
    and neither ERC-1271 selector is in the code. The refuter objected that the live check''s signature recovered
    a delegated account, not a fresh one: I replaced evidence-3''s backing with live-fresh (fresh signer 0x6b107170...,
    no code, nonce 0), fresh-code and fresh-nonce, and re-submitted to ACCEPTED.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ESMET's delegateBySig uses ecrecover with no ERC-1271 branch, delegate sets the caller's own delegate, and the uninitialized contract is open to initialize; stated so."
  claims: "b43f3632d0d889635d95e6d1a91a74671f909b5abfd789db5893cb54caf69995"
related: []
---

## What happens

ESMET lets a holder set the delegate of its MET votes by ECDSA signature (delegateBySig) or by calling delegate. A holder whose account takes real code loses the signed path; the direct call works, and an EIP-7702 delegation keeps working. It is uninitialized and anyone can still call initialize.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xab1231f553206916c3e582de91aee08dd52169b5#code) recovers the signer with ecrecover (line 133), refuses an empty recovery (line 134); no ERC-1271 check.
- [delegate](https://etherscan.io/address/0xab1231f553206916c3e582de91aee08dd52169b5#code) at line 111 sets the caller's own delegate with no signature, so an account with real code keeps the same act.
- The [contract](https://etherscan.io/address/0xab1231f553206916c3e582de91aee08dd52169b5) is uninitialized, holds no ETH or MET, and accepts a delegateBySig signature from a fresh account at the block.

## Reviewer notes

### Mechanism

ESMET at 0xab1231f553206916c3e582de91aee08dd52169b5 is verified escrow code (13,405 bytes; not a proxy, no upgrade selector). delegateBySig (GovernanceToken.sol lines 124-138) builds the EIP-712 digest from name (empty at the block), version 1, chain id and this address (125-131), recovers the signer with ecrecover (133), refuses an empty recovery (134), checks nonce (135) and expiry (136), and calls _delegate(signatory, delegatee) (137). ESMET._delegate (ESMET.sol lines 230-236) writes the delegate mapping and moves the delegator's voting power (balanceOf = locked + boosted, lines 66-67); no MET moves. The direct twin delegate (GovernanceToken.sol lines 111-113) calls _delegate with msg.sender. Neither ERC-1271 selector is in the runtime code. Under EIP-8151 a signer with real code recovers nothing and fails the require at line 134; an EIP-7702 delegation still recovers. At the block the contract is uninitialized: governor, treasury and esMET721 are zero, name is empty, exitPenalty, totalSupply and totalLocked are zero, it holds no ETH or MET, and initialize still succeeds from a plain address. A valid delegateBySig signature for a fresh account and a direct delegate call both succeed at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a holder with real code: neither isValidSignature selector is in the runtime code, and delegateBySig has no such branch.
- Ruled out: A stored signer key to rotate: the recovered address is the delegator itself, and _delegate writes only the delegate mapping.
- Ruled out: Another signed function: the only ecrecover in the source is delegateBySig (GovernanceToken.sol line 133).
- Ruled out: A fixed gas amount or a sender's gas limit: delegateBySig forwards the gas it is given; the dossier holds no replay or failing transaction.
- Ruled out: A locked implementation or closed path: not a proxy, no upgrade selector, the initializer is unconsumed, initialize succeeds from a plain address, and a valid delegateBySig and direct delegate call succeed at the block.
- Ruled out: A stored owner or admin: governor and treasury are zero; only initialize sets the governor, and it is open to anyone.
- Ruled out: A signature checked later: delegateBySig recovers and uses the signature in the same call.
- Ruled out: A 7702 account losing the path: the change still recovers an EIP-7702 delegation; only real code stops it.
- Ruled out: Other copies: the dossier lists no copy or dependent, and the study's proxy table does not name this address; the two other ESMET deployments run different builds.
- Ruled out: upgradeable is stated no although the tool left it empty: its DELEGATECALL byte is inside the CBOR metadata at the end of the code, not an executed instruction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

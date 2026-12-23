---
id: esmet-a9515623-signed-shortcut-lost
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
  address: '0xa9515623514532b526674b49fc3899024fc71695'
  name: ESMET
  code: verified
  code_url: https://etherscan.io/address/0xa9515623514532b526674b49fc3899024fc71695#code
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
  code: '0xa9515623514532b526674b49fc3899024fc71695'
  is: contract
  bytes: 13253
  says: the address holds 13,253 bytes of verified ESMET code
  for:
  - notes
- id: no-1271
  bytecode: '0xa9515623514532b526674b49fc3899024fc71695'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xa9515623514532b526674b49fc3899024fc71695'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: fn-sig
  selector: '0xa9515623514532b526674b49fc3899024fc71695'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the signed delegate function
  for:
  - what
- id: fn-direct
  selector: '0xa9515623514532b526674b49fc3899024fc71695'
  fn: delegate(address)
  says: the runtime code has the direct delegate function
  for:
  - what
- id: sig
  source: '0xa9515623514532b526674b49fc3899024fc71695'
  file: contracts/GovernanceToken.sol
  line: 133
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: refuse
  source: '0xa9515623514532b526674b49fc3899024fc71695'
  file: contracts/GovernanceToken.sol
  line: 134
  has: 'require(signatory != address(0), "ESMET::delegateBySig: invalid signature");'
  says: a signature that recovers no address is refused
  for:
  - evidence-1
  - justification
  - what
- id: delegator
  source: '0xa9515623514532b526674b49fc3899024fc71695'
  file: contracts/GovernanceToken.sol
  lines:
  - 133
  - 137
  has: return _delegate(signatory, delegatee);
  says: the recovered address is the delegator whose delegate is set
  for:
  - evidence-2
  - justification
  - what
- id: direct
  source: '0xa9515623514532b526674b49fc3899024fc71695'
  file: contracts/GovernanceToken.sol
  lines:
  - 111
  - 112
  has: _delegate(msg.sender, delegatee);
  says: delegate sets the caller's own delegate with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: write
  source: '0xa9515623514532b526674b49fc3899024fc71695'
  file: contracts/ESMET.sol
  lines:
  - 226
  - 228
  has: _delegates[delegator] = delegatee;
  says: setting a delegate writes only the delegate; no MET moves
  for:
  - evidence-2
  - justification
  - what
- id: votes
  source: '0xa9515623514532b526674b49fc3899024fc71695'
  file: contracts/ESMET.sol
  lines:
  - 226
  - 231
  has: _moveVotingPower(currentDelegate, delegatee, balanceOf(delegator));
  says: the delegator's voting power moves to the new delegate
  for:
  - what
- id: power
  source: '0xa9515623514532b526674b49fc3899024fc71695'
  file: contracts/ESMET.sol
  line: 66
  has: return locked[account_] + boosted[account_];
  says: a holder's voting power is its locked plus boosted MET
  for:
  - what
- id: supply-def
  source: '0xa9515623514532b526674b49fc3899024fc71695'
  file: contracts/ESMET.sol
  line: 132
  has: return totalBoosted + totalLocked;
  says: totalSupply is the sum of the locked and boosted amounts
  for:
  - notes
- id: init-body
  source: '0xa9515623514532b526674b49fc3899024fc71695'
  file: contracts/ESMET.sol
  lines:
  - 42
  - 45
  has: require(address(esMET721_) != address(0), "esMET721-is-null"); require(treasury_ != address(0), "treasury-is-null");
    __Governable_init();
  says: initialize requires a non-zero escrow and treasury and sets the governor when it runs
  for:
  - what
- id: gov-init
  source: '0xa9515623514532b526674b49fc3899024fc71695'
  file: contracts/access/Governable.sol
  lines:
  - 29
  - 31
  has: governor = _msgSender();
  says: initializing sets the governor to the caller, a non-zero address
  for:
  - what
- id: gov-nonzero
  source: '0xa9515623514532b526674b49fc3899024fc71695'
  file: contracts/access/Governable.sol
  lines:
  - 46
  - 48
  has: require(_proposedGovernor != address(0), "proposed-governor-is-zero");
  says: a proposed governor cannot be the zero address
  for:
  - what
- id: gov-accept
  source: '0xa9515623514532b526674b49fc3899024fc71695'
  file: contracts/access/Governable.sol
  lines:
  - 54
  - 58
  has: governor = proposedGovernor;
  says: accepting governorship installs the non-zero proposed governor
  for:
  - what
- id: name
  call: '0xa9515623514532b526674b49fc3899024fc71695'
  fn: name()(string)
  is: ''
  says: name() returns an empty string at the block
  for:
  - what
- id: governor
  call: '0xa9515623514532b526674b49fc3899024fc71695'
  fn: governor()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: governor() is the zero address at the block
  for:
  - evidence-3
  - what
- id: treasury
  call: '0xa9515623514532b526674b49fc3899024fc71695'
  fn: treasury()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: treasury() is the zero address at the block
  for:
  - evidence-3
  - what
- id: esmet721
  call: '0xa9515623514532b526674b49fc3899024fc71695'
  fn: esMET721()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: esMET721() is the zero address at the block
  for:
  - evidence-3
  - what
- id: exitpenalty
  call: '0xa9515623514532b526674b49fc3899024fc71695'
  fn: exitPenalty()(uint256)
  is: 0
  says: exitPenalty() is zero at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0xa9515623514532b526674b49fc3899024fc71695'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() is zero at the block
  for:
  - notes
- id: locked
  call: '0xa9515623514532b526674b49fc3899024fc71695'
  fn: totalLocked()(uint256)
  is: 0
  says: totalLocked() is zero at the block
  for:
  - notes
- id: met
  call: '0x2ebd53d035150f328bd754d6dc66b99b0edb89aa'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9515623514532b526674b49fc3899024fc71695'
  is: 0
  says: the contract holds no MET at the block
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa9515623514532b526674b49fc3899024fc71695'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: init-open
  call: '0xa9515623514532b526674b49fc3899024fc71695'
  fn: initialize(string,string,uint8,address,address)()
  args:
  - X
  - X
  - 0
  - '0x000000000000000000000000000000000000dead'
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: initialize succeeds from a plain address at the block, so anyone can still set the contract up
  for:
  - evidence-3
  - what
- id: live
  call: '0xa9515623514532b526674b49fc3899024fc71695'
  data: '0xc3cda520000000000000000000000000106edec773d500abcfbf1174ce4048591da2ed2800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b6144b90cf8271702ea479d11982b3a0dab42d9fc598577377d99c445631bc41b2957458b150f6a085e0a0aa5531a4d6161688df77acf529c7ae53500d98a8f20'
  is: 0x
  says: a valid delegateBySig signature for a fresh account is accepted at the block
  for:
  - evidence-3
- id: direct-call
  call: '0xa9515623514532b526674b49fc3899024fc71695'
  data: '0x5c19a95c000000000000000000000000106edec773d500abcfbf1174ce4048591da2ed28'
  from: '0xf009abd23c393d9c7349d23719143b9f5dc79734'
  is: 0x
  says: a direct delegate call goes through at the block
  for:
  - action
  - evidence-2
  - what
- id: eip-8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns the address only for empty code or a 7702 delegation
  for:
  - action
  - justification
  - what
- id: impl-slot
  storage: '0xa9515623514532b526674b49fc3899024fc71695'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero, so this address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0xa9515623514532b526674b49fc3899024fc71695'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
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
- who: r-a9515623, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ESMET lets a holder set the delegate of its voting power by ECDSA signature (delegateBySig) or by
    calling delegate; under EIP-8151 the signed path stops for holders whose accounts take real code (an EIP-7702
    delegation keeps working) while the direct delegate call keeps working. Migration notice, PQ-19, INFORMATIONAL:
    nothing is locked. At the block the contract is uninitialized (governor, treasury, esMET721 zero, name empty,
    totalSupply and totalLocked zero, no ETH or MET) and initialize still succeeds from a plain address, so it is
    a dormant deployment anyone can set up; it is not a proxy, no upgradeTo, neither ERC-1271 selector is in the
    code, and a valid delegateBySig and direct delegate call both succeed. Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ESMET's delegateBySig uses ecrecover with no ERC-1271 branch, delegate sets the caller's own delegate, and the uninitialized contract is open to initialize; stated so."
  claims: "40a26b8c3bea09ddb9ee2f29a101c9dfe44526e823cac0c520e4670c188a2bba"
related: []
---

## What happens

ESMET lets a holder set the delegate of its MET votes by ECDSA signature (delegateBySig) or by calling delegate. A holder whose account takes real code loses the signed path; the direct call works, and an EIP-7702 delegation keeps working. It is uninitialized and anyone can still call initialize.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xa9515623514532b526674b49fc3899024fc71695#code) recovers the signer with ecrecover (line 133), refuses an empty recovery (line 134); no ERC-1271 check.
- [delegate](https://etherscan.io/address/0xa9515623514532b526674b49fc3899024fc71695#code) at line 111 sets the caller's own delegate with no signature, so an account with real code keeps the same act.
- The [contract](https://etherscan.io/address/0xa9515623514532b526674b49fc3899024fc71695) is uninitialized, holds no ETH or MET, and accepts a delegateBySig signature from a fresh account at the block.

## Reviewer notes

### Mechanism

This address is a direct deployment of the verified ESMET escrow (13,253 bytes, not a proxy). delegateBySig (GovernanceToken.sol, lines 124-138) builds the EIP-712 digest from name (empty), version 1, chain id and this address (125-131), recovers the signer with ecrecover (133), refuses an empty recovery (134), checks the nonce (135) and expiry (136), and calls _delegate(signatory, delegatee) (137). ESMET._delegate (ESMET.sol, lines 226-232) writes _delegates[delegator] = delegatee and moves the delegator's voting power (balanceOf = locked + boosted, line 66) from the old delegate to the new; no MET moves. The direct twin delegate (GovernanceToken.sol, lines 111-113) calls _delegate(msg.sender, delegatee). Neither ERC-1271 selector is in the runtime code, so the signer's account is never asked. Under EIP-8151 a signer whose account has real code recovers nothing and fails the require at line 134; an EIP-7702 delegation still recovers. At the block the contract is uninitialized: governor, treasury and esMET721 are zero, name is empty, exitPenalty is zero, totalSupply and totalLocked are zero, and it holds no ETH or MET; initialize still succeeds from a plain address, so this is a dormant deployment, not a locked implementation. A valid delegateBySig signature for a fresh account and a direct delegate call both succeed at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a holder with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and delegateBySig has no such branch.
- Ruled out: a stored signer key that a function replaces: the recovered address is the delegator itself; _delegate writes only _delegates[delegator], so there is no signer set to rotate.
- Ruled out: another signed function on this contract: the only ecrecover in the source is delegateBySig (GovernanceToken.sol line 133); the SafeERC20 permit helper is unused library code.
- Ruled out: a fixed gas amount or a sender's gas limit: delegateBySig is an ordinary external call that forwards the gas it is given, and the dossier holds no replay or failing transaction for this row.
- Ruled out: a closed or locked implementation: not a proxy (EIP-1967 implementation slot zero, no upgradeTo selector), no proxy or copy runs this code on record, its initializer is not disabled, and initialize succeeds from a plain address.
- Ruled out: a stored owner or admin: governor and treasury are zero; only initialize sets the governor, and it is open to anyone.
- Ruled out: a replay or a real user: the dossier's scan, use and signers blocks are empty for this row, so no transaction is cited as executed.
- Ruled out: a 7702 account losing the path: the change still recovers a 7702 delegation; only real code stops it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

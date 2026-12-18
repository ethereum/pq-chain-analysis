---
id: stakepool-6884af92-signed-shortcut-lost
format: 2
title: StakePool vote delegation by signature stops for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses signed delegation; delegate() keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6884af92a73c51877c2432dc586f3a82d8c4e213'
  name: StakePool
  code: verified
  code_url: https://etherscan.io/address/0x6884af92a73c51877c2432dc586f3a82d8c4e213#code
  copies: 2
  family: 96f45b86f099d9f5bec45ab95197507d
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Point holders whose accounts take real code to delegate() instead of a signed delegation.
evidence_level: source
checks:
- id: sig-path
  source: '0x6884af92a73c51877c2432dc586f3a82d8c4e213'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 176
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-delegates
  source: '0x6884af92a73c51877c2432dc586f3a82d8c4e213'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 183
  has: _delegate(signer, delegatee);
  says: the recovered signer delegates its own votes
  for:
  - evidence-1
  - what
- id: direct-twin
  source: '0x6884af92a73c51877c2432dc586f3a82d8c4e213'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 157
  - 159
  has: _delegate(account, delegatee);
  says: delegate() does the same act for the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: votes-are-balance
  source: '0x6884af92a73c51877c2432dc586f3a82d8c4e213'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 73
  has: return balanceOf(account);
  says: an account's votes are its receipt token balance
  for:
  - what
- id: only-initializer
  source: '0x6884af92a73c51877c2432dc586f3a82d8c4e213'
  file: contracts/Stake/StakePool.sol
  lines:
  - 61
  - 69
  has: ) public initializer {
  says: initialize is public, with no caller check, guarded only by the one-time initializer modifier
  for:
  - what
- id: init-open
  source: '0x6884af92a73c51877c2432dc586f3a82d8c4e213'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  line: 117
  has: bool initialSetup = initialized == 0 && isTopLevelCall;
  says: the first initialization is allowed while the version is 0
  for:
  - what
- id: init-once
  source: '0x6884af92a73c51877c2432dc586f3a82d8c4e213'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  line: 123
  has: $._initialized = 1;
  says: initializing sets the version to 1
  for:
  - notes
- id: init-slot
  storage: '0x6884af92a73c51877c2432dc586f3a82d8c4e213'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 0
  says: 'the initializer version at this address is 0: it was never initialized'
  for:
  - evidence-2
  - what
- id: owner-unset
  call: '0x6884af92a73c51877c2432dc586f3a82d8c4e213'
  fn: owner()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the pool has no owner
  for:
  - evidence-2
  - what
- id: no-supply
  call: '0x6884af92a73c51877c2432dc586f3a82d8c4e213'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no receipt tokens, so no votes, exist
  for:
  - evidence-2
  - what
- id: sel-delegatebysig
  selector: '0x6884af92a73c51877c2432dc586f3a82d8c4e213'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-1
- id: sel-delegate
  selector: '0x6884af92a73c51877c2432dc586f3a82d8c4e213'
  fn: delegate(address)
  says: the code has delegate
  for:
  - evidence-1
- id: sel-permit
  selector: '0x6884af92a73c51877c2432dc586f3a82d8c4e213'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code has no permit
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
- who: r-6884af92, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-119, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): StakePool''s delegateBySig checks ECDSA
    only; delegate does the same directly. A standalone deployment never set up, so dormant under ruling #209; it
    can still be set up. Reader correction: a check and sentence about who becomes owner on setup were dropped.
    The refuter agreed; the card check accepted the corrected card.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (VotesUpgradeable:165-184) recovers with ECDSA only, delegate() (157-159) does the same directly; init slot 0, owner() zero and totalSupply() 0 at the block show the path is dormant"
  claims: "0a0cfc14e55158c844b428ef0488689507454e27de07d4a70bae4699c030f3d1"
related: []
---

## What happens

This StakePool lets holders of its staking receipt delegate their votes with an ECDSA signature or by calling delegate directly. It was never set up: it has no owner and no stakes, and anyone can still initialize it. A holder whose account takes real code loses only the signed path.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x6884af92a73c51877c2432dc586f3a82d8c4e213#code) recovers the signer with ECDSA and delegates its votes; delegate() does the same for the caller.
- The [contract](https://etherscan.io/address/0x6884af92a73c51877c2432dc586f3a82d8c4e213#code) was never initialized: its initializer version and owner are zero and no receipt tokens exist.

## Reviewer notes

### Mechanism

The only recovery is delegateBySig (OpenZeppelin VotesUpgradeable, lines 165-184): it checks the expiry, recovers the signer with ECDSA.recover, consumes the signer's nonce and delegates the signer's own votes. delegate(address) (line 157) does the same for the caller with no signature. Votes are the receipt balance (ERC20VotesUpgradeable line 73), minted by stake(). No pause or status flag is read on this path. initialize (StakePool lines 61-69) has no caller check; the initializer modifier lets the first call through while the version is 0 (Initializable line 117) and sets it to 1 (line 123). At the block the version is 0, owner() is zero and totalSupply() is 0: the path is dormant, with no votes to delegate, until anyone initializes the pool and someone stakes. An EIP-7702 delegation keeps recovering under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: permit: not in the code (selector 0xd505accf absent); delegateBySig is the only signed path.
- Ruled out: an ERC-1271 path: delegateBySig uses ECDSA.recover only, so a holder with real code is never asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

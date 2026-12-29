---
id: gvtoken-ea5edef1-signed-shortcut-lost
format: 2
title: gvEASE delegators lose the signed delegation once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A delegator loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  name: GvToken
  project: ease
  code: verified
  code_url: https://etherscan.io/address/0xea5edef175880b5c9f55457b5621dfeb1b19a32e#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell delegators that signed delegation stops once their account takes real code; a direct delegate call
  from the account keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  file: contracts/core/GvToken.sol
  line: 332
  has: address signatory = ecrecover(digest, v, r, s);
  says: a signed delegation counts for the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: refuse-zero
  source: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  file: contracts/core/GvToken.sol
  lines:
  - 333
  - 336
  has: signatory != address(0)
  says: a zero recovery is refused, which is what a real-code account returns under the change
  for:
  - evidence-1
  - justification
  - what
- id: guards
  source: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  file: contracts/core/GvToken.sol
  lines:
  - 337
  - 344
  has: nonce == nonces[signatory]++
  says: the signed delegation is guarded by a per-signer nonce and an expiry; no cap or window a function can reopen
  for:
  - notes
- id: direct
  source: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  file: contracts/core/Delegable.sol
  lines:
  - 72
  - 74
  has: return _delegate(msg.sender, delegatee);
  says: delegate hands the caller's own votes to the delegatee with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no final ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - what
- id: uninit
  call: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  fn: name()(string)
  is: ''
  says: the token name is empty, which only initialization sets, so the contract was never initialized
  for:
  - evidence-2
  - what
- id: staking-unset
  call: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  fn: stakingToken()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token deposits pull is unset, so a deposit cannot complete
  for:
  - what
- id: supply
  call: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  fn: totalSupply()(uint256)
  is: 0
  says: no gvEASE is outstanding at the block
  for:
  - evidence-2
  - what
- id: deposited
  call: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  fn: totalDeposited()(uint256)
  is: 0
  says: nothing was ever left deposited here
  for:
  - evidence-2
  - what
- id: owner-unset
  call: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is unset, so the owner-only settings are frozen
  for:
  - notes
- id: init-open
  source: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  file: contracts/core/GvToken.sol
  lines:
  - 111
  - 127
  has: ) external initializer {
  says: initialize has no owner gate and sets the staking token, so the dormant contract can be started again
  for:
  - notes
- id: permit-optional
  source: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  file: contracts/core/GvToken.sol
  lines:
  - 522
  - 533
  has: stakingToken.safeTransferFrom(from, address(this), amount);
  says: deposits pull the staking token through an optional permit and a transferFrom
  for:
  - notes
- id: team-name
  source: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  file: contracts/core/GvToken.sol
  line: 126
  has: metadata = MetaData("Growing Vote Ease", "gvEase", 18);
  says: the token is gvEASE, Growing Vote Ease, the vote token of the EASE protocol
  for:
  - project
  - what
- id: team-dao
  source: '0xea5edef175880b5c9f55457b5621dfeb1b19a32e'
  file: contracts/core/GvToken.sol
  line: 141
  has: as promised by EASE DAO when token migration from ARMOR to EASE
  says: the verified source names the EASE DAO as the team behind the contract
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xea5edef1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GvToken: its delegateBySig recovers with ecrecover and refuses a zero recovery, so a delegator
    whose account takes real code loses the signed delegation while a direct delegate call keeps working; an EIP-7702
    delegation still recovers, and no ERC-1271 selector is in the 16,917-byte code. PQ-19 (signed-shortcut-lost)
    re-rated LOW to INFORMATIONAL as a migration notice. Dormant, not closed: the contract was never initialized
    at the block (name empty, staking token unset, supply and deposits 0), but initialize has no owner gate and
    delegateBySig needs no initialization, so the notice stands for future users of a dormant contract under the
    unused-but-open precedent; the filed EaseToken and RcaController cards sit at other addresses of the same vanity
    family, and this address runs GvToken alone with no copies or proxy. Author and refuter agree; no correction
    was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover and reverts on zero (GvToken.sol:332-336), delegate is the signature-free direct twin, no ERC-1271 path exists, and no duplicate is filed."
  claims: "f47b6bb1db9fc2c6fb2147cd36b14cf79729887f992759befa615ebf602b1cea"
related: []
---

## What happens

A holder hands gvEASE votes to a delegate through a signed delegation or a direct call. A delegator whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. The contract is uninitialized at the block: no one holds gvEASE and nothing has been deposited.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xea5edef175880b5c9f55457b5621dfeb1b19a32e#code) recovers the delegator with ecrecover and refuses a zero recovery; delegate needs no signature.
- The token was never initialized ([its name](https://etherscan.io/address/0xea5edef175880b5c9f55457b5621dfeb1b19a32e#code) is empty) and its supply is 0: no one holds gvEASE yet.

## Reviewer notes

### Mechanism

delegateBySig (GvToken.sol 307-346) builds the EIP-712 digest of (delegatee, nonce, expiry), recovers the signatory with ecrecover (332), requires it non-zero (333-336), the per-signer nonce (337-340) and the expiry (341-344), then delegates the signatory's votes (345; _delegate in Delegable.sol 155-172). delegate (Delegable.sol 72-74) does the same act from msg.sender without a signature. ecrecover is called from Solidity with all remaining gas; the dossier lists no replay and no fixed gas. The source's only recovery is line 332; neither isValidSignature selector is in the runtime code. At the block the contract was never initialized: metadata and stakingToken are written only in initialize (111-127, one-shot, no owner gate; no setter for either), name() is empty and stakingToken() is zero, so every deposit reverts in the token pull (522-533; that call requires code at the token address, AddressUpgradeable.sol 135) and totalDeposited and totalSupply are 0, so no one holds gvEASE and any delegation here moves no votes. owner() is zero, so the owner-only setters are dead; initialize is open to anyone and delegateBySig needs no initialization, so the path is dormant, not closed. The deposit permit (522-532) is optional and its signature is checked in the staking token's contract, not here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for delegators with code: the source's only recovery is line 332, and neither isValidSignature selector is in the runtime code.
- Ruled out: not-affected because unused: uninitialized and no one holds gvEASE at the block, but initialize is open to anyone and delegateBySig needs no initialization, so the path is open; the card states the dormancy.
- Ruled out: a gas amount fixed in the code: ecrecover is called from Solidity with all remaining gas and no replay is listed, so nothing fails here with nobody migrating.
- Ruled out: a signature another party already holds and the contract re-checks later (the rated root issue): the delegation is executed in the same call that recovers it, so this stays a notice.
- Ruled out: the deposit's permit (522-532): optional, checked in the staking token's contract, and once a staking token is set, depositing without one stays open by a direct approve, so it is not this contract's recovery.
- Ruled out: a stored signer key: none; the recovery is trusted per call, and the owner functions change settings, not keys, with the owner unset at the block.
- Ruled out: other copies or proxies: the dossier lists none and the scaffold found no proxy; this address runs its own code alone.
- Ruled out: what the address holds: the tool's $0 read stands; deposits are the only way value enters and cannot complete with the staking token unset.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

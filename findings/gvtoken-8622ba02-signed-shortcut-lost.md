---
id: gvtoken-8622ba02-signed-shortcut-lost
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
  address: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  name: GvToken
  project: ease
  code: verified
  code_url: https://etherscan.io/address/0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c#code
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
  source: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  file: contracts/core/GvToken.sol
  line: 329
  has: address signatory = ecrecover(digest, v, r, s);
  says: a signed delegation counts for the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: refuse-zero
  source: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  file: contracts/core/GvToken.sol
  lines:
  - 330
  - 333
  has: signatory != address(0)
  says: a zero recovery is refused, which is what a real-code account returns under the change
  for:
  - action
  - evidence-1
  - justification
  - what
- id: guards
  source: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  file: contracts/core/GvToken.sol
  lines:
  - 334
  - 341
  has: nonce == nonces[signatory]++
  says: the signed delegation is guarded by a per-signer nonce and an expiry; no cap or window a function can reopen
  for:
  - notes
- id: direct
  source: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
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
  bytecode: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no final ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - what
- id: uninit
  call: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  fn: name()(string)
  is: ''
  says: the token name is empty, which only initialization sets, so the contract was never initialized
  for:
  - evidence-2
  - what
- id: staking-unset
  call: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  fn: stakingToken()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token deposits pull is unset, so a deposit cannot complete
  for:
  - what
- id: supply
  call: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  fn: totalSupply()(uint256)
  is: 0
  says: no gvEASE is outstanding at the block
  for:
  - evidence-2
  - what
- id: deposited
  call: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  fn: totalDeposited()(uint256)
  is: 0
  says: nothing was ever left deposited here
  for:
  - evidence-2
  - what
- id: owner-unset
  call: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is unset, so the owner-only settings are frozen
  for:
  - what
- id: init-open
  source: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  file: contracts/core/GvToken.sol
  lines:
  - 110
  - 124
  has: ) external initializer {
  says: initialize has no owner gate and sets the staking token, so the dormant contract can be started again
  for:
  - what
- id: init-call
  call: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  fn: initialize(address,address,address,address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000003'
  - '0x0000000000000000000000000000000000000004'
  - 0
  from: '0x0000000000000000000000000000000000000009'
  is: null
  says: initialize succeeds from an ordinary address at the block, so the contract is uninitialized and anyone can
    start it
  for:
  - what
- id: permit-optional
  source: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  file: contracts/core/GvToken.sol
  lines:
  - 507
  - 523
  has: stakingToken.safeTransferFrom(from, address(this), amount);
  says: deposits pull the staking token through an optional permit and a transferFrom
  for:
  - notes
- id: team-name
  source: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  file: contracts/core/GvToken.sol
  line: 123
  has: metadata = MetaData("Growing Vote Ease", "gvEase", 18);
  says: the token is gvEASE, Growing Vote Ease, the vote token of the EASE protocol
  for:
  - project
  - what
- id: team-dao
  source: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  file: contracts/core/GvToken.sol
  line: 138
  has: as promised by EASE DAO when token migration from ARMOR to EASE
  says: the verified source names the EASE DAO as the team behind the contract
  for:
  - project
- id: no-proxy
  storage: '0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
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
- who: r-8622ba02, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: gvEASE: delegateBySig recovers the signer with ecrecover (GvToken.sol 329), requires it non-zero
    (330-333), checks nonce and expiry (334-341), then delegates the signer''s votes; delegate does the same from
    msg.sender (Delegable.sol 72-74). No ERC-1271 selector; the contract is uninitialized at the block with zero
    supply and deposited, and initialize is open to anyone so the path is dormant, not closed. Re-rated LOW to INFORMATIONAL
    (PQ-19): only signed delegation stops when a delegator''s account takes real code; direct delegate remains.
    Refuter agreed; no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: gvEASE delegateBySig recovers with ecrecover and refuses a zero signer, while delegate acts directly; no ERC-1271 selector is present and the contract is uninitialized with zero supply at the block."
  claims: "81a4b40572a2ddac8ae716b7838975a6be9422d4a0afe39174ff600dfa67424e"
related: []
---

## What happens

A holder hands gvEASE votes to a delegate through a signed delegation or a direct call. A delegator whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. The contract is uninitialized at the block: no one holds gvEASE and nothing has been deposited.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c#code) recovers the delegator with ecrecover and refuses a zero recovery; delegate needs no signature.
- The token was never initialized ([its name](https://etherscan.io/address/0x8622ba02b70543311c2c6c35b82d7d9fbc4fbb7c#code) is empty) and its supply is 0: no one holds gvEASE yet.

## Reviewer notes

### Mechanism

delegateBySig (GvToken.sol 304-343) builds the EIP-712 digest of (delegatee, nonce, expiry), recovers the signatory with ecrecover (329), requires it non-zero (330-333), the per-signer nonce (334-337) and the expiry (338-341), then delegates the signatory's votes (342; _delegate in Delegable.sol 155-172). delegate (Delegable.sol 72-74) does the same act from msg.sender without a signature. ecrecover is called from Solidity with all remaining gas; the dossier lists no replay and no fixed gas. The source's only recovery is line 329; neither isValidSignature selector is in the runtime code. At the block the contract was never initialized: metadata and stakingToken are written only in initialize (110-124, one-shot, no owner gate; no setter for either), name() is empty and stakingToken() is zero, so every deposit reverts in the token pull (507-523; AddressUpgradeable.sol 135 requires code at the token address) and totalDeposited and totalSupply are 0, so no one holds gvEASE and any delegation here moves no votes. owner() is zero, so the owner-only setters are dead; initialize is open to anyone and delegateBySig needs no initialization, so the path is dormant, not closed. The deposit permit (512-521) is optional and its signature is checked in the staking token's contract, not here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for delegators with code: the source's only recovery is line 329, and neither isValidSignature selector is in the runtime code.
- Ruled out: not-affected because unused: uninitialized and no one holds gvEASE at the block, but initialize is open to anyone and delegateBySig needs no initialization, so the path is open; the card states the dormancy.
- Ruled out: a gas amount fixed in the code: ecrecover is called from Solidity with all remaining gas and no replay is listed, so nothing fails here with nobody migrating.
- Ruled out: a signature another party already holds and the contract re-checks later (the rated root issue): the delegation is executed in the same call that recovers it, so this stays a notice.
- Ruled out: the deposit's permit (512-521): optional, checked in the staking token's contract, and once a staking token is set, depositing without one stays open by a direct approve, so it is not this contract's recovery.
- Ruled out: a stored signer key: none; the recovery is trusted per call, and the owner functions change settings, not keys, with the owner unset at the block.
- Ruled out: other copies or proxies: the dossier lists no copies, the scaffold found no proxy and the EIP-1967 implementation slot is empty; this address runs its own code alone.
- Ruled out: what the address holds: the tool's $0 read stands at the block; no deposits were made here and the staking token is unset.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

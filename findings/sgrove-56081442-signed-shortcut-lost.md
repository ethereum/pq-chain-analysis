---
id: sgrove-56081442-signed-shortcut-lost
format: 2
title: Stakers with real-code accounts lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: A staker loses the signed path by moving its own account to real code; delegate still works by a
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5608144285eab640df97937a772a8737c1f88a72'
  name: SGrove
  code: verified
  code_url: https://etherscan.io/address/0x97d81550f30cf016ae72137b05926f1e2ba99cd4#code
  proxy_of: '0x97d81550f30cf016ae72137b05926f1e2ba99cd4'
  copies: 4
  family: 47f2848a5036b1217219ef06626ccc34
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Tell stakers to call delegate directly once their accounts take real code; signed delegation then fails
  for them.
evidence_level: source
checks:
- id: sig
  source: '0x97d81550f30cf016ae72137b05926f1e2ba99cd4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 177
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with the ECDSA library
  for:
  - action
  - evidence-1
  - justification
  - what
- id: expiry
  source: '0x97d81550f30cf016ae72137b05926f1e2ba99cd4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 174
  has: if (block.timestamp > expiry) {
  says: the only time limit is the expiry the signer chose
  for:
  - evidence-1
- id: nonce
  source: '0x97d81550f30cf016ae72137b05926f1e2ba99cd4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 183
  has: _useCheckedNonce(signer, nonce);
  says: the recovered signer's next nonce is consumed
  for:
  - evidence-1
- id: dlg
  source: '0x97d81550f30cf016ae72137b05926f1e2ba99cd4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 184
  has: _delegate(signer, delegatee);
  says: the recovered signer's votes move to the delegatee
  for:
  - what
- id: nopause
  source: '0x97d81550f30cf016ae72137b05926f1e2ba99cd4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 173
  has: ) public virtual {
  says: delegateBySig carries no pause or role modifier
  for:
  - evidence-1
  - what
- id: direct
  source: '0x97d81550f30cf016ae72137b05926f1e2ba99cd4'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 158
  - 161
  has: function delegate(address delegatee) public virtual {
  says: delegate moves the caller's votes by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrec
  source: '0x97d81550f30cf016ae72137b05926f1e2ba99cd4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile with all gas
  for:
  - what
- id: units
  source: '0x97d81550f30cf016ae72137b05926f1e2ba99cd4'
  file: src/SGrove.sol
  line: 517
  has: return _storage().staked[account];
  says: a staker's voting units are its active stake
  for:
  - what
- id: selfdel
  source: '0x97d81550f30cf016ae72137b05926f1e2ba99cd4'
  file: src/SGrove.sol
  line: 200
  has: if (delegates(msg.sender) == address(0)) _delegate(msg.sender, msg.sender);
  says: stake makes a staker with no delegate its own delegate
  for:
  - evidence-2
- id: stakein
  source: '0x97d81550f30cf016ae72137b05926f1e2ba99cd4'
  file: src/SGrove.sol
  line: 204
  has: $.grove.safeTransferFrom(msg.sender, address(this), amount);
  says: stakers deposit their own GROVE
  for:
  - notes
- id: impl
  storage: '0x5608144285eab640df97937a772a8737c1f88a72'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000097d81550f30cf016ae72137b05926f1e2ba99cd4'
  says: the proxy runs the SGrove implementation
  for:
  - what
- id: init
  call: '0x5608144285eab640df97937a772a8737c1f88a72'
  fn: modules()(address,address,address)
  is:
  - '0x24e7181c9ad81049cedda99bb124e13e54065b3c'
  - '0xcc07e7c4e5e35affd47b351e420a22c667d7f83d'
  - '0xaf559d1d59b33ca4b950ab2091372af8a773e234'
  says: the proxy is initialized with its token and fee vault addresses
  for:
  - what
- id: staked
  call: '0x5608144285eab640df97937a772a8737c1f88a72'
  fn: totalStaked()(uint256)
  is: 0
  says: no GROVE is actively staked at the block, so no account holds votes here yet
  for:
  - what
- id: domain
  call: '0x5608144285eab640df97937a772a8737c1f88a72'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Staked Forest Road Grove
  - '1'
  - 1
  - '0x5608144285eab640df97937a772a8737c1f88a72'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the signing domain is set at this address
  for:
  - what
- id: paused
  call: '0x5608144285eab640df97937a772a8737c1f88a72'
  fn: paused()(bool)
  is: false
  says: staking is not paused at the block
  for:
  - what
- id: noinit
  source: '0x97d81550f30cf016ae72137b05926f1e2ba99cd4'
  file: src/SGrove.sol
  line: 141
  has: _disableInitializers();
  says: the implementation's constructor locks its own initializer
  for:
  - notes
- id: no1271
  bytecode: '0x97d81550f30cf016ae72137b05926f1e2ba99cd4'
  has: 1626ba7e
  absent: true
  says: the implementation never asks an account through ERC-1271
  for:
  - evidence-1
- id: no1271s
  bytecode: '0x97d81550f30cf016ae72137b05926f1e2ba99cd4'
  has: 0b135d3f
  absent: true
  says: the shifted form of the ERC-1271 selector is absent too
  for:
  - evidence-1
- id: staked-zero
  call: '0x5608144285eab640df97937a772a8737c1f88a72'
  fn: totalStaked()(uint256)
  is: 0
  says: no GROVE is actively staked at the block
  for:
  - notes
- id: reserve
  call: '0x5608144285eab640df97937a772a8737c1f88a72'
  fn: coverageReserve()(uint256)
  is: 10000000000000000000000
  says: the coverage reserve is 10,000 USDfr
  for:
  - notes
- id: usdfr-held
  call: '0xcc07e7c4e5e35affd47b351e420a22c667d7f83d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5608144285eab640df97937a772a8737c1f88a72'
  is: 10000000000000000000000
  says: the address holds exactly 10,000 USDfr, all of it the coverage reserve
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-56081442, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the address holds 10,000 USDfr, all coverage reserve funded by the protocol or anyone
    via fundCoverage, and no stake; value.whose should be operator (or mixed), not users (the card was edited after
    this answer)'
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SGrove staking proxy: delegateBySig recovers the staker with ECDSA only, no ERC-1271 path, while
    delegate does the same act directly: PQ-19 INFORMATIONAL. Live: no pause on the path; totalStaked() is 0 at
    block 26438999. Correction from the refuter: whose was users, but nothing is staked and the 10,000 USDfr held
    is the coverage reserve, which anyone can fund, so whose is left open as a question and the card stays a candidate.
    No project (banners only). Card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (VotesUpgradeable.sol:166-185) has no modifier and recovers the staker via ECDSA, no 1271 in code; delegate (158-161) remains; paused false, totalStaked 0 as stated"
  claims: "61995d43c5ffd5dca12b437fb4c4539dc2a54b3efabfdabfed14beeab057b9b5"
related: []
---

## What happens

Stakers can hand their votes to a delegate by calling delegate, or by an ECDSA-signed message anyone submits; the signed way has no pause. No stake is active at the block; staking is open. A staker whose account takes real code loses the signed way; delegate still works, as does a 7702 delegation.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x97d81550f30cf016ae72137b05926f1e2ba99cd4#code) recovers the signer with ECDSA after an expiry check, uses its nonce, and has no pause or ERC-1271 path.
- [delegate](https://etherscan.io/address/0x97d81550f30cf016ae72137b05926f1e2ba99cd4#code) does the same act for the caller, and stake makes a staker with no delegate its own delegate.

## Reviewer notes

### Mechanism

The proxy runs SGrove, which inherits VotesUpgradeable. delegateBySig (VotesUpgradeable.sol lines 166-185) has no modifier: it rejects an expired signature, recovers the signer with the ECDSA library (ecrecover builtin), consumes that signer's next nonce and moves the signer's voting units (its active stake, SGrove line 517) to the delegatee. The recovered address is the staker itself, not a stored key. The implementation's code has no ERC-1271 selector, so a staker whose account has real code gets an empty recovery under EIP-8151 and the call reverts. delegate (lines 158-161) does the same for the caller, and stake self-delegates a staker with no delegate (SGrove line 200).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for stakers with code: the selector 0x1626ba7e and its shifted form 0x0b135d3f are absent from the implementation's code.
- Ruled out: a fixed gas amount to the precompile: ECDSA.sol line 148 calls the ecrecover builtin with no gas argument.
- Ruled out: a guard that closes the signed path: delegateBySig's declaration carries no modifier; expiry and nonce are per signature.
- Ruled out: a stored signer: the recovered address is the account whose votes move (line 184).
- Ruled out: the implementation alone being the address in use: its constructor disables initializers (SGrove line 141); the row address is the proxy whose implementation slot points at it.

### Questions

- Whose the 10,000 USDfr coverage reserve is: anyone can fund it, and no check shows who did.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

---
id: puritoken-f5151146-signed-shortcut-lost
format: 2
title: Puricoin holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed paths by moving to real code; approve and delegate still do the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5151146e51260898c46666cbce7797072b34118'
  name: Puritoken
  code: verified
  code_url: https://etherscan.io/address/0xf5151146e51260898c46666cbce7797072b34118#code
  copies: 4
  family: d1237508910dc88f2d99653b49000c23
  upgradeable: 'no'
  admin: '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to use approve and delegate; permit and delegateBySig stop
  working for them.
evidence_level: source
checks:
- id: recover
  source: '0xf5151146e51260898c46666cbce7797072b34118'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover with all remaining gas
  for:
  - evidence-1
  - what
- id: permit
  source: '0xf5151146e51260898c46666cbce7797072b34118'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 64
  has: if (signer != owner) {
  says: permit sets the allowance only when ECDSA recovers the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegatebysig
  source: '0xf5151146e51260898c46666cbce7797072b34118'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 154
  - 161
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the address ECDSA recovers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf5151146e51260898c46666cbce7797072b34118'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0xf5151146e51260898c46666cbce7797072b34118'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 135
  - 138
  has: address account = _msgSender();
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xf5151146e51260898c46666cbce7797072b34118'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: paused
  call: '0xf5151146e51260898c46666cbce7797072b34118'
  fn: paused()(bool)
  is: true
  says: the token is paused at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0xf5151146e51260898c46666cbce7797072b34118'
  fn: owner()(address)
  is: '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7'
  says: the owner is this account
  for:
  - evidence-3
  - what
  - whose
- id: owner-code
  code: '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation
  for:
  - notes
- id: owner-nonce
  nonce: '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: unpause
  source: '0xf5151146e51260898c46666cbce7797072b34118'
  file: contracts/Puritoken.sol
  lines:
  - 75
  - 77
  has: function unpause() external onlyOwner {
  says: the owner can lift the pause
  for:
  - notes
- id: supply
  call: '0xf5151146e51260898c46666cbce7797072b34118'
  fn: totalSupply()(uint256)
  is: '100000000000000001801000000'
  says: about 100,000,000 PUR (18 decimals) exist
  for:
  - evidence-3
  - what
  - whose
- id: owner-balance
  call: '0xf5151146e51260898c46666cbce7797072b34118'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7'
  is: '100000000000000001801000000'
  says: the owner holds the whole supply
  for:
  - evidence-3
  - what
  - whose
- id: owner-permit-nonce
  call: '0xf5151146e51260898c46666cbce7797072b34118'
  fn: nonces(address)(uint256)
  args:
  - '0x6ec351f75ff07cdd11ed61c6e2fa2d2064c485b7'
  is: 0
  says: the owner has never used permit or delegateBySig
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
- who: r-f5151146, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: permit and delegateBySig are ECDSA-only, and approve and delegate stay open'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA only; approve and delegate stay open and the pause doesn't gate them: PQ-19, INFORMATIONAL."
  claims: "6046ddc13811ccfe26540e7d3d5c8d3904bcd695c1d932f320c01b089c1d2f28"
related: []
---

## What happens

Puricoin sets an allowance or a vote delegate by a direct call, or by the holder's ECDSA signature (permit, delegateBySig). A holder whose account takes real code loses the signed paths only; an EIP-7702 delegation keeps working. At the block the token is paused and its owner holds the whole supply.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0xf5151146e51260898c46666cbce7797072b34118#code) act only for the address ECDSA recovers from the signature.
- [approve and delegate](https://etherscan.io/address/0xf5151146e51260898c46666cbce7797072b34118#code) do the same for the caller with no signature.
- [The token](https://etherscan.io/address/0xf5151146e51260898c46666cbce7797072b34118#readContract) is paused, and its owner holds all of its supply.

## Reviewer notes

### Mechanism

Puritoken (contracts/Puritoken.sol) inherits OpenZeppelin v5 ERC20, ERC20Burnable, ERC20Pausable, ERC20Permit, ERC20Votes and Ownable, and overrides neither permit, approve, delegate nor delegateBySig. permit (ERC20Permit.sol lines 42-65) recovers the EIP-712 signer with ECDSA.recover and reverts unless it equals the owner argument, then sets that owner's allowance. delegateBySig (Votes.sol lines 143-162) recovers the signer with ECDSA.recover and delegates the signer's votes. ECDSA.tryRecover calls ecrecover with all remaining gas (ECDSA.sol line 190), so no gas amount is fixed. approve (ERC20.sol lines 120-124) and delegate (Votes.sol lines 135-138) do the same for msg.sender with no signature. Neither goes through _update, so the pause does not block them. At block 26,438,999 paused() is true (ERC20Pausable._update reverts on transfers, mints and burns), owner() is 0x6ec3...85b7, an account with an EIP-7702 delegation and nonce 68, which can call unpause (Puritoken.sol lines 75-77), and that owner holds all 100,000,000.000000001801 PUR of the supply. The owner has used neither permit (nonce 0) nor delegation (delegates is zero).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit and delegateBySig have none, and the runtime code holds no isValidSignature(bytes32,bytes) selector.
- Ruled out: a failure with nobody migrating: ecrecover gets all remaining gas, no fixed amount.
- Ruled out: a closed path: the pause blocks transfers only; permit, approve and the delegation functions do not pass through _update, and the owner, a live account, can unpause.
- Ruled out: unused implementation code: not a proxy; the constructor minted the supply at this address to its owner, who holds it at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.

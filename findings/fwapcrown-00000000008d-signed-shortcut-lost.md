---
id: fwapcrown-00000000008d-signed-shortcut-lost
format: 2
title: zFWAP holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: holders still approve a spender by a direct call, so nothing is
  locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000008d00fdaebf0953a758f3489f2d7763'
  name: FWAPCrown
  code: verified
  code_url: https://etherscan.io/address/0x00000000008d00fdaebf0953a758f3489f2d7763#code
  copies: 1
  admin: '0x0de51e6ca279abcadd601bd1e4bad2590759ee15'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x00000000008d00fdaebf0953a758f3489f2d7763'
  file: dependencies/solady-0.1.26/src/tokens/ERC20.sol
  lines:
  - 389
  - 397
  has: function permit(
  says: the token has an EIP-2612 permit taking v, r, s
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x00000000008d00fdaebf0953a758f3489f2d7763'
  file: dependencies/solady-0.1.26/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x00000000008d00fdaebf0953a758f3489f2d7763'
  file: dependencies/solady-0.1.26/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x00000000008d00fdaebf0953a758f3489f2d7763'
  has: 631626ba7e
  absent: true
  says: the code never pushes the ERC-1271 isValidSignature selector
  for:
  - what
- id: approve
  source: '0x00000000008d00fdaebf0953a758f3489f2d7763'
  file: dependencies/solady-0.1.26/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: a holder can set the same allowance by calling approve directly
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x00000000008d00fdaebf0953a758f3489f2d7763'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares have been minted
  for:
  - evidence-2
  - what
- id: transfers
  call: '0x00000000008d00fdaebf0953a758f3489f2d7763'
  fn: transfersEnabled()(bool)
  is: false
  says: share transfers are turned off
  for:
  - evidence-2
  - what
- id: phase
  call: '0x00000000008d00fdaebf0953a758f3489f2d7763'
  fn: phase()(uint8)
  is: 0
  says: the campaign is in its Fundraising phase
  for:
  - notes
- id: gate
  source: '0x00000000008d00fdaebf0953a758f3489f2d7763'
  file: src/FWAPCrown.sol
  line: 732
  has: if (!transfersEnabled || phase == Phase.DrawPending) revert TransfersDisabled();
  says: a transfer between holders reverts while transfers are off or a draw is pending
  for:
  - what
- id: tfgate
  source: '0x00000000008d00fdaebf0953a758f3489f2d7763'
  file: dependencies/solady-0.1.26/src/tokens/ERC20.sol
  line: 258
  has: _beforeTokenTransfer(from, to, amount);
  says: transferFrom, which spends a permit allowance, runs that transfer guard first
  for:
  - what
- id: setter
  source: '0x00000000008d00fdaebf0953a758f3489f2d7763'
  file: src/FWAPCrown.sol
  lines:
  - 228
  - 229
  has: function setTransfersEnabled(bool enabled) external onlyOwner {
  says: only the owner can turn transfers on
  for:
  - evidence-2
  - what
- id: owner
  call: '0x00000000008d00fdaebf0953a758f3489f2d7763'
  fn: owner()(address)
  is: '0x0de51e6ca279abcadd601bd1e4bad2590759ee15'
  says: the owner is set
  for:
  - what
- id: owner-eoa
  code: '0x0de51e6ca279abcadd601bd1e4bad2590759ee15'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: no-renounce
  source: '0x00000000008d00fdaebf0953a758f3489f2d7763'
  file: src/FWAPCrown.sol
  line: 548
  has: revert OwnershipRenunciationDisabled();
  says: the owner cannot be renounced
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x00000000008d00fdaebf0953a758f3489f2d7763'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: fwa-bal
  call: '0xa0df17b5ac76ababa36e1450e2cbcd18a620c845'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00000000008d00fdaebf0953a758f3489f2d7763'
  is: 0
  says: the contract holds no FWA reward token
  for:
  - notes
- id: wrapper-bal
  call: '0x000000000000003607fce1ac9e043a86675c5c2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00000000008d00fdaebf0953a758f3489f2d7763'
  is: 0
  says: the contract holds no wrapped CryptoPunk
  for:
  - notes
- id: deposits-open
  call: '0x00000000008d00fdaebf0953a758f3489f2d7763'
  fn: depositsOpen()(bool)
  is: 'true'
  says: deposits are open at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x0de51e6ca279abcadd601bd1e4bad2590759ee15'
  is: 0
  says: the owner has sent no transaction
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
- who: r-00000000, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FWAPCrown (zFWAP) deployment: permit accepts only ECDSA, no ERC-1271; a holder whose account takes
    real code keeps approve. INFORMATIONAL PQ-19; permit dormant (no shares and transfers off until the owner key
    turns them on; deposits are open). Refuter agreed; after verification checks of depositsOpen and the owner''s
    nonce were added and an Etherscan line dropped.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ecrecovers with all gas and compares to owner, no 1271 (ERC20.sol 448,454; selector absent); approve (186) remains; transfersEnabled false, supply 0 read and stated"
  claims: "216c1be153d880fab88dcde5e4ef92b382b07de8708a8358d97127d623b64b60"
related: []
---

## What happens

This campaign share token lets a holder approve a spender by a permit signature, checked with ECDSA only, or by calling approve. A holder whose account takes real code loses permit; approve keeps working. Permit is live, but no shares exist yet and the owner has transfers off.

## Evidence

- [permit](https://etherscan.io/address/0x00000000008d00fdaebf0953a758f3489f2d7763#code) recovers the signer with ECDSA and reverts unless it equals the owner; approve sets the allowance directly.
- [transfersEnabled](https://etherscan.io/address/0x00000000008d00fdaebf0953a758f3489f2d7763#readContract) is false and totalSupply is 0; only the owner can turn transfers on.

## Reviewer notes

### Mechanism

FWAPCrown inherits Solady 0.1.26 ERC20. permit (ERC20.sol 389-468) checks the deadline, hashes the EIP-712 permit with the owner's nonce, calls the ecrecover precompile with all gas (line 448) and reverts InvalidPermit unless the result equals the owner (line 454); there is no ERC-1271 branch. approve (line 186) sets the same allowance for msg.sender without a signature. Permit has no pause or phase guard. The allowance is spent by transferFrom, which first runs _beforeTokenTransfer (line 258); FWAPCrown's override (line 732) reverts unless transfersEnabled is true and the phase is not DrawPending. At the block the phase is Fundraising, transfersEnabled is false, totalSupply is 0. setTransfersEnabled (lines 228-229) is onlyOwner; the owner is an EOA with no code that has sent no transaction, presumed live, and renounceOwnership is disabled (line 547-548).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is pushed in the runtime code, and permit has no code-size branch (ERC20.sol 389-468).
- Ruled out: a fixed gas amount: the precompile call forwards gas() (line 448), so nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has no pause; transfers can be turned on by the live owner, and the contract is in its Fundraising phase with deposits open.
- Ruled out: unpriced holdings: the FWA token and the CryptoPunks 721 wrapper show 0 balance for this address, and it holds 0 ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

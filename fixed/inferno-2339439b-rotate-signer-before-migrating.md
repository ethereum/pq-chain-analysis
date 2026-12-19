---
id: inferno-2339439b-rotate-signer-before-migrating
format: 2
title: Inferno whitelist passes stop working if its owner account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can transfer ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  name: Inferno
  code: verified
  code_url: https://etherscan.io/address/0x2339439b4113e85e3ad263c186d33435a7ea40e8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x28d14b0261df7ac387cf05565fa98648bff3201e'
value:
  usd: 6226
  whose: operator
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Transfer ownership to a new key with transferOwnership before the owner account moves to real code, if passes
  are still used.
evidence_level: source
checks:
- id: wl
  source: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  file: Inferno.sol
  line: 1653
  has: function mintKeyWhitelist(address to, string calldata sign, string calldata phase, uint8 _v, bytes32 _r,
    bytes32 _s) public payable onlyValidAccess( phase, _v, _r, _s) {
  says: the whitelist mint runs the signature check
  for:
  - what
- id: modifier
  source: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  file: Inferno.sol
  line: 2024
  has: require( isValidAccessMessage(msg.sender, phase, _v, _r, _s), "Not whitelisted");
  says: a pass that does not validate reverts the mint
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  file: Inferno.sol
  line: 2044
  has: address recoverd = ecrecover(
  says: the pass is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  file: Inferno.sol
  line: 2055
  has: return owner == recoverd;
  says: the recovered address must be the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  file: Inferno.sol
  lines:
  - 33
  - 36
  has: function transferOwnership(address newOwner) public onlyOwner {
  says: the owner replaces itself by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  fn: owner()(address)
  is: '0x28d14b0261df7ac387cf05565fa98648bff3201e'
  says: the owner whose signature the whitelist accepts
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x28d14b0261df7ac387cf05565fa98648bff3201e'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - justification
- id: phasecap
  source: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  file: Inferno.sol
  line: 1664
  has: if(_tokenCounter.current() + 1 > _initialPhaseCount + _phaseMaxSupply) {
  says: a whitelist mint beyond the phase supply reverts
  for:
  - what
- id: maxphase
  call: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  fn: maxPhaseSupply()(uint256)
  is: '0'
  says: the current phase has no whitelist supply
  for:
  - what
- id: supply
  call: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  fn: totalSupply()(uint256)
  is: '927'
  says: 927 keys minted
  for:
  - what
- id: phasesupply
  call: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  fn: totalPhaseSupply()(uint256)
  is: '64'
  says: the phase started at 863, below the 928th key
  for:
  - what
- id: public
  source: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  file: Inferno.sol
  line: 1725
  has: function mintKeyPublic(address to, string calldata sign) public payable {
  says: the public mint takes no signature
  for:
  - what
- id: salepublic
  call: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  fn: isSalePublic()(bool)
  is: 'true'
  says: the public sale is on
  for:
  - what
- id: paused
  call: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  fn: paused()(bool)
  is: 'false'
  says: sales are not paused
  for:
  - what
- id: setphase
  source: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  file: Inferno.sol
  line: 1864
  has: function setPhase(bool updateSupply, uint256 phaseSupply, string memory phase) public onlyRole(PAUSER_ROLE)
    {
  says: a pauser can open a new whitelist phase
  for:
  - notes
- id: pauser
  call: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x28d14b0261df7ac387cf05565fa98648bff3201e'
  is: 'true'
  says: the owner holds PAUSER_ROLE
  for:
  - notes
- id: withdraw
  source: '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  file: Inferno.sol
  line: 2059
  has: '(bool success,) = dantes_castodial.call{value: address(this).balance}("");'
  says: the owner withdraws the sale proceeds to a fixed address set in the code
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2339439b4113e85e3ad263c186d33435a7ea40e8'
  is: '3450000000000000000'
  says: the contract holds 3.45 ETH of sale proceeds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2339439b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17). Inferno''s whitelist mint accepts a pass only
    when ecrecover returns the stored owner, with no ERC-1271 path; the owner (no code, 29 transactions) can transferOwnership.
    The whitelist phase is closed (maxPhaseSupply 0) but the owner can open a new one with setPhase, so it is paused,
    not closed for good; the public mint needs no signature. The 3.45 ETH is sale proceeds the owner withdraws to
    a fixed team address. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidAccessMessage returns owner == ecrecover(...) (Inferno.sol:2044-2055); codeless owner can transferOwnership (33-36); phase closed now, reopenable by setPhase"
  claims: "966cf1b7953364d453bbce6a846a4a14f0711a4a502ad761adc4832b9f665caa"
related: []
---

## What happens

Inferno's whitelist mint accepts a pass only if ECDSA recovers the owner's address from it. If the owner account takes real code, passes fail until ownership moves to a new key; an EIP-7702 delegation still works. The whitelist phase is closed at the block; the public mint, needing no pass, is open.

## Evidence

- The [verified source](https://etherscan.io/address/0x2339439b4113e85e3ad263c186d33435a7ea40e8#code) recovers each whitelist pass with ecrecover and accepts it only when it equals the owner.
- The [owner](https://etherscan.io/address/0x28d14b0261df7ac387cf05565fa98648bff3201e), an account without code, can hand ownership to a new key with transferOwnership.

## Reviewer notes

### Mechanism

mintKeyWhitelist (line 1653) runs the onlyValidAccess modifier (line 2024), which calls isValidAccessMessage: it hashes this contract, msg.sender and the phase, recovers the signer with ecrecover (line 2044) and returns owner == recovered (line 2055). owner is set by the Ownable constructor and replaced by transferOwnership (lines 33-36, onlyOwner, a direct call). At block 26,438,999 the phase is 'general' with _phaseMaxSupply 0, totalSupply 927 and totalPhaseSupply 64, so the phase start is 863 and line 1664 reverts every whitelist mint ('Current phase has minted out'). The owner holds PAUSER_ROLE and can reopen a whitelist phase with setPhase (lines 1864-1869). mintKeyPublic (line 1725) needs no signature; the sale is public and not paused. withdrawAll (line 2059) sends the balance to a fixed custodial address on the owner's call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: isValidAccessMessage has none (lines 2028-2056).
- Ruled out: path closed for good: the whitelist phase is minted out at the block, but the owner holds PAUSER_ROLE and setPhase (lines 1864-1869) can open a new phase.
- Ruled out: a rated issue: no fixed gas amount; ecrecover is called through Solidity with all gas (line 2044), and no replay is listed for this code.
- Ruled out: an unset or contract key: owner() is 0x28d1…201e, which has no code and nonce 29 at the block; it is the address recovered in 190 historical whitelist mints.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

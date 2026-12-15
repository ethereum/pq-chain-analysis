---
id: veumora-0ef3ac28-signed-shortcut-lost
format: 2
title: veUmora permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Holders who move to real code lose permit but keep approve by a direct call; nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ef3ac28e891f04c821211cca1e9a28b267d12fb'
  name: veUmora
  code: verified
  code_url: https://etherscan.io/address/0x0ef3ac28e891f04c821211cca1e9a28b267d12fb#code
  copies: 3
  family: 7ec6a8dfba92cfaa52c1e7d1b5dc7bfb
  upgradeable: 'no'
  admin: '0x7ca6f9cd0b8cc68c462ee7121588565107c35718'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x0ef3ac28e891f04c821211cca1e9a28b267d12fb'
  file: Umora/veUmora.sol
  lines:
  - 769
  - 770
  has: 'require(signer != address(0) && signer == owner, "ERC20Permit: Invalid signature");'
  says: permit recovers the signer with ecrecover and requires it to be the holder named in the call
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: permit-approve
  source: '0x0ef3ac28e891f04c821211cca1e9a28b267d12fb'
  file: Umora/veUmora.sol
  line: 773
  has: _approve(owner, spender, amount);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: permit-store
  source: '0x0ef3ac28e891f04c821211cca1e9a28b267d12fb'
  file: Umora/veUmora.sol
  lines:
  - 1022
  - 1023
  has: _allowedValue[owner][spender] = value;
  says: veUmora's _approve, which permit calls, writes the _allowedValue mapping
  for:
  - evidence-2
- id: approve
  source: '0x0ef3ac28e891f04c821211cca1e9a28b267d12fb'
  file: Umora/veUmora.sol
  line: 1015
  has: function approve( address spender, uint256 value ) public override returns (bool) {
  says: veUmora has a direct approve that takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-store
  source: '0x0ef3ac28e891f04c821211cca1e9a28b267d12fb'
  file: Umora/veUmora.sol
  line: 1016
  has: _allowedValue[ msg.sender ][ spender ] = value;
  says: approve writes the same allowance mapping for the caller
  for:
  - evidence-2
  - what
- id: permit-deadline
  source: '0x0ef3ac28e891f04c821211cca1e9a28b267d12fb'
  file: Umora/veUmora.sol
  line: 762
  has: 'require(block.timestamp <= deadline, "Permit: expired deadline");'
  says: permit's only time guard is the deadline the caller passes
  for:
  - evidence-3
- id: no-1271
  selector: '0x0ef3ac28e891f04c821211cca1e9a28b267d12fb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: has-permit
  selector: '0x0ef3ac28e891f04c821211cca1e9a28b267d12fb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes permit
  for:
  - evidence-3
- id: initialized
  call: '0x0ef3ac28e891f04c821211cca1e9a28b267d12fb'
  fn: initializer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: initialize has run at this address (it clears initializer)
  for:
  - evidence-3
- id: staking
  call: '0x0ef3ac28e891f04c821211cca1e9a28b267d12fb'
  fn: stakingContract()(address)
  is: '0xc2ba6ef70b017cf0eea8783263d345f07992736d'
  says: initialize set the staking contract that received the supply
  for:
  - evidence-3
- id: pragma
  source: '0x0ef3ac28e891f04c821211cca1e9a28b267d12fb'
  file: Umora/veUmora.sol
  line: 2
  has: pragma solidity 0.7.5;
  says: compiler pragma; the permit code is inline, no OpenZeppelin SignatureChecker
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
- who: r-0ef3ac28, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: veUmora, set up at its own address (initializer cleared, staking contract set): permit ECDSA-only,
    approve the direct twin, live. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit uses ecrecover against the owner, approve writes the same allowance; only deadline and nonce guard it; initialized and staking set read"
  claims: "9dc84b03d1b137582a71cc89d9daa619e389308f3fd20bbf1b3c854cd4bfc064"
related: []
---

## What happens

veUmora's permit sets an allowance when an ECDSA signature recovers to the holder, and never asks a holder with code through ERC-1271. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and a direct approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0x0ef3ac28e891f04c821211cca1e9a28b267d12fb#code) recovers the signer with ecrecover and requires it to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0x0ef3ac28e891f04c821211cca1e9a28b267d12fb#code) sets the same allowance for the caller with no signature.
- [permit](https://etherscan.io/address/0x0ef3ac28e891f04c821211cca1e9a28b267d12fb#code) checks only the deadline and holder's nonce, with no pause or owner switch; the token is set up, so it is live.

## Reviewer notes

### Mechanism

permit (veUmora.sol lines 753-774, in ERC20Permit) checks block.timestamp <= deadline (762), hashes the EIP-2612 struct with the holder's current nonce and the immutable domain separator, recovers the signer with the raw ecrecover precompile (769) and requires it non-zero and equal to owner (770), then increments the nonce and calls _approve (773). veUmora overrides _approve (1022-1025), which writes _allowedValue[owner][spender], the same mapping approve writes for msg.sender (1015-1019). No branch asks a signer with code through ERC-1271. Guards on the path: the caller's deadline and the holder's nonce, nothing else; no pause, phase or owner-settable switch exists in the source, so the path is live wherever the code runs. The token is a rebasing staked token: initialize (893-904), callable once by the deployer, gives all gons to the staking contract and clears initializer.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the source has no isValidSignature call and the runtime code lacks its selector.
- Ruled out: a fixed gas amount to the precompile: permit calls ecrecover directly, which forwards all gas.
- Ruled out: a stored signer: the recovered address is compared only with the owner argument; the owner of the contract plays no part in permit.
- Ruled out: not in use: initialize ran here (initializer is zero) and set staking contract 0xc2ba6ef70b017cf0eea8783263d345f07992736d.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

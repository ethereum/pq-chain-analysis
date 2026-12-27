---
id: red-320ef24b-fixed-signer
format: 2
title: RED token claims stop if its unreplaceable owner key takes real code
status: confirmed
severity: INFORMATIONAL
justification: If the owner key takes real code, claimants lose their mint and cannot make it vouch; nothing replaces
  it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x320ef24b0846b8811935f073c0b665ad0a6af82a'
  name: RED
  code: verified
  code_url: https://etherscan.io/address/0x320ef24b0846b8811935f073c0b665ad0a6af82a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xccd5d0e31161e341d15c339244fd72faafc7cf31'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep the owner key''s account free of real code while users still claim RED: each claim is checked when
  it is made.'
evidence_level: source
checks:
- id: recover
  source: '0x320ef24b0846b8811935f073c0b665ad0a6af82a'
  file: contracts/RED.sol
  lines:
  - 60
  - 73
  has: owner == ecrecover(
  says: mint requires the ECDSA-recovered address to equal the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claimed
  source: '0x320ef24b0846b8811935f073c0b665ad0a6af82a'
  file: contracts/RED.sol
  line: 49
  has: require(alreadyClaimed[msg.sender] != true, "Already claimed");
  says: each caller can claim once
  for:
  - what
- id: pay
  source: '0x320ef24b0846b8811935f073c0b665ad0a6af82a'
  file: contracts/RED.sol
  line: 77
  has: _mint(msg.sender, 1000 ether);
  says: a valid claim mints 1,000 RED to the caller
  for:
  - what
- id: who-sends
  source: '0x320ef24b0846b8811935f073c0b665ad0a6af82a'
  file: contracts/RED.sol
  lines:
  - 52
  - 57
  has: msg.sender,
  says: 'the signed hash is the caller''s own address: the claimant sends the owner''s signature'
  for:
  - justification
  - what
- id: set-once
  source: '0x320ef24b0846b8811935f073c0b665ad0a6af82a'
  file: contracts/RED.sol
  line: 30
  has: owner = msg.sender;
  says: the constructor sets the owner to the deployer
  for:
  - evidence-2
  - justification
  - what
- id: no-transfer
  selector: '0x320ef24b0846b8811935f073c0b665ad0a6af82a'
  fn: transferOwnership(address)
  absent: true
  says: the runtime code has no transferOwnership
  for:
  - evidence-2
  - justification
  - what
- id: no-setowner
  selector: '0x320ef24b0846b8811935f073c0b665ad0a6af82a'
  fn: setOwner(address)
  absent: true
  says: the runtime code has no setOwner
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x320ef24b0846b8811935f073c0b665ad0a6af82a'
  fn: owner()(address)
  is: '0xccd5d0e31161e341d15c339244fd72faafc7cf31'
  says: the owner key at the block
  for:
  - action
  - what
- id: owner-code
  code: '0xccd5d0e31161e341d15c339244fd72faafc7cf31'
  is: empty
  says: the owner key's account has no code at the block
  for:
  - action
- id: supply
  call: '0x320ef24b0846b8811935f073c0b665ad0a6af82a'
  fn: totalSupply()(uint256)
  is: 37000000000000000000000
  says: 37,000 RED minted, 37 claims
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-320ef24b, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RED lets an account claim 1,000 tokens once, on a signature of owner, set only in the constructor.
    Claimants send the call and cannot make the owner vouch: third-party, INFORMATIONAL, since only a free claim
    is refused. XATU shows the 37 claims ended in block 18,716,509; the path is still open. The refuter agrees.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires ecrecover to equal the owner, written only in the constructor; the signed hash is the caller's own address; no setter selector in the code"
  claims: "83fc461531635b887603ecc07c4b744d94c7780562cec13faf1f66a6bcdddf3c"
related: []
---

## What happens

RED mints 1,000 tokens once to each caller that brings a signature from its owner key, set at deployment and replaced by no function. If that key's account takes real code, claims fail and claimants cannot make it vouch; an EIP-7702 delegation keeps working. 37,000 RED have been minted.

## Evidence

- [mint](https://etherscan.io/address/0x320ef24b0846b8811935f073c0b665ad0a6af82a#code) recovers the signature with ecrecover and requires it to equal the stored owner.
- [The constructor](https://etherscan.io/address/0x320ef24b0846b8811935f073c0b665ad0a6af82a#code) sets the owner, and the code has no function that changes it.

## Reviewer notes

### Mechanism

mint (RED.sol, lines 37-78) refuses a caller that already claimed (line 49), hashes the caller's address with the string RED, and requires ecrecover of the eth_sign digest of that hash to equal the stored owner (lines 60-73); it then marks the caller as claimed and mints 1,000 RED to it (lines 76-77). owner is written only in the constructor (line 30) as the deployer; the runtime code has no transferOwnership or setOwner selector and the Solady ERC20 base has no owner functions. At the block owner() is 0xccd5d0e3..., an account with no code and nonce 9, and totalSupply is 37,000 RED (37 claims). Amended text: claimants send the owner's signature and lose their mint when it is refused; they cannot make the owner's account vouch, and no direct call replaces the key: unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: mint calls only ecrecover (lines 60-73).
- Ruled out: a rated issue: Solidity's ecrecover forwards all gas, and no signature another party acted on is checked later; claims break only if the owner key moves to real code.
- Ruled out: path closed for good: the contract has no pause, cap or end date in its source, and the owner key is set and has no code at the block.
- Ruled out: a second way to mint: _mint is reached only from mint (lines 37-78).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.

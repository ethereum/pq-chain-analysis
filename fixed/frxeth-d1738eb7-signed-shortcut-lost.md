---
id: frxeth-d1738eb7-signed-shortcut-lost
format: 2
title: 'Unminted frxETH copy: permit stops for accounts that take real code'
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd1738eb733a636d1b8665f48bc8a24da889c2562'
  name: frxETH
  label: 'deployed by Frax Finance: Deployer 4'
  code: verified
  code_url: https://etherscan.io/address/0xd1738eb733a636d1b8665f48bc8a24da889c2562#code
  copies: 7
  family: a967867880a1fae5b912fe7f0db1f6a1
  upgradeable: 'no'
  admin: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving an account to real code, set allowances with approve instead of a signed permit.
evidence_level: source
checks:
- id: permit
  source: '0xd1738eb733a636d1b8665f48bc8a24da889c2562'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  lines:
  - 64
  - 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd1738eb733a636d1b8665f48bc8a24da889c2562'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve
  source: '0xd1738eb733a636d1b8665f48bc8a24da889c2562'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 140
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xd1738eb733a636d1b8665f48bc8a24da889c2562'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens exist at this address at the block
  for:
  - what
- id: no-minter
  call: '0xd1738eb733a636d1b8665f48bc8a24da889c2562'
  fn: minters_array(uint256)(address)
  args:
  - 0
  reverts: true
  says: the minters list is empty at the block
  for:
  - what
- id: add-minter
  source: '0xd1738eb733a636d1b8665f48bc8a24da889c2562'
  file: src/ERC20/ERC20PermitPermissionedMint.sol
  lines:
  - 65
  - 70
  has: function addMinter(address minter_address) public onlyByOwnGov {
  says: the owner or the timelock can add a minter
  for:
  - what
- id: owner
  call: '0xd1738eb733a636d1b8665f48bc8a24da889c2562'
  fn: owner()(address)
  args: []
  is: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
  says: the owner is this Safe
  for:
  - what
- id: safe
  call: '0xb1748c79709f4ba2dd82834b8c82d4a505003f27'
  fn: getThreshold()(uint256)
  args: []
  is: '3'
  says: the owner is a Safe with a threshold of 3
  for:
  - what
- id: gov
  source: '0xd1738eb733a636d1b8665f48bc8a24da889c2562'
  file: src/ERC20/ERC20PermitPermissionedMint.sol
  line: 41
  has: require(msg.sender == timelock_address || msg.sender == owner
  says: onlyByOwnGov lets the owner or the timelock call
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d1738eb7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This frxETH copy''s permit accepts only the ecrecover
    signer with no ERC-1271 path, while approve needs no signature; the family replay passes under EIP-8151 alone
    and fails only with code at the signer, so the old LOW becomes an INFORMATIONAL migration notice. It is dormant
    (supply 0, no minters) but not closed: the owner, a live 3-of-5 Safe, can add a minter; the refuter noted a
    timelock can too, which the card leaves out without saying anything false. whose and project stay empty. The
    refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit needs ecrecover==owner with no ERC-1271 branch; approve grants the same allowance directly; node shows supply 0 and a threshold-3 Safe owner that can addMinter."
  claims: "e2ea9da67220c403178430a289efd222bd26d46e3a4e8104004975b6c0243423"
related: []
---

## What happens

This frxETH token lets a holder grant an allowance by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block it has no supply and no minters; its owner Safe could add one.

## Evidence

- [permit](https://etherscan.io/address/0xd1738eb733a636d1b8665f48bc8a24da889c2562#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0xd1738eb733a636d1b8665f48bc8a24da889c2562#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (draft-ERC20Permit.sol, lines 49-68) hashes the EIP-712 permit, calls ECDSA.recover, which calls the ecrecover precompile (ECDSA.sol line 152), and requires the result to equal the owner argument before _approve. There is no ERC-1271 branch, so under EIP-8151 a holder whose account has real code cannot pass it. approve (ERC20.sol lines 136-140) gives the same allowance from the caller with no signature. At block 26,438,999 totalSupply is 0 and minters_array is empty (index 0 reverts), so nobody holds tokens here; addMinter (lines 65-73) is callable by the owner, a 3-of-5 Safe, or by the timelock, so the token could be put to use again.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the verified sources hold no isValidSignature call.
- Ruled out: path closed for good: addMinter is open to the owner Safe (threshold 3) and the timelock, so minting can start again.
- Ruled out: the family replay 0x1f06137f... calls the main frxETH at 0x5e8422345238f34275888049021821e8e08caa1f, not this address, so it is not cited.
- Ruled out: a fault breaking with nobody migrating: permit forwards all gas to ECDSA.recover; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

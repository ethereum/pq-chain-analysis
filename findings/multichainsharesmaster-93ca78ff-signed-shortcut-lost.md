---
id: multichainsharesmaster-93ca78ff-signed-shortcut-lost
format: 2
title: MultichainSharesMaster holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93ca78ff235649a98319612378405dc5170a95dd'
  name: MultichainSharesMaster
  code: verified
  code_url: https://etherscan.io/address/0x93ca78ff235649a98319612378405dc5170a95dd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdcaa50578efe0a2ab95767a6dc41d104d543e8d9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x93ca78ff235649a98319612378405dc5170a95dd'
  fn: name()(string)
  is: Multichain Example AG Shares SHA
  says: the token's name says it is a shares token
  for:
  - what
- id: symbol
  call: '0x93ca78ff235649a98319612378405dc5170a95dd'
  fn: symbol()(string)
  is: MEXS
  says: the token's symbol is MEXS
  for:
  - what
- id: supply
  call: '0x93ca78ff235649a98319612378405dc5170a95dd'
  fn: totalSupply()(uint256)
  is: 100000
  says: the token has a supply of 100,000 shares at the block
  for:
  - evidence-3
  - what
- id: holder
  call: '0x93ca78ff235649a98319612378405dc5170a95dd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42a78187d178ca2249c854730fc583779b5455cd'
  is: 99000
  says: one holder address holds 99,000 of the token's shares
  for:
  - evidence-3
- id: permit-fn
  selector: '0x93ca78ff235649a98319612378405dc5170a95dd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - action
  - what
- id: permit-recover
  source: '0x93ca78ff235649a98319612378405dc5170a95dd'
  file: contracts/ERC20/ERC20PermitLight.sol
  line: 35
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover from the EIP-2612 digest
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x93ca78ff235649a98319612378405dc5170a95dd'
  file: contracts/ERC20/ERC20PermitLight.sol
  line: 58
  has: if (recoveredAddress == address(0) || recoveredAddress != owner)
  says: the recovered address must be non-zero and equal the named holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x93ca78ff235649a98319612378405dc5170a95dd'
  file: contracts/ERC20/ERC20PermitLight.sol
  line: 61
  has: _approve(recoveredAddress, spender, value);
  says: a matching signature sets the holder's allowance for the spender
  for:
  - what
- id: permit-deadline
  source: '0x93ca78ff235649a98319612378405dc5170a95dd'
  file: contracts/ERC20/ERC20PermitLight.sol
  lines:
  - 30
  - 31
  has: if (deadline < block.timestamp)
  says: permit rejects an expired deadline
  for:
  - notes
- id: permit-nonce
  source: '0x93ca78ff235649a98319612378405dc5170a95dd'
  file: contracts/ERC20/ERC20PermitLight.sol
  line: 47
  has: nonces[owner]++
  says: permit consumes the holder's nonce, so a signature cannot be replayed
  for:
  - notes
- id: permit-open
  source: '0x93ca78ff235649a98319612378405dc5170a95dd'
  file: contracts/ERC20/ERC20PermitLight.sol
  lines:
  - 21
  - 29
  has: ) public override {
  says: permit is public with no access modifier or pause
  for:
  - notes
- id: approve-fn
  selector: '0x93ca78ff235649a98319612378405dc5170a95dd'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  source: '0x93ca78ff235649a98319612378405dc5170a95dd'
  file: contracts/ERC20/ERC20Flaggable.sol
  lines:
  - 136
  - 139
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x93ca78ff235649a98319612378405dc5170a95dd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x93ca78ff235649a98319612378405dc5170a95dd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit2-hub
  call: '0x93ca78ff235649a98319612378405dc5170a95dd'
  fn: permit2Hub()(address)
  is: '0xd3de54d9e424bf27b8259e69b205127722c771cb'
  says: the token's Permit2 hub is 0xd3de54d9e424bf27b8259e69b205127722c771cb
  for:
  - notes
- id: permit2
  call: '0xd3de54d9e424bf27b8259e69b205127722c771cb'
  fn: permit2()(address)
  is: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  says: the hub points at Uniswap's Permit2 contract
  for:
  - notes
- id: permit2-allowance
  source: '0x93ca78ff235649a98319612378405dc5170a95dd'
  file: contracts/ERC20/ERC20Permit2.sol
  lines:
  - 21
  - 26
  has: if (permit2Hub.isPermit2Enabled(owner, spender))
  says: the token returns an unlimited allowance when the spender is Permit2
  for:
  - notes
- id: permit2-disabled
  call: '0xd3de54d9e424bf27b8259e69b205127722c771cb'
  fn: permit2Disabled()(bool)
  is: false
  says: Permit2 is not disabled globally at the block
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
- who: r-93ca78ff, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultichainSharesMaster permit is ECDSA-only and approve remains; re-rated PQ-19 INFORMATIONAL
    with a new card.'
- who: "reader-154"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: permit is ECDSA-only with no ERC-1271 path and approve sets the same allowance directly; state and source support the card."
  claims: "f5a77237eba64ef15f9d582db0c4ed53e3a6bc6acafdacc312fe9a8a79c3cc00"
related: []
---

## What happens

MultichainSharesMaster is an ERC-20 share token: permit lets a holder approve a spender with an ECDSA signature, and approve does the same by direct call. Once a holder's account has real code, permit stops recovering it; an EIP-7702 delegation still works, and nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x93ca78ff235649a98319612378405dc5170a95dd#code) recovers the signer with ecrecover and requires it to equal the named holder; the code has no ERC-1271 path and never asks the holder's account.
- [approve](https://etherscan.io/address/0x93ca78ff235649a98319612378405dc5170a95dd#code) sets the caller's own allowance with no signature, so the same act stays open by a direct call.
- The [token](https://etherscan.io/address/0x93ca78ff235649a98319612378405dc5170a95dd#code) has a supply of 100,000 shares at the block; one holder address holds 99,000 of them.

## Reviewer notes

### Mechanism

ERC20PermitLight.permit (contracts/ERC20/ERC20PermitLight.sol, lines 21-63) checks the deadline (line 30), hashes the EIP-2612 permit with nonces[owner]++ (line 47) and calls ecrecover (line 35). It reverts unless the recovered address is non-zero and equals the named owner (line 58), then calls _approve(recoveredAddress, spender, value) (line 61). ERC20Flaggable.approve (contracts/ERC20/ERC20Flaggable.sol, lines 136-139) sets the caller's own allowance with no signature. No other function in the verified source calls ecrecover, and neither ERC-1271 selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that holder; an EIP-7702 delegation still recovers and approve stays open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and permit has no branch that asks the holder's account.
- Ruled out: another signed function: ecrecover appears once in the verified source, in permit (ERC20PermitLight.sol line 35).
- Ruled out: a closed direct path: approve sets msg.sender's own allowance and calls no transfer hook, so the token's allowlist does not gate it.
- Ruled out: a signature checked later by another party: permit sets the allowance in the same call that checks the signature; nothing is stored for a later check.
- Ruled out: a fixed gas amount: permit calls ecrecover directly with the gas left, not a fixed stipend, so nothing fails with nobody migrating.
- Ruled out: an unused address: the address is the token contract itself, not an implementation behind a proxy (the tool's facts find no DELEGATECALL), with totalSupply() 100,000 and 99,000 held by 0x42a78187D178CA2249C854730FC583779b5455cD.
- Ruled out: the Permit2 allowance: the token returns an unlimited allowance to the external Permit2 contract through Permit2Hub (permit2Hub() 0xd3DE54d9e424BF27b8259E69B205127722c771Cb, permit2() 0x000000000022D473030F116dDEE9F6B43aC78BA3); that signature check is in Permit2's own code, not this address.
- Ruled out: a missing guard in permit: the deadline (line 30), the nonce (line 47) and recovered == owner (line 58) are checked before approving.
- Ruled out: dormancy: permit is public with no access modifier or pause (line 29), so no state closes it; the study's row counts 0 transactions calling the token in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.

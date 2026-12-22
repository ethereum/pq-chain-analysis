---
id: genericbridge-02b758ce-rotate-signer-before-migrating
format: 2
title: Bridge approvers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until approvers move to real code; the owner can swap their keys with addApprover and removeApprover.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02b758ce469af940c57a42ad1de5d404122bc283'
  name: GenericBridge
  code: verified
  code_url: https://etherscan.io/address/0x438285fbccba55ce8cdef276030e6b35a0b65b6b#code
  proxy_of: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  copies: 2
  family: 62404c98b679800ce84b05b15db3d710
  upgradeable: 'yes'
  admin: '0xd49e2c238ee5d43d542a25b9a9d8838c98a267b4'
value:
  usd: 33875
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace any approver key with addApprover and removeApprover before moving that approver's account to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/generic/GenericBridge.sol
  lines:
  - 274
  - 284
  has: address signer = ecrecover(
  says: each approver signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/generic/GenericBridge.sol
  line: 285
  has: if (approverMap[signer]) {
  says: a recovered address counts only if it is a stored approver
  for:
  - evidence-1
  - what
- id: quorum
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/generic/GenericBridge.sol
  line: 302
  has: return successSigner >= minApprovers;
  says: at least minApprovers distinct approvers must sign
  for:
  - evidence-1
  - what
- id: release
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/generic/GenericBridge.sol
  line: 339
  has: require(verifySignatures(r, s, v, _claimId), "invalid signatures");
  says: claimToken pays out only after the approvers' signatures pass
  for:
  - evidence-1
  - what
  - whose
- id: lockin
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/generic/GenericBridge.sol
  line: 216
  has: safeTransferIn(_tokenAddress, msg.sender, _amount);
  says: requestBridge locks the user's tokens in the bridge
  for:
  - what
  - whose
- id: add
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/generic/GenericBridge.sol
  line: 140
  has: function addApprover(address _addr) public onlyGovernance {
  says: governance adds an approver
  for:
  - action
  - justification
- id: remove
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/generic/GenericBridge.sol
  line: 156
  has: function removeApprover(address _addr) public onlyGovernance {
  says: governance removes an approver
  for:
  - action
  - justification
- id: gov
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/generic/Governable.sol
  line: 12
  has: require(msg.sender == owner(), "!onlyGovernance");
  says: onlyGovernance means the owner
  for:
  - action
  - justification
- id: owner
  call: '0x02b758ce469af940c57a42ad1de5d404122bc283'
  fn: owner()(address)
  is: '0xd49e2c238ee5d43d542a25b9a9d8838c98a267b4'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0xd49e2c238ee5d43d542a25b9a9d8838c98a267b4'
  is: 2
  says: the owner is an account that has sent transactions
  for:
  - justification
- id: min
  call: '0x02b758ce469af940c57a42ad1de5d404122bc283'
  fn: minApprovers()(uint256)
  is: '6'
  says: six approvers must sign
  for:
  - what
- id: approvers
  call: '0x02b758ce469af940c57a42ad1de5d404122bc283'
  fn: getBridgeApprovers()(address[])
  is:
  - '0x8e03b2f204a64e3ac0a627c16a2eb64962ed1cb0'
  - '0xd5d61992b9ceeeb0b2fbeaa3f796ed515a42f029'
  - '0xb86dbf025e873f5adc87c20f95627352c7762070'
  - '0x45ff52d6529a9ee855c1b2c4c0a90b1c13bb32a9'
  - '0x581e803a18d7f2b280e954050e1722ee8df81df8'
  - '0x0b733c3af0d9376cfca9d6c1dc5f26e2d1778e0a'
  - '0xfcdd3d5447030ad57d613978bdaf40bc8b13cc6f'
  - '0x4dfeccc8ea948986776429adec30540a45705015'
  says: eight approvers are stored
  for:
  - what
- id: index
  call: '0x02b758ce469af940c57a42ad1de5d404122bc283'
  fn: index()(uint256)
  is: '655'
  says: bridge requests made by the block
  for:
  - what
- id: index-old
  call: '0x02b758ce469af940c57a42ad1de5d404122bc283'
  fn: index()(uint256)
  at: 25900000
  is: '653'
  says: two requests were made since block 25,900,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02b758ce, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A generic token bridge proxy (verified): claimToken pays out only when 6 of its 8 stored approvers
    sign with ECDSA; the owner, a live account with no code, swaps approvers with addApprover and removeApprover;
    the withdraw functions are commented out, so locked tokens leave only by claimToken or an owner upgrade. An
    approver that takes real code stops counting, and claims stop once three do: a migration notice (PQ-17), re-rated
    from the old LOW to INFORMATIONAL. In use: the index counter rose from 653 at block 25,900,000 to 655. The refuter
    agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures (GenericBridge.sol:274-302) counts ecrecover'd stored approvers to minApprovers=6 of 8 before claimToken pays; owner can swap approvers (140-168)"
  claims: "434073bc04059408b7b32f09de281fdfe83826ba4c4094fcbb45a6daca0fb9e4"
related: []
---

## What happens

This bridge pays out tokens locked by users only when 6 of its 8 approvers sign the claim with ECDSA. An approver whose account takes real code stops counting, and with three such approvers claims stop; an EIP-7702 delegation keeps working. Users still bridged out recently.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x438285fbccba55ce8cdef276030e6b35a0b65b6b#code) recovers each signature with ecrecover and needs minApprovers distinct approvers before claimToken pays.

## Reviewer notes

### Mechanism

claimToken (lines 308-459) requires verifySignatures (258-303): each (v,r,s) is recovered with ecrecover over the eth-signed claim id, counted when approverMap holds it (285) and distinct, and the call passes when at least minApprovers count (302). At the block minApprovers is 6 and bridgeApprovers holds 8 addresses, all without code. claimToken then sends original tokens (_transferOriginToken) or mints bridge tokens. The withdraw functions of the blackhole-prevention base are commented out (619-641), so tokens locked by requestBridge leave by claimToken or an upgrade. addApprover/removeApprover (140-168) and setMinApprovers are onlyGovernance, i.e. owner(), an account with no code and nonce 2 at the block; the owner can also upgrade (UUPS _authorizeUpgrade onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for approvers with code: verifySignatures has none (lines 258-303).
- Ruled out: a direct payout path without signatures: the withdraw functions are commented out (lines 619-641); only an owner upgrade could add one.
- Ruled out: dormancy: index rose from 653 at block 25,900,000 to 655 at the block, so requestBridge is still used.
- Ruled out: a gas finding: ecrecover is a Solidity builtin call forwarding all gas; the scanner found no constant gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

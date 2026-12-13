---
id: genericbridge-02b758ce-approver-signatures
format: 2
title: GenericBridge pays out locked tokens on six of eight approvers' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Six forged approver keys pay out what users locked; the owner can upgrade the bridge to another scheme.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x02b758ce469af940c57a42ad1de5d404122bc283"
  name: "GenericBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x02b758ce469af940c57a42ad1de5d404122bc283#code
  proxy_of: "0x438285fbccba55ce8cdef276030e6b35a0b65b6b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd49e2c238ee5d43d542a25b9a9d8838c98a267b4"
value:
  usd: 30869
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge to check post-quantum approver signatures on claims.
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
  - what
  - evidence-1
  - justification
- id: member
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/generic/GenericBridge.sol
  line: 285
  has: if (approverMap[signer]) {
  says: a recovered address counts only if it is a stored approver
  for:
  - what
  - evidence-1
- id: quorum
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/generic/GenericBridge.sol
  line: 302
  has: return successSigner >= minApprovers;
  says: at least minApprovers distinct approvers must sign
  for:
  - what
  - evidence-1
- id: release
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/generic/GenericBridge.sol
  line: 339
  has: require(verifySignatures(r, s, v, _claimId), "invalid signatures");
  says: claimToken pays out only after the approvers' signatures pass
  for:
  - what
  - evidence-2
  - justification
- id: lockin
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/generic/GenericBridge.sol
  line: 216
  has: safeTransferIn(_tokenAddress, msg.sender, _amount);
  says: requestBridge locks the user's tokens in the bridge
  for:
  - whose
  - evidence-2
- id: add
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/generic/GenericBridge.sol
  line: 140
  has: function addApprover(address _addr) public onlyGovernance {
  says: governance adds an approver
  for:
  - notes
- id: gov
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/generic/Governable.sol
  line: 12
  has: require(msg.sender == owner(), "!onlyGovernance");
  says: onlyGovernance means the owner
  for:
  - notes
- id: owner
  call: '0x02b758ce469af940c57a42ad1de5d404122bc283'
  fn: owner()(address)
  is: '0xd49e2c238ee5d43d542a25b9a9d8838c98a267b4'
  says: the owner at the block
  for:
  - evidence-3
  - justification
  - action
- id: ownernonce
  nonce: '0xd49e2c238ee5d43d542a25b9a9d8838c98a267b4'
  is: 2
  says: the owner is an account that has sent transactions
  for:
  - evidence-3
  - justification
- id: min
  call: '0x02b758ce469af940c57a42ad1de5d404122bc283'
  fn: minApprovers()(uint256)
  is: '6'
  says: six approvers must sign
  for:
  - what
  - evidence-1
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
  - evidence-1
- id: index
  call: '0x02b758ce469af940c57a42ad1de5d404122bc283'
  fn: index()(uint256)
  is: '655'
  says: bridge requests made by the block
  for:
  - notes
- id: upgrade
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/lib/DTOUpgradeableBase.sol
  line: 18
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the bridge
  for:
  - evidence-3
  - justification
  - action
- id: pay
  source: '0x438285fbccba55ce8cdef276030e6b35a0b65b6b'
  file: contracts/generic/GenericBridge.sol
  line: 384
  has: _transferOriginToken(
  says: a claim sends locked original tokens to the claimant
  for:
  - what
  - evidence-2
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-6be5-718f-954d-1f3f26e6c7e8, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 6-of-8 ECDSA approver quorum confirmed: verifySignatures recovers each signature with ecrecover against approverMap, minApprovers=6 and 8 approvers at block; claimToken pays only after it passes."
  claims: "240b7fc5f7492f9ab35692aba387833f10351dcc4e0b44bf52c27a624fa54f6e"
related: []
---

## What happens

This bridge holds tokens users lock to bridge out and pays a claim when 6 of its 8 approvers sign it, each signature recovered with ECDSA. A quantum attacker who derives six approver keys can sign claims that pay out the locked tokens.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x438285fbccba55ce8cdef276030e6b35a0b65b6b#code) recovers each signature with ecrecover and needs six distinct stored approvers.
- [claimToken](https://etherscan.io/address/0x438285fbccba55ce8cdef276030e6b35a0b65b6b#code) pays out locked tokens, or mints bridge tokens, once the signatures pass.
- The [owner](https://etherscan.io/address/0x02b758ce469af940c57a42ad1de5d404122bc283#readProxyContract), an account that has sent transactions, can upgrade the bridge and change approvers.

## Reviewer notes

### Mechanism

Proxy 0x02b758ce runs GenericBridge 0x438285fb. claimToken (lines 308-459) requires verifySignatures (258-303): each (v,r,s) is recovered with ecrecover over the eth-signed claim id, counted when approverMap holds it and distinct, and passes at minApprovers, 6 of the 8 stored. claimToken then sends original tokens (_transferOriginToken) or mints bridge tokens. The withdraw functions of the base are commented out, so locked tokens leave only by claimToken or an upgrade. addApprover and removeApprover are onlyGovernance, which is the owner; _authorizeUpgrade is onlyOwner. Rated MEDIUM (exposure rubric, step 3): one owner can upgrade the verification.

### Checks

- eth_getCode at block 26,600,000: 680 bytes
- EIP-1967 implementation slot at block 26,600,000: 0x438285fbccba55ce8cdef276030e6b35a0b65b6b
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,600,000: 0xd49e2c238ee5d43d542a25b9a9d8838c98a267b4
- the verified source of 0x438285fbccba55ce8cdef276030e6b35a0b65b6b can upgrade: _authorizeUpgrade in DTOUpgradeableBase does not always revert
- Sourcify/Blockscout for 0x02b758ce469af940c57a42ad1de5d404122bc283: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x438285fbccba55ce8cdef276030e6b35a0b65b6b: verified, name GenericBridge
- value at block 26,600,000: 8.87 ETH + 5 priced tokens = $30,869
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked at block 26,600,000 and moved to findings.

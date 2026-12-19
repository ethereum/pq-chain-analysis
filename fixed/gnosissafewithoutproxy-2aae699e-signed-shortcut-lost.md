---
id: gnosissafewithoutproxy-2aae699e-signed-shortcut-lost
format: 2
title: Safe owners' ECDSA signatures stop counting once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: An owner with real code loses only its ECDSA signature; it can still approve on-chain, and the owners
  can swap it out.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  name: GnosisSafeWithoutProxy
  label: 'Api3: Gnosis Safe Without Proxy'
  code: verified
  code_url: https://etherscan.io/address/0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8#code
  copies: 2
  family: 6eb7b21b6d1da9b3e4ed6257477f1b3e
value:
  usd: 1038
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Swap an owner out with swapOwner, or have it approve on-chain instead, before that owner's account moves
  to real code.
evidence_level: source
checks:
- id: version
  call: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  fn: VERSION()(string)
  is: 1.3.0
  says: the code here answers Safe version 1.3.0
  for:
  - what
- id: ecdsa
  source: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  file: contracts/vendor/@gnosis.pm/safe-contracts@1.3.0/contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an entry with another v recovers the owner from an ECDSA signature
  for:
  - evidence-1
  - what
- id: ownercheck
  source: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  file: contracts/vendor/@gnosis.pm/safe-contracts@1.3.0/contracts/GnosisSafe.sol
  line: 301
  has: owners[currentOwner] != address(0)
  says: each recovered signer must be a stored owner, in ascending order
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  file: contracts/vendor/@gnosis.pm/safe-contracts@1.3.0/contracts/GnosisSafe.sol
  line: 285
  has: isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a v=0 entry asks the owner contract through isValidSignature
  for:
  - evidence-1
  - what
- id: magic
  source: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  file: contracts/vendor/@gnosis.pm/safe-contracts@1.3.0/contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value asked is the legacy isValidSignature(bytes,bytes) one
  for:
  - what
- id: no-final
  selector: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is absent from the code
  for:
  - notes
- id: approved
  source: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  file: contracts/vendor/@gnosis.pm/safe-contracts@1.3.0/contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: a v=1 entry counts an owner that sends the transaction or approved the hash on-chain
  for:
  - evidence-1
  - what
- id: approvehash
  source: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  file: contracts/vendor/@gnosis.pm/safe-contracts@1.3.0/contracts/GnosisSafe.sol
  lines:
  - 333
  - 336
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: approveHash lets an owner approve a hash by a direct call, with no signature
  for:
  - action
  - justification
- id: approve-owner
  call: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x42a18bab999803bba3c7186dc725e567ed28d955'
  is: ''
  says: an owner can approve a hash by a direct call at the block
  for:
  - justification
- id: approve-other
  call: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS030
  says: a non-owner cannot approve
  for:
  - notes
- id: swap
  source: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  file: contracts/vendor/@gnosis.pm/safe-contracts@1.3.0/contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: public authorized
  says: swapOwner is callable only through the authorized modifier
  for:
  - action
  - evidence-2
  - justification
- id: selfauth
  source: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  file: contracts/vendor/@gnosis.pm/safe-contracts@1.3.0/contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself, an executed Safe transaction
  for:
  - action
  - evidence-2
  - justification
- id: swapwrite
  source: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  file: contracts/vendor/@gnosis.pm/safe-contracts@1.3.0/contracts/base/OwnerManager.sol
  lines:
  - 106
  - 108
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for:
  - action
  - evidence-2
- id: threshold
  call: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  fn: getThreshold()(uint256)
  is: '4'
  says: four owner approvals are needed
  for:
  - evidence-2
  - what
- id: owners
  call: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  fn: getOwners()(address[])
  is:
  - '0x42a18bab999803bba3c7186dc725e567ed28d955'
  - '0x80efdd3bb15f2108c407049c5575490858800d47'
  - '0x56afb8383b3e8db331e711e1183f195ced7b9faf'
  - '0x5b2962121b4334fe563f7062fea975f51313ede3'
  - '0x09dea15d4e1f82787e181f23788dc3f4b3d3dae4'
  - '0xd5f40ee4015a3c4e2708dd74c40884fb65e8ab34'
  - '0x433171908d5bab4ac0e860c64d1333f51a310321'
  - '0xd852ac3f736401d94752e37129aa61da035ab58b'
  says: the Safe has eight owners
  for:
  - what
- id: safe-nonce
  call: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  fn: nonce()(uint256)
  is: '31'
  says: the Safe has run 31 transactions
  for:
  - what
- id: nomodule
  call: '0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '10'
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no module is enabled, so no path skips owner approvals
  for:
  - notes
- id: owner1-code
  code: '0x42a18bab999803bba3c7186dc725e567ed28d955'
  is: empty
  says: owner 1 has no code at the block
  for:
  - notes
- id: owner2-code
  code: '0x80efdd3bb15f2108c407049c5575490858800d47'
  is: empty
  says: owner 2 has no code at the block
  for:
  - notes
- id: owner3-code
  code: '0x56afb8383b3e8db331e711e1183f195ced7b9faf'
  is: empty
  says: owner 3 has no code at the block
  for:
  - notes
- id: owner4-code
  code: '0x5b2962121b4334fe563f7062fea975f51313ede3'
  is: empty
  says: owner 4 has no code at the block
  for:
  - notes
- id: owner5-code
  code: '0x09dea15d4e1f82787e181f23788dc3f4b3d3dae4'
  is: empty
  says: owner 5 has no code at the block
  for:
  - notes
- id: owner6-code
  code: '0xd5f40ee4015a3c4e2708dd74c40884fb65e8ab34'
  is: empty
  says: owner 6 has no code at the block
  for:
  - notes
- id: owner7-code
  code: '0x433171908d5bab4ac0e860c64d1333f51a310321'
  is: empty
  says: owner 7 has no code at the block
  for:
  - notes
- id: owner8-code
  code: '0xd852ac3f736401d94752e37129aa61da035ab58b'
  is: empty
  says: owner 8 has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2aae699e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Safe owners'' ECDSA signatures stop counting once their accounts take real code. This Safe, which
    has run 31 transactions, acts when 4 of its 8 owners approve: by ECDSA signature, on-chain approval or legacy
    isValidSignature(bytes,bytes). An owner whose account takes real code no longer counts by ECDSA signature; an
    EIP-7702 delegation keeps working. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose
    None. Refuter: agree. Moved to PQ-19 (signed-shortcut-lost).'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures ecrecover branch (GnosisSafe.sol:299) counts stored owners; approveHash direct path (333-336) remains, as PQ-19 describes; checks ok."
  claims: "e0ac9c62f3371b25eca42a6d5ac60e9b295c2ccf5e43e7a5f5378fbea46f8494"
related: []
---

## What happens

This Safe, which has run 31 transactions, acts when 4 of its 8 owners approve: by ECDSA signature, on-chain approval or legacy isValidSignature(bytes,bytes). An owner whose account takes real code no longer counts by ECDSA signature; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8#code) counts ECDSA signatures of stored owners; it also takes on-chain approvals and legacy ERC-1271.
- [swapOwner](https://etherscan.io/address/0x2aae699ed04bbbd068f67a5b3c813ebb35f2c9e8#code) replaces an owner through a transaction the Safe itself runs, which needs four of its owners.

## Reviewer notes

### Mechanism

Safe 1.3.0 modified to run without a proxy (GnosisSafeWithoutProxy sets up owners and threshold in its constructor). execTransaction (GnosisSafe.sol 111-145) calls checkSignatures, which calls checkNSignatures (240-302) for threshold-many 65-byte entries: v=0 asks the owner named in r through legacy isValidSignature(bytes,bytes), magic 0x20c13b0b (line 285); v=1 accepts the owner named in r if it sends the transaction or called approveHash (291, 333-336); any other v goes to ecrecover (295, 299). Each recovered address must be a stored owner, in ascending order (301). The ecrecover branch checks no code size, so under EIP-8151 an owner with real code is not recovered and its ECDSA entry fails; the owner still approves by v=1 and the owners swap it out by a Safe transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the row's stored-key rotation issue: an owner with real code is not refused, since it still approves on-chain (approveHash or sending the transaction), so the code shows a lost signed shortcut.
- Ruled out: an automatic ERC-1271 fallback for owners with code: the ecrecover branch checks no code size; the owner must send a v=0 or v=1 entry.
- Ruled out: a module path that skips signatures: getModulesPaginated returns an empty list at the block.
- Ruled out: already-affected owners: all eight owners have empty code at the block.
- Ruled out: whose money: nothing read shows whether the ETH held is a team's or a person's; whose is left empty.
- Ruled out: a fixed-gas recovery: the code gives ecrecover no constant gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: gnosissafel2-314abefc-signed-shortcut-lost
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
  address: '0x314abefc28f2cec9a7e2a407f63b6223a982ac38'
  name: GnosisSafeL2
  code: verified
  code_url: https://etherscan.io/address/0x9ca07484c20db8b8949b30596e411f0f516ad53a#code
  proxy_of: '0x9ca07484c20db8b8949b30596e411f0f516ad53a'
  copies: 6
  family: 9e9ad9c3297fac3e8230a59b90432df1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Swap an owner out with swapOwner, or have it approve on-chain instead, before that owner's account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9ca07484c20db8b8949b30596e411f0f516ad53a'
  file: contracts/gnosis_safe/GnosisSafe.sol
  line: 306
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: the default branch recovers the owner from an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: ethsign
  source: '0x9ca07484c20db8b8949b30596e411f0f516ad53a'
  file: contracts/gnosis_safe/GnosisSafe.sol
  line: 302
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: the eth_sign branch also recovers with ecrecover
  for:
  - what
- id: ownercheck
  source: '0x9ca07484c20db8b8949b30596e411f0f516ad53a'
  file: contracts/gnosis_safe/GnosisSafe.sol
  line: 308
  has: owners[currentOwner] != address(0)
  says: each signer must be a stored owner
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x9ca07484c20db8b8949b30596e411f0f516ad53a'
  file: contracts/gnosis_safe/GnosisSafe.sol
  line: 292
  has: isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a v=0 entry asks the owner through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: approved
  source: '0x9ca07484c20db8b8949b30596e411f0f516ad53a'
  file: contracts/gnosis_safe/GnosisSafe.sol
  line: 298
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: a v=1 entry counts an owner that sends the transaction or approved the hash on-chain
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approvehash
  source: '0x9ca07484c20db8b8949b30596e411f0f516ad53a'
  file: contracts/gnosis_safe/GnosisSafe.sol
  lines:
  - 340
  - 342
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: an owner approves a hash on-chain by calling approveHash from its own account
  for:
  - action
- id: senderowner
  source: '0x9ca07484c20db8b8949b30596e411f0f516ad53a'
  file: contracts/gnosis_safe/GnosisSafe.sol
  line: 125
  has: require(owners[msg.sender] != address(0), "not-owner");
  says: execTransaction must be sent by an owner
  for:
  - what
- id: swap
  source: '0x9ca07484c20db8b8949b30596e411f0f516ad53a'
  file: contracts/gnosis_safe/base/OwnerManager.sol
  line: 94
  has: function swapOwner(
  says: swapOwner exists
  for:
  - action
  - evidence-2
  - justification
- id: swapauth
  source: '0x9ca07484c20db8b8949b30596e411f0f516ad53a'
  file: contracts/gnosis_safe/base/OwnerManager.sol
  line: 98
  has: ) public authorized {
  says: swapOwner is callable only through the Safe itself
  for:
  - action
  - evidence-2
  - justification
- id: selfauth
  source: '0x9ca07484c20db8b8949b30596e411f0f516ad53a'
  file: contracts/gnosis_safe/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself, an executed Safe transaction
  for:
  - notes
- id: swapwrite
  source: '0x9ca07484c20db8b8949b30596e411f0f516ad53a'
  file: contracts/gnosis_safe/base/OwnerManager.sol
  line: 107
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place
  for:
  - action
  - evidence-2
- id: threshold
  call: '0x314abefc28f2cec9a7e2a407f63b6223a982ac38'
  fn: getThreshold()(uint256)
  is: 7
  says: seven owner approvals are needed
  for:
  - evidence-2
  - what
- id: owners
  call: '0x314abefc28f2cec9a7e2a407f63b6223a982ac38'
  fn: getOwners()(address[])
  is:
  - '0x61Ff8b7a5BA229ECc0e52d7f4beD4bF4284c2Fa9'
  - '0xe4d1fCCCc94DD21D2CdEC3e3D398A8EB61189395'
  - '0xd5DE61a62878eed5e1756b1Aa6126e083ef83d92'
  - '0x5794339781874BECb1DE237260F88DF6a42B04B6'
  - '0xD44cb9f6C8a22b04fcE9749EB95A3D0db258D301'
  - '0x55144B5eb8Bc0a5bEFeE311aef3E4Cf03F8A3F5d'
  - '0x6c57A6270b8D204583c748EeBeb72b735D10FC52'
  - '0x2993a1C865109E78688Be980Aafc9Ebe587208B2'
  - '0x516B4EC491990Cdab41b375F011D273988F26C6D'
  - '0x16C5A7Cd530664393dFb6258fA5247fFEEDCA8FC'
  - '0xF5234f06Db61E34e8Ab74D94fDe466feeF1aD60e'
  says: the Safe has eleven owners
  for:
  - evidence-2
  - what
- id: o1
  code: '0x61ff8b7a5ba229ecc0e52d7f4bed4bf4284c2fa9'
  is: empty
  says: owner 1 has no code
  for:
  - notes
- id: o2
  code: '0xe4d1fcccc94dd21d2cdec3e3d398a8eb61189395'
  is: empty
  says: owner 2 has no code
  for:
  - notes
- id: o3
  code: '0xd5de61a62878eed5e1756b1aa6126e083ef83d92'
  is: empty
  says: owner 3 has no code
  for:
  - notes
- id: o4
  code: '0x5794339781874becb1de237260f88df6a42b04b6'
  is: empty
  says: owner 4 has no code
  for:
  - notes
- id: o5
  code: '0xd44cb9f6c8a22b04fce9749eb95a3d0db258d301'
  is: empty
  says: owner 5 has no code
  for:
  - notes
- id: o6
  code: '0x55144b5eb8bc0a5befee311aef3e4cf03f8a3f5d'
  is: empty
  says: owner 6 has no code
  for:
  - notes
- id: o7
  code: '0x6c57a6270b8d204583c748eebeb72b735d10fc52'
  is: empty
  says: owner 7 has no code
  for:
  - notes
- id: o8
  code: '0x2993a1c865109e78688be980aafc9ebe587208b2'
  is: empty
  says: owner 8 has no code
  for:
  - notes
- id: o9
  code: '0x516b4ec491990cdab41b375f011d273988f26c6d'
  is: empty
  says: owner 9 has no code
  for:
  - notes
- id: o10
  code: '0x16c5a7cd530664393dfb6258fa5247ffeedca8fc'
  is: empty
  says: owner 10 has no code
  for:
  - notes
- id: o11
  code: '0xf5234f06db61e34e8ab74d94fde466feef1ad60e'
  is: empty
  says: owner 11 has no code
  for:
  - notes
- id: guard
  storage: '0x314abefc28f2cec9a7e2a407f63b6223a982ac38'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no transaction guard is set
  for:
  - notes
- id: nomodule
  call: '0x314abefc28f2cec9a7e2a407f63b6223a982ac38'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no module is enabled, so no path skips owner signatures
  for:
  - notes
- id: executed
  tx: '0x638760a02ff63a4bd41929c0ab99d631ef3229f9ef8c7741d468d3c058b8021a'
  to: '0x314abefc28f2cec9a7e2a407f63b6223a982ac38'
  ok: true
  says: an owner-sent Safe transaction succeeded here in December 2021
  for:
  - notes
- id: legacy-bytes
  bytecode: '0x9ca07484c20db8b8949b30596e411f0f516ad53a'
  has: '0x20c13b0b'
  says: the singleton's code holds the legacy isValidSignature magic value 0x20c13b0b
  for:
  - what
- id: no-final
  bytecode: '0x9ca07484c20db8b8949b30596e411f0f516ad53a'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is absent from the singleton
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-314abefc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: 7-of-11 Safe on a modified Safe 1.3.0 singleton: an owner''s ECDSA signature stops counting once
    its account has real code, but approveHash and sending execTransaction stay open, and the owners can swapOwner.
    Moved from rotate-signer-before-migrating to signed-shortcut-lost, PQ-19, INFORMATIONAL. All 11 owners without
    code; no module or guard. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 7-of-11 Safe on a modified Safe 1.3.0 singleton: an owner's ECDSA signature stops counting once its account has real code, but approveHash and sending execTransaction stay open, and the owners can ..."
  claims: "c189b364003cedcd2c1e39fefe68b788fe24062bac8bcffea022652e67ce2635"
related: []
---

## What happens

This Safe runs a transaction sent by one of its eleven owners when seven owners approve it, by ECDSA signature, by on-chain approval or through the legacy isValidSignature(bytes,bytes). An owner whose account takes real code no longer counts by ECDSA signature; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x9ca07484c20db8b8949b30596e411f0f516ad53a#code) recovers ECDSA signatures and counts only stored owners; it also takes on-chain approvals and legacy ERC-1271.
- [swapOwner](https://etherscan.io/address/0x9ca07484c20db8b8949b30596e411f0f516ad53a#code) replaces an owner through a transaction the Safe itself runs, which needs 7 of its 11 owners.

## Reviewer notes

### Mechanism

This Safe proxy runs a modified GnosisSafeL2 1.3.0 singleton (not the canonical one). execTransaction (GnosisSafe.sol 113-152) requires msg.sender to be an owner (line 125), sets nonce to 0 on every call (line 130) and blocks replays with dataHashes instead (lines 150-151), then calls checkSignatures. checkNSignatures (lines 247-311) needs threshold (7 at the block) entries: v=0 asks the owner in r through the legacy isValidSignature(bytes,bytes) (line 292); v=1 counts the owner in r if it is msg.sender or called approveHash (line 298); v>30 recovers an eth_sign signature with ecrecover (line 302); otherwise ecrecover on the hash (line 306). The result must be a stored owner in ascending order (line 308). Under EIP-8151 the two ecrecover branches return nothing for an owner whose account has real code, so its off-chain signature fails with GS026; the owner can still count by calling approveHash (lines 340-344) or by sending execTransaction itself. swapOwner/removeOwner/addOwnerWithThreshold are authorized (msg.sender == the Safe), reached through execTransaction with the current threshold. At block 26,438,999: 11 owners, all without code (two with nonces 105 and 22, nine with nonce 0), threshold 7, no module, no guard.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an automatic ERC-1271 fallback for owners with code: the ECDSA branches (lines 302 and 306) do not check code size; the owner must send a different entry type (v=0 or v=1).
- Ruled out: a module path that skips signatures: getModulesPaginated returns no module at the block, and the guard slot is empty.
- Ruled out: already-affected owners: all eleven owners have no code at the block.
- Ruled out: funds-locked impact: an owner with real code keeps the on-chain approval path (approveHash, or sending execTransaction itself, which line 125 requires of some owner anyway); the loss is the off-chain signing flow.
- Ruled out: a rated issue that breaks by itself: the dossier lists no replay for this code, the recovery is a Solidity ecrecover that forwards all gas, and no call in the 90 days to the block.
- Ruled out: the row's old root issue (rotate-signer-before-migrating): a Safe owner can still act by approveHash or a direct execTransaction, so this is a signed shortcut lost, as for other Safe 1.3.0 cards.
- Ruled out: an unused address: the Safe was set up (threshold 7, eleven owners) and executed a transaction in December 2021 (tx 0x638760a0..., ExecutionSuccess emitted); the dossier lists 783 recoveries between blocks 13,765,444 and 14,749,986 and none in the 90 days to the block.
- Ruled out: other copies of this singleton (6 addresses in the family): this card covers this address's own owners and state only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: dcapermissionsmanager-20bdae14-signed-shortcut-lost
format: 2
title: DCA position owners lose signed permits once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permits stop, and only for an owner whose account takes real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20bdae1413659f47416f769a4b27044946bc9923'
  name: DCAPermissionsManager
  project: mean-finance
  code: verified
  code_url: https://etherscan.io/address/0x20bdae1413659f47416f769a4b27044946bc9923#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell position owners to approve and set permissions by direct call before their account takes real code;
  signed permits stop.
evidence_level: source
checks:
- id: code
  code: '0x20bdae1413659f47416f769a4b27044946bc9923'
  is: contract
  bytes: 14710
  says: the address holds the verified contract code, 14,710 bytes
  for:
  - what
- id: contract-decl
  source: '0x20bdae1413659f47416f769a4b27044946bc9923'
  file: DCAPermissionsManager.sol
  line: 12
  has: contract DCAPermissionsManager is ERC721, EIP712, Governable, IDCAPermissionManager
  says: the contract is an ERC-721 permission manager
  for:
  - what
- id: team
  source: '0x20bdae1413659f47416f769a4b27044946bc9923'
  file: DCAPermissionsManager.sol
  line: 51
  has: ERC721('Mean Finance - DCA Position', 'MF-DCA-P')
  says: the verified constructor names Mean Finance as the team
  for:
  - project
  - what
- id: permit-sel
  selector: '0x20bdae1413659f47416f769a4b27044946bc9923'
  fn: permit(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit entry point
  for:
  - notes
- id: permpermit-sel
  selector: '0x20bdae1413659f47416f769a4b27044946bc9923'
  fn: permissionPermit((address,uint8[])[],uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permissionPermit entry point
  for:
  - notes
- id: multipermit-sel
  selector: '0x20bdae1413659f47416f769a4b27044946bc9923'
  fn: multiPermissionPermit((uint256,(address,uint8[])[])[],uint256,uint8,bytes32,bytes32)
  says: the deployed code has the multiPermissionPermit entry point
  for:
  - notes
- id: permit
  source: '0x20bdae1413659f47416f769a4b27044946bc9923'
  file: DCAPermissionsManager.sol
  lines:
  - 151
  - 169
  has: address _signer = ECDSA.recover(_hash, _v, _r, _s);
  says: permit recovers the signer with ECDSA and requires it to equal the position owner
  for:
  - evidence-1
  - what
- id: permpermit
  source: '0x20bdae1413659f47416f769a4b27044946bc9923'
  file: DCAPermissionsManager.sol
  lines:
  - 172
  - 192
  has: address _signer = ECDSA.recover(_hash, _v, _r, _s);
  says: permissionPermit recovers the signer with ECDSA and requires it to equal the position owner
  for:
  - evidence-1
  - what
- id: multipermit
  source: '0x20bdae1413659f47416f769a4b27044946bc9923'
  file: DCAPermissionsManager.sol
  lines:
  - 195
  - 222
  has: address _signer = ECDSA.recover(_hash, _v, _r, _s);
  says: multiPermissionPermit recovers the signer with ECDSA and requires it to equal the owner of each position
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x20bdae1413659f47416f769a4b27044946bc9923'
  file: ECDSA.sol
  lines:
  - 157
  - 160
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile with all remaining gas and reverts on an empty result
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x20bdae1413659f47416f769a4b27044946bc9923'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the code
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-old
  bytecode: '0x20bdae1413659f47416f769a4b27044946bc9923'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the code
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x20bdae1413659f47416f769a4b27044946bc9923'
  fn: approve(address,uint256)
  says: the code has the direct ERC-721 approve function
  for:
  - notes
- id: approve-src
  source: '0x20bdae1413659f47416f769a4b27044946bc9923'
  file: ERC721.sol
  lines:
  - 112
  - 122
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender())
  says: approve sets the approval when the caller is the token owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: modify
  source: '0x20bdae1413659f47416f769a4b27044946bc9923'
  file: DCAPermissionsManager.sol
  lines:
  - 124
  - 127
  has: if (msg.sender != ownerOf(_id)) revert NotOwner();
  says: modify sets permissions when the caller is the position owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: modifymany
  source: '0x20bdae1413659f47416f769a4b27044946bc9923'
  file: DCAPermissionsManager.sol
  lines:
  - 130
  - 137
  has: modify(_permissions[i].tokenId, _permissions[i].permissionSets);
  says: modifyMany calls modify for each position, so the owner sets permissions directly
  for:
  - evidence-2
  - what
- id: modify-call
  call: '0x20bdae1413659f47416f769a4b27044946bc9923'
  from: '0x2f36399a6fe5472f0264642518c36515e033f206'
  data: '0x0b7d4820000000000000000000000000000000000000000000000000000000000000020e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the position owner can call modify directly at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x20bdae1413659f47416f769a4b27044946bc9923'
  from: '0x2f36399a6fe5472f0264642518c36515e033f206'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000020e'
  is: 0x
  says: the position owner can call approve directly at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: modifymany-call
  call: '0x20bdae1413659f47416f769a4b27044946bc9923'
  from: '0x2f36399a6fe5472f0264642518c36515e033f206'
  data: '0x4bab5900000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the position owner can call modifyMany directly at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: modify-other
  call: '0x20bdae1413659f47416f769a4b27044946bc9923'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x0b7d4820000000000000000000000000000000000000000000000000000000000000020e00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x30cd7471'
  says: a caller other than the position owner is refused by modify
  for:
  - evidence-2
- id: permit-revert
  call: '0x20bdae1413659f47416f769a4b27044946bc9923'
  data: '0x7ac2ff7b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000020effffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001845434453413a20696e76616c6964207369676e61747572650000000000000000'
  says: 'permit with zero r and s reverts with ECDSA: invalid signature at the block'
  for:
  - evidence-1
- id: hub
  call: '0x20bdae1413659f47416f769a4b27044946bc9923'
  fn: hub()(address)
  is: '0xa5adc5484f9997fbf7d405b9aa62a7d88883c345'
  says: the DCA hub is set to 0xA5Ad…C345
  for:
  - evidence-3
- id: hub-pm
  call: '0xa5adc5484f9997fbf7d405b9aa62a7d88883c345'
  fn: permissionManager()(address)
  is: '0x20bdae1413659f47416f769a4b27044946bc9923'
  says: the hub returns this contract as its permissions manager
  for:
  - evidence-3
  - what
- id: supply
  call: '0x20bdae1413659f47416f769a4b27044946bc9923'
  fn: totalSupply()(uint256)
  is: 255
  says: 255 positions exist at the block, so the contract is in use
  for:
  - evidence-3
- id: owner
  call: '0x20bdae1413659f47416f769a4b27044946bc9923'
  fn: ownerOf(uint256)(address)
  args:
  - 526
  is: '0x2f36399a6fe5472f0264642518c36515e033f206'
  says: position 526 is owned by 0x2F36…F206 at the block
  for:
  - evidence-3
- id: set-hub
  call: '0x20bdae1413659f47416f769a4b27044946bc9923'
  from: '0x000000000000000000000000000000000000dead'
  fn: setHub(address)
  args:
  - '0x000000000000000000000000000000000000dead'
  reverts_with: '0x79fb96cd'
  says: setHub reverts once the hub is set, so the hub cannot be changed
  for:
  - notes
- id: governor
  call: '0x20bdae1413659f47416f769a4b27044946bc9923'
  fn: governor()(address)
  is: '0xec864be26084ba3bbf3caacf8f6961a9263319c4'
  says: the governor is 0xEC86…19C4
  for:
  - notes
- id: descriptor
  source: '0x20bdae1413659f47416f769a4b27044946bc9923'
  file: DCAPermissionsManager.sol
  lines:
  - 225
  - 229
  has: function setNFTDescriptor(IDCAHubPositionDescriptor _descriptor) external onlyGovernor
  says: setNFTDescriptor is governor-gated and changes the NFT descriptor, not the signature checks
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
- who: r-20bdae14, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DCAPermissionsManager at 0x20bdae1413659f47416f769a4b27044946bc9923: permit, permissionPermit
    and multiPermissionPermit recover the signer with ECDSA/ecrecover and require the recovered signer to equal
    the position owner; there is no ERC-1271 path and no fixed-gas cap. The same acts stay open by direct call (approve,
    modify, modifyMany from the owner succeed; a non-owner is refused). The contract is in use: the DCA hub 0xa5adc5484f9997fbf7d405b9aa62a7d88883c345
    reports this address as permissionManager, totalSupply is 255, and the contract holds /bin/bash. LOW -> INFORMATIONAL
    PQ-19, liveness: a holder whose account takes real code loses the signed permissions, while a direct call still
    works and an EIP-7702 delegation keeps working. Project mean-finance is named in the verified source. The refuter
    agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit, permissionPermit and multiPermissionPermit recover with ECDSA and require the position owner; direct approve, modify and modifyMany remain open; no ERC-1271 selector exists; the hub points to this permissions manager and 255 positions exist."
  claims: "70803d5e2ee3d3362b42be467b6db41687a48c3c841230cdd38ca0a51c5b3fac"
related: []
---

## What happens

This contract is Mean Finance's ERC-721 permissions manager for DCA positions: an owner can approve a spender or set operator permissions by signature or direct call. If the owner's account takes real code, the signed paths stop; an EIP-7702 delegation keeps working and direct calls still work.

## Evidence

- The [source](https://etherscan.io/address/0x20bdae1413659f47416f769a4b27044946bc9923#code) recovers the signer with ECDSA in permit and both permission permits, requires the owner; no ERC-1271 path.
- The [source](https://etherscan.io/address/0x20bdae1413659f47416f769a4b27044946bc9923#code) lets the owner set approval with approve and permissions with modify or modifyMany, with no signature.
- The [contract](https://etherscan.io/address/0x20bdae1413659f47416f769a4b27044946bc9923#code) is in use: the hub points to it as its permissions manager and 255 positions exist at the block.

## Reviewer notes

### Mechanism

DCAPermissionsManager is the ERC-721 permissions manager of Mean Finance's DCA hub: hub() at the block is 0xA5Ad…C345, and the hub's permissionManager() returns this address. permit (lines 151-169) builds an EIP-712 hash with the owner's nonce, recovers the signer at line 165 with ECDSA.recover and requires it to equal ownerOf(tokenId) at line 166 before _approve. permissionPermit (lines 172-192) and multiPermissionPermit (lines 195-222) recover and compare the same way at lines 188-189 and 208-209 before _modify. ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 157) and reverts on a zero result (line 158). No function calls isValidSignature, and neither ERC-1271 selector is in the bytecode. The same acts are open by direct call: approve (ERC721.sol line 112, caller is the owner or approved for all) and modify (line 124, caller must equal ownerOf) or modifyMany (line 130, calls modify for each position). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the three signed functions revert for that owner; an EIP-7702 delegation still recovers. The configuration setters are setHub (line 60, reverts once set) and setNFTDescriptor (line 225, onlyGovernor, changes the display descriptor).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the bytecode, and the source calls no account.
- Ruled out: A direct path for the same acts: eth_call at the block of modify(526, []), approve(0x…dEaD, 526) and modifyMany([(526, [])]) from position owner 0x2F36…F206 succeeds; modify from another caller reverts with NotOwner (0x30cd7471).
- Ruled out: An unused or retired contract: hub() is 0xA5Ad…C345, its permissionManager() returns this address, totalSupply() is 255, and position 526 has an owner at the block.
- Ruled out: An admin path that changes the signature checks: the governor can call setNFTDescriptor (changes the token URI descriptor) and hand over the governorship; setHub reverts once the hub is set; no function rewrites the permit checks. The governor is 0xEC86…19C4.
- Ruled out: Breaks by itself: ECDSA.recover calls the ecrecover precompile with all remaining gas (ECDSA.sol lines 157-160); no fixed gas amount is in the source, and the dossier lists no replay.
- Ruled out: A fault usable today: none seen; each signed function checks the deadline, the owner's nonce and that the recovered signer equals ownerOf, and the direct functions check the caller against ownerOf.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

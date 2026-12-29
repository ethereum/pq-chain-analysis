---
id: nftbridgetransfers-3a470598-rotate-signer-before-migrating
format: 2
title: NFT bridge stops if all three managers move their accounts to real code
status: candidate
severity: INFORMATIONAL
justification: A manager whose account takes real code cannot sign; it stops only if all three do, and others can
  replace a key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a47059869d6b650086ca9081ae00e9aad9135a4'
  name: NFTBridgeTransfers
  code: verified
  code_url: https://etherscan.io/address/0x3a47059869d6b650086ca9081ae00e9aad9135a4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a manager key with changeManager before its account moves to real code, keeping at least one signer
  without real code.
evidence_level: source
checks:
- id: ismanager
  source: '0x3a47059869d6b650086ca9081ae00e9aad9135a4'
  file: NFTBridgeTransfers.sol
  line: 306
  has: require(managers[0] == msg.sender || managers[1] == msg.sender || managers[2] == msg.sender, "Not manager");
  says: only one of the three stored managers can call the settings
  for:
  - evidence-2
  - what
- id: verify
  source: '0x3a47059869d6b650086ca9081ae00e9aad9135a4'
  file: NFTBridgeTransfers.sol
  line: 380
  has: address mSigner = ECDSA.recover(ECDSA.toEthSignedMessageHash(_taskHash), _sig);
  says: the approval is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x3a47059869d6b650086ca9081ae00e9aad9135a4'
  file: NFTBridgeTransfers.sol
  line: 381
  has: require(mSigner == managers[0] || mSigner == managers[1] || mSigner == managers[2], "Invalid signature"  );
  says: the recovered address must be one of the stored managers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: different
  source: '0x3a47059869d6b650086ca9081ae00e9aad9135a4'
  file: NFTBridgeTransfers.sol
  line: 382
  has: require(mSigner != msg.sender, "Signature from different managers required");
  says: the signer must be a manager other than the caller
  for:
  - action
  - evidence-1
  - what
- id: rotate
  source: '0x3a47059869d6b650086ca9081ae00e9aad9135a4'
  file: NFTBridgeTransfers.sol
  lines:
  - 387
  - 393
  has: managers[_index] = _manager;
  says: changeManager replaces a manager after verifyApproval passes
  for:
  - action
  - evidence-2
  - justification
- id: unlockapproval
  source: '0x3a47059869d6b650086ca9081ae00e9aad9135a4'
  file: NFTBridgeTransfers.sol
  lines:
  - 370
  - 376
  has: IERC721(NFT2DAddress).setApprovalForAll(unlocker, _approval);
  says: the unlocker's approval over held NFTs is set only through verifyApproval
  for:
  - what
- id: m0
  call: '0x3a47059869d6b650086ca9081ae00e9aad9135a4'
  fn: managers(uint8)(address)
  args:
  - 0
  is: '0x00d6E1038564047244Ad37080E2d695924F8515B'
  says: manager 0 at the block
  for:
  - what
- id: m1
  call: '0x3a47059869d6b650086ca9081ae00e9aad9135a4'
  fn: managers(uint8)(address)
  args:
  - 1
  is: '0xeA50CE6EBb1a5E4A8F90Bfb35A2fb3c3F0C673ec'
  says: manager 1 at the block
  for:
  - what
- id: m2
  call: '0x3a47059869d6b650086ca9081ae00e9aad9135a4'
  fn: managers(uint8)(address)
  args:
  - 2
  is: '0xB1A951141F1b3A16824241f687C3741459E33225'
  says: manager 2 at the block
  for:
  - what
- id: c0
  code: '0x00d6e1038564047244ad37080e2d695924f8515b'
  is: empty
  says: manager 0 has no code
  for:
  - notes
- id: c1
  code: '0xea50ce6ebb1a5e4a8f90bfb35a2fb3c3f0c673ec'
  is: empty
  says: manager 1 has no code
  for:
  - notes
- id: c2
  code: '0xb1a951141f1b3a16824241f687c3741459e33225'
  is: empty
  says: manager 2 has no code
  for:
  - notes
- id: taskindex
  call: '0x3a47059869d6b650086ca9081ae00e9aad9135a4'
  fn: taskIndex()(uint16)
  is: '0'
  says: no signed change has ever run
  for:
  - what
- id: depositindex
  call: '0x3a47059869d6b650086ca9081ae00e9aad9135a4'
  fn: depositIndex()(uint256)
  is: '0'
  says: no NFT has ever been deposited
  for:
  - what
- id: nft2d
  call: '0x57e9a39ae8ec404c08f88740a9e6e306f50c937f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a47059869d6b650086ca9081ae00e9aad9135a4'
  is: '0'
  says: holds no NFT of the first collection
  for:
  - notes
- id: nft3d
  call: '0xb20217bf3d89667fa15907971866acd6ccd570c8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a47059869d6b650086ca9081ae00e9aad9135a4'
  is: '0'
  says: holds no NFT of the second collection
  for:
  - notes
- id: pay-gate
  source: '0x3a47059869d6b650086ca9081ae00e9aad9135a4'
  file: NFTBridgeTransfers.sol
  line: 370
  has: isManager
  says: setUnlockerApproval, the only release of deposited NFTs, is gated by isManager, so only a manager sends it
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3a470598, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Works until a manager''s account takes real code'' is wrong; it keeps working
    while any one manager has no code. Say: ''A manager whose account takes real code cannot sign; it stops only
    if all three do, and the others can replace a key first.'' (the card was edited after this answer)'
- who: reader-110, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT bridge: three managers; a settings change needs one manager''s call and another''s ECDSA
    signature. A migration notice: LOW re-rated INFORMATIONAL, impact liveness. The refuter objected that the justification
    (''works until a manager''s account takes real code'') was wrong, since one migrated manager does not stop it.
    Rewritten: it stops only if all three migrate, and the others can replace a key first. Resubmitted and accepted.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: verifyApproval (NFTBridgeTransfers.sol:380-382) ECDSA-recovers a signer that must be a stored manager other than the caller; changeManager (387-393) rotates. Node: no code, nonces 607/47/0, taskIndex 0."
  claims: "1121a8a80991fe73b417d3cae51f1135c322d74300c41547e99fa8ad3474aeba"
related: []
---

## What happens

Three managers run this NFT bridge's settings: one calls, and another must sign with ECDSA. A manager whose account takes real code can still call but not sign; if all three do, no setting can change. It has never taken a deposit or run a signed change.

## Evidence

- [verifyApproval](https://etherscan.io/address/0x3a47059869d6b650086ca9081ae00e9aad9135a4#code) recovers the signature with ECDSA and accepts only a stored manager other than the caller.
- [changeManager](https://etherscan.io/address/0x3a47059869d6b650086ca9081ae00e9aad9135a4#code) replaces a manager key when one manager calls and another signs.

## Reviewer notes

### Mechanism

setBankVault, setGasFee, setUnlocker, setUnlockerApproval and changeManager are gated by isManager (lines 305-308: msg.sender is one of managers[0..2]) and call verifyApproval (lines 378-385), which recovers an eth_sign signature over (value, taskIndex, function id) with ECDSA, requires the signer to be one of the three stored managers and different from the caller, and marks the task used. setUnlockerApproval (lines 370-376) is the only way deposited NFTs leave: it approves the unlocker on both NFT contracts. changeManager (lines 387-393) replaces any of the three managers. Under EIP-8151 a manager whose account has real code still passes isManager as caller but cannot produce a signature; the contract keeps working while at least one manager account has no real code. At the block the three managers are accounts without code (nonces 607, 47 and 0), unlocker is unset, taskIndex and depositIndex are 0, and the contract holds 0 ETH and 0 tokens of both NFT collections it accepts. bridgeSend needs no signature and keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for managers with code: verifyApproval has none (lines 378-385).
- Ruled out: a closed path: the three managers are accounts without code at the block; the one with nonce 0 is presumed live.
- Ruled out: a failure with nobody migrating: the recovery goes through Solidity's ecrecover with all gas forwarded, no fixed gas amount.
- Ruled out: a direct path without a signature for the settings: every setter calls verifyApproval; only bridgeSend and onERC721Received need none.
- Ruled out: an upgrade path: the contract is not a proxy and has no owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053), re-read under the census's ruling on #6162 and the lead's rule on #6053 (8156445080): setUnlockerApproval is isManager-gated, so only the managers send the call that releases NFTs: covered.
- 2026-12-29: census (owner merge of #6171): status back to candidate, as nobody has checked the card as it now stands.

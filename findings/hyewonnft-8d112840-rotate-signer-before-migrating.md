---
id: hyewonnft-8d112840-rotate-signer-before-migrating
format: 2
title: Whitelist minting stops if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code, and the owner can replace the key with updateSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  name: HyewonNft
  code: verified
  code_url: https://etherscan.io/address/0x8d112840d867856bac632d7fb8d03bc17fefa1c9#code
  copies: 1
  admin: '0x457cb106060ea01e996f85c1ac7e8612c74433e1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with updateSigner as the contract owner before that signer's account takes real code.
evidence_level: source
checks:
- id: entry
  source: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  file: contracts/HyewonNft.sol
  lines:
  - 141
  - 146
  has: uint16 quantity ) external payable nonReentrant whenNotPaused {
  says: whitelistMint is the signed mint entry point and is disabled while the contract is paused
  for:
  - evidence-1
  - what
- id: checkcall
  source: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  file: contracts/HyewonNft.sol
  line: 164
  has: _updateWhitelistUsed(currentRoundNumber, quantity, v, r, s);
  says: whitelistMint runs the signature check before minting
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  file: contracts/HyewonNft.sol
  line: 879
  has: return ecrecover(hash, v, r, s) == _signer;
  says: whitelist signatures are recovered with ECDSA and compared with the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: reject
  source: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  file: contracts/HyewonNft.sol
  lines:
  - 847
  - 858
  has: if (!_verifySig(hash, v, r, s)) { revert SignatureNotMatch(); }
  says: a signature that does not match the signer rejects the mint
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  file: contracts/HyewonNft.sol
  lines:
  - 761
  - 763
  has: function updateSigner(address newSigner) external onlyOwner {
  says: only the owner can replace the signer key with updateSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpause
  source: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  file: contracts/HyewonNft.sol
  lines:
  - 712
  - 714
  has: function unpause() external onlyOwner {
  says: the owner can unpause the contract
  for:
  - what
- id: newround
  source: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  file: contracts/HyewonNft.sol
  lines:
  - 282
  - 292
  has: address admin // admin for the round ) external onlyOwner {
  says: the owner can open a new minting round
  for:
  - what
- id: whitelistonly
  source: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  file: contracts/HyewonNft.sol
  lines:
  - 129
  - 131
  has: revert WhitelistOnlyRound();
  says: mint() rejects a whitelist-only round
  for:
  - notes
- id: adminonly
  source: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  file: contracts/HyewonNft.sol
  lines:
  - 180
  - 202
  has: onlyOwnerOrAdmin(currentRoundNumber)
  says: adminMint is restricted to the owner or the round admin and adminMintTo to the owner
  for:
  - notes
- id: owner
  call: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  fn: owner()(address)
  is: '0x457cb106060ea01e996f85c1ac7e8612c74433e1'
  says: the owner is 0x457Cb106060EA01e996f85c1AC7e8612c74433E1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x457cb106060ea01e996f85c1ac7e8612c74433e1'
  is: empty
  says: the owner is an externally owned account, not a contract
  for:
  - action
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x457cb106060ea01e996f85c1ac7e8612c74433e1'
  min: 1
  says: the owner has sent transactions and is a live key
  for:
  - action
  - evidence-2
  - what
- id: signer
  storage: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  slot: 17
  is: 0
  says: the signer key in slot 17 is unset at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - evidence-3
  - what
- id: state
  call: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  fn: getState()(uint8)
  is: 3
  says: getState reports END_MINTING (3) at the block
  for:
  - evidence-3
  - what
- id: round
  call: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  fn: getCurrentRound()((uint16,uint256,uint256,uint256,string,uint256,uint16,bool,bool,uint256,uint256,uint256,uint256,bool,address))
  is:
  - 2
  - 414
  - 60
  - 0
  - ''
  - 80000000000000000
  - 20
  - false
  - false
  - 0
  - 0
  - 1654261200
  - 1654873199
  - false
  - '0x457cb106060ea01e996f85c1ac7e8612c74433e1'
  says: the current round is round 2, ended 2022-06-10 (timestamp 1654873199), and is not a whitelist round
  for:
  - evidence-3
  - what
- id: closed
  call: '0x8d112840d867856bac632d7fb8d03bc17fefa1c9'
  fn: whitelistMint(uint8,bytes32,bytes32,uint16)
  args:
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Pausable: paused'
  says: whitelistMint reverts while the contract is paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8d112840, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HyewonNft 0x8d112840: whitelistMint (HyewonNft.sol lines 141-166) calls _updateWhitelistUsed (lines
    847-862), which calls _verifySig (lines 873-880): ecrecover(hash, v, r, s) == _signer (slot 17), reverting SignatureNotMatch
    on mismatch; updateSigner (lines 761-763) is onlyOwner and the owner 0x457cb106 is a live codeless EOA (nonce
    34). The contract is paused, the signer is unset and the round ended in 2022; the owner can unpause, start a
    new round and set a signer. PQ-17 INFORMATIONAL dormant notice (candidate, source); no ERC-1271 path. Refuter
    agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: whitelistMint recovers with ecrecover and compares with the stored _signer in slot 17, reverting SignatureNotMatch on mismatch; updateSigner is onlyOwner and the owner is a live codeless EOA; the contract is paused, the signer is unset and the round ended in 2022, and the owner can unpause, start a round and set a signer; no ERC-1271 path; checks all re-ran green at block 26,438,999. Dormant PQ-17 INFORMATIONAL notice."
  claims: "a751768a908599a5cd4312f60a664e135419a9d2d5a425910ea73fae00d91f02"
related: []
---

## What happens

Whitelist minting checks an ECDSA signature against the stored signer key. It is paused, the signer is unset and its last round ended in 2022; the owner can reopen it. If the signer's account takes real code, whitelist minting reverts until the owner replaces it; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x8d112840d867856bac632d7fb8d03bc17fefa1c9#code) recovers whitelist signatures with ecrecover against the stored signer and reverts on a mismatch.
- `updateSigner` replaces the signer key and only the [owner](https://etherscan.io/address/0x457Cb106060EA01e996f85c1AC7e8612c74433E1) can call it.
- The [contract](https://etherscan.io/address/0x8d112840d867856bac632d7fb8d03bc17fefa1c9#code) is paused, its signer key is unset and its current round ended in 2022.

## Reviewer notes

### Mechanism

whitelistMint (HyewonNft.sol lines 141-166) requires the current round to be whitelisted and calls _updateWhitelistUsed (847-862), which hashes (address(this), round, msg.sender, "whitelistClaim") and calls _verifySig (873-880): ecrecover(hash, v, r, s) == _signer, reverting with SignatureNotMatch otherwise. _signer is storage slot 17, written only by updateSigner (761-763, onlyOwner). At block 26,438,999 slot 17 is 0, paused() is true, currentRoundNumber is 2 and getState() is 3 (END_MINTING); owner() is the EOA 0x457Cb106060EA01e996f85c1AC7e8612c74433E1 (nonce 34), which can unpause (712-714), open a new round (282-328, onlyOwner) and set a signer with updateSigner. The call to the precompile at pc 0x4bd2 forwards GAS, so no fixed-gas issue. There is no ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no ERC-1271 path: _verifySig only compares ecrecover(hash, v, r, s) with _signer (lines 873-880); a signer with real code is never asked another way.
- Ruled out: not a fixed-gas recovery: the staticcall to the precompile at pc 0x4bd2 forwards GAS, so the fixed-gas pattern does not apply.
- Ruled out: the signer key is unset at the block (slot 17 is 0), but the path is not closed for good: owner 0x457Cb106060EA01e996f85c1AC7e8612c74433E1 is an EOA with nonce 34 and can call updateSigner, unpause and newRound.
- Ruled out: no direct path lets a user mint on a whitelist round without the signature: mint() reverts with WhitelistOnlyRound (lines 129-131), adminMint is onlyOwnerOrAdmin and adminMintTo is onlyOwner (lines 180-202).
- Ruled out: no replay or trace lead: the dossier's scan, use, signers and copies are empty, and the row reports no transactions in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

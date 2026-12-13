---
id: contract-b639703a-rotate-signer-before-migrating
format: 2
title: Signed airdrops stop if the owner's account takes real code without ERC-1271
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner moves to real code without ERC-1271; it can rotate the owner or airdrop directly
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb639703a86140b30d4a03968b468a12737b9d469'
  name: "Airdrop"
  code: verified
  code_url: https://etherscan.io/address/0xb639703a86140b30d4a03968b468a12737b9d469#code
  copies: 360
  family: e2ad46c23e769524b001473371d6f791
  admin: '0x27fec80d52512e65e06cf5134d0de2d7e6783636'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner takes real code, rotate it with setOwner or use code answering ERC-1271; direct owner airdrops
  keep working.
evidence_level: source
checks:
- id: clone
  bytecode: '0xb639703a86140b30d4a03968b468a12737b9d469'
  has: 735a8f7440455ee05b77edabe0dc363b71bc5d2c415af4
  says: the address is a 44-byte clone that delegate-calls the Airdrop code at 0x5a8f…2c41
  for:
  - what
- id: owner
  call: '0xb639703a86140b30d4a03968b468a12737b9d469'
  fn: owner()(address)
  is: '0x27fec80d52512e65e06cf5134d0de2d7e6783636'
  says: 'the clone is initialized: its owner at the block is 0x27fe…3636'
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x27fec80d52512e65e06cf5134d0de2d7e6783636'
  is: delegation
  target: '0x2aafee579a0181e61c5992556a3a7b464e7ca13a'
  says: the owner holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
- id: verify20
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: contracts/prebuilts/airdrop/Airdrop.sol
  line: 584
  has: SignatureCheckerLib.isValidSignatureNowCalldata(owner(), digest, signature)
  says: the ERC-20 signed airdrop checks the owner's signature with SignatureCheckerLib
  for:
  - evidence-1
  - what
- id: verify721
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: contracts/prebuilts/airdrop/Airdrop.sol
  line: 599
  has: SignatureCheckerLib.isValidSignatureNowCalldata(owner(), digest, signature)
  says: the ERC-721 signed airdrop checks the owner's signature with SignatureCheckerLib
  for:
  - evidence-1
- id: verify1155
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: contracts/prebuilts/airdrop/Airdrop.sol
  line: 614
  has: SignatureCheckerLib.isValidSignatureNowCalldata(owner(), digest, signature)
  says: the ERC-1155 signed airdrop checks the owner's signature with SignatureCheckerLib
  for:
  - evidence-1
- id: lib-ecdsa
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 166
  - 171
  has: if iszero(or(iszero(returndatasize()), xor(signer, mload(t)))) {
  says: the ECDSA branch accepts only when ecrecover returns the owner, and otherwise falls through
  for:
  - what
- id: lib-1271-sel
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  line: 176
  has: let f := shl(224, 0x1626ba7e)
  says: after the ECDSA branch the library builds an ERC-1271 isValidSignature call
  for:
  - what
- id: lib-1271-call
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 176
  - 199
  has: signer, // The `signer` address.
  says: the ERC-1271 call goes to the owner with the full signature and accepts its magic value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct20
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: contracts/prebuilts/airdrop/Airdrop.sol
  line: 172
  has: function airdropERC20(address _tokenAddress, AirdropContentERC20[] calldata _contents) external onlyOwner
  says: the owner can push an ERC-20 airdrop by a direct call
  for:
  - action
  - justification
- id: direct721
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: contracts/prebuilts/airdrop/Airdrop.sol
  line: 190
  has: function airdropERC721(address _tokenAddress, AirdropContentERC721[] calldata _contents) external onlyOwner
  says: the owner can push an ERC-721 airdrop by a direct call
  for:
  - action
- id: direct1155
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: contracts/prebuilts/airdrop/Airdrop.sol
  line: 208
  has: function airdropERC1155(address _tokenAddress, AirdropContentERC1155[] calldata _contents) external onlyOwner
  says: the owner can push an ERC-1155 airdrop by a direct call
  for:
  - action
- id: from-owner
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: contracts/prebuilts/airdrop/Airdrop.sol
  line: 254
  has: address _from = owner();
  says: the signed ERC-20 airdrop moves tokens from the owner, as the direct one moves them from the owner as caller
  for:
  - what
  - whose
- id: setowner
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: contracts/extension/Ownable.sol
  lines:
  - 41
  - 46
  has: function setOwner(address _newOwner) external override {
  says: setOwner replaces the owner when _canSetOwner allows it
  for:
  - action
  - evidence-2
  - justification
- id: canset
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: contracts/prebuilts/airdrop/Airdrop.sol
  lines:
  - 511
  - 513
  has: return msg.sender == owner();
  says: only the current owner may call setOwner
  for:
  - action
  - evidence-2
  - justification
- id: ecrecover-first
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 128
  - 160
  has: 1, // Address of `ecrecover`.
  says: the library calls ecrecover first for any non-zero signer, without checking whether the signer has code
  for:
  - evidence-1
  - justification
  - what
- id: deleg-no1271
  bytecode: '0x2aafee579a0181e61c5992556a3a7b464e7ca13a'
  has: 1626ba7e
  absent: true
  says: the owner's current delegate code holds no ERC-1271 selector
  for:
  - evidence-2
- id: expiry
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: contracts/prebuilts/airdrop/Airdrop.sol
  lines:
  - 238
  - 240
  has: if (req.expirationTimestamp < block.timestamp) {
  says: a signed request is refused after its own expiry
  for:
  - what
- id: uid
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: contracts/prebuilts/airdrop/Airdrop.sol
  lines:
  - 242
  - 244
  has: if (processed[req.uid]) {
  says: a signed request is refused once its id was used
  for:
  - what
- id: entry
  source: '0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41'
  file: contracts/prebuilts/airdrop/Airdrop.sol
  line: 236
  has: function airdropERC20WithSignature(AirdropRequestERC20 calldata req, bytes calldata signature) external {
  says: anyone may submit a signed request; there is no pause or role guard
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b639703a-2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a PQ-17 notice, INFORMATIONAL, after the author''s first not-affected verdict was refuted:
    this Airdrop clone''s Solady isValidSignatureNowCalldata tries ecrecover first (SignatureCheckerLib.sol lines
    131-172) and asks ERC-1271 only on failure, so requests its owner signed stop paying if the owner''s account
    takes real code that does not answer ERC-1271 (its current delegate code does not). The signed airdrops are
    live, guarded only by each request''s expiry, an unused id and the owner''s signature; the owner can rotate
    with setOwner or use the direct owner-only airdrops. A second refuter agreed with the rewritten card.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignatureCheckerLib.sol 128-199 tries ecrecover on owner() before ERC-1271 with no code check; Airdrop.sol 236-244 shows the path live (expiry, uid only); owner is a 7702 delegation, setOwner rotates"
  claims: "59727d4886d81218fd38617e9112763680719cc871ff76432a6fada97d8970e6"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner's ecrecover-first signature check whose ERC-1271 fallback the owner's delegate code cannot answer, the 7702-delegated owner and the direct airdrop paths are checked"
  claims: "e2e74b04fc6bd18a0dbea9550555ba85f7f601085aae7866246a7290d310f3ab"
related: []
---

## What happens

This Airdrop clone pays requests its owner signed from the owner's tokens; the path is live, limited only by each request's expiry and unused id. It tries ecrecover first, so if the owner's account takes real code without ERC-1271, signed requests stop paying.

## Evidence

- [Airdrop](https://etherscan.io/address/0x5a8f7440455ee05b77edabe0dc363b71bc5d2c41#code) checks each signed request against owner() with ecrecover first, then ERC-1271.
- The [owner](https://etherscan.io/address/0x27fec80d52512e65e06cf5134d0de2d7e6783636) holds an EIP-7702 delegation whose code has no ERC-1271 selector, and can replace itself with setOwner.

## Reviewer notes

### Mechanism

The address is a clone of the Airdrop code at 0x5a8f…2c41. airdropERC20/721/1155WithSignature (Airdrop.sol 236-342) take a request from anyone, refuse it if expired (238) or its uid processed (242), then verify an EIP-712 digest with SignatureCheckerLib.isValidSignatureNowCalldata(owner(), …) (584, 599, 614) and move tokens from owner(). The library (SignatureCheckerLib.sol 120-199) calls ecrecover first for any non-zero signer and accepts on a match; only then does it call isValidSignature (0x1626ba7e) on the owner. It never checks the owner's code size, so under EIP-8151 an owner with real code counts only if that code answers ERC-1271. setOwner (Ownable.sol 41-46) lets the current owner (Airdrop.sol 511-513) install another owner; airdropERC20/721/1155 (172, 190, 208) let the owner push the same transfers directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 360 addresses run this code.
- Ruled out: no pause, role or phase guards the signed functions: only expiry and uid per request (Airdrop.sol 236-244).
- Ruled out: the owner at the block holds an EIP-7702 delegation, which EIP-8151 still recovers, so nothing fails today.
- Ruled out: the gas given to ecrecover is gas(), not a fixed amount (SignatureCheckerLib.sol 156-164).
- Ruled out: the clone holds no ETH or priced tokens; tokens move from the owner's balance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

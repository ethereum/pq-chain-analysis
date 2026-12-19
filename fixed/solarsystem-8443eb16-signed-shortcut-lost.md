---
id: solarsystem-8443eb16-signed-shortcut-lost
format: 2
title: SolarSystem NFT relayed calls stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path is lost; holders and the owner can still make the same calls directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8443eb16a72538897092e30abb5d077297996cf8'
  name: SolarSystem
  code: verified
  code_url: https://etherscan.io/address/0x8443eb16a72538897092e30abb5d077297996cf8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2db4d218b16b3bb7aee33eb8e4c23f5aa7ad4993'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transfer, approval and owner functions directly, not through a relayer, once your account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x8443eb16a72538897092e30abb5d077297996cf8'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify() requires a non-zero user and that ecrecover of the signed meta-transaction returns that user
  for:
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x8443eb16a72538897092e30abb5d077297996cf8'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 64
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature check, the contract calls itself with the user address appended, so the call runs as
    that user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender-mixin
  source: '0x8443eb16a72538897092e30abb5d077297996cf8'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: the sender is read from the appended data only on a self-call; a direct call uses msg.sender
  for:
  - action
  - evidence-2
  - what
- id: direct-transfer
  source: '0x8443eb16a72538897092e30abb5d077297996cf8'
  file: contracts/ERC721Tradable.sol
  lines:
  - 104
  - 136
  has: return ContextMixin.msgSender();
  says: transferFrom and safeTransferFrom check _msgSender, which is overridden with the mixin, so a direct caller
    is accepted
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x8443eb16a72538897092e30abb5d077297996cf8'
  file: openzeppelin-solidity/contracts/access/Ownable.sol
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner functions check _msgSender, so the owner can call them directly
  for:
  - action
  - what
- id: max-pieces
  source: '0x8443eb16a72538897092e30abb5d077297996cf8'
  file: contracts/ERC721Tradable.sol
  line: 30
  has: uint256 public constant maximumPieces = 1;
  says: at most one token can exist
  for:
  - what
- id: supply
  call: '0x8443eb16a72538897092e30abb5d077297996cf8'
  fn: totalSupply()(uint256)
  is: '1'
  says: one token exists at the block
  for:
  - what
- id: holder-nonce
  call: '0x8443eb16a72538897092e30abb5d077297996cf8'
  fn: getNonce(address)(uint256)
  args:
  - '0xe831e57a808c0321df5a3c6d3454641239eedad9'
  is: '0'
  says: the token holder has never run a relayed call
  for:
  - notes
- id: owner-nonce
  call: '0x8443eb16a72538897092e30abb5d077297996cf8'
  fn: getNonce(address)(uint256)
  args:
  - '0x2db4d218b16b3bb7aee33eb8e4c23f5aa7ad4993'
  is: '0'
  says: the owner has never run a relayed call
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
- who: r-8443eb16, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SolarSystem NFT: executeMetaTransaction runs a relayed call only when ecrecover returns the user
    (no ERC-1271, no pause or deadline); direct transfers, approvals and owner calls stay open. 1 of 1 minted. LOW
    to INFORMATIONAL PQ-19. Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "7ff74b9c62eedc03ff0e9f8e13835b9043918e27083270ba098e2106d0589bde"
related: []
---

## What happens

This one-piece NFT runs a call for a user who signs it with ECDSA and has a relayer submit it. Once the user's account takes real code, relayed calls fail; an EIP-7702 delegation keeps working. Transfers, approvals and owner calls still work when the account calls the contract directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x8443eb16a72538897092e30abb5d077297996cf8#code) requires that ecrecover returns the user named in the call, then runs the call as that user.
- [transferFrom](https://etherscan.io/address/0x8443eb16a72538897092e30abb5d077297996cf8#code) takes the direct caller as the sender when the call does not come from the contract itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds a MetaTransaction from the user's stored nonce, requires verify() (89-105: signer != 0 and signer == ecrecover of the EIP-712 hash), increments the nonce and calls address(this) with the user address appended. ContextMixin.msgSender (ContentMixin.sol 6-25) reads that appended address only when msg.sender is the contract itself; otherwise it returns msg.sender. ERC721Tradable overrides _msgSender with it, so transferFrom, safeTransferFrom, approve, setApprovalForAll and onlyOwner (Ownable line 43) accept either the relayed user or the direct caller. The guards on the signed path are the nonce, the non-zero signer and the equality; there is no pause, deadline or role check. No ERC-1271 path. At the block: supply is 1 of a maximum of 1 (remaining() = 0), token 1 is held by an EOA, owner() is an EOA, and the contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: verify() has none (lines 89-105).
- Ruled out: Something breaking with nobody migrating: the recovery is Solidity's ecrecover with all gas forwarded, no fixed gas amount.
- Ruled out: A signature another party holds and relies on later: each meta-transaction runs at once and uses the signer's nonce; getNonce is 0 for the token holder and for the owner at the block, so neither has used the relayed path.
- Ruled out: An unused implementation: the address is not a proxy target; it holds its own state (totalSupply 1, owner set).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

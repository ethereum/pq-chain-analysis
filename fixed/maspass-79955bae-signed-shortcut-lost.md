---
id: maspass-79955bae-signed-shortcut-lost
format: 2
title: MasPass holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only relayed meta-transactions stop for accounts that take real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79955bae039ef61e7b0314a34b561761517e4f9d'
  name: MasPass
  code: verified
  code_url: https://etherscan.io/address/0x79955bae039ef61e7b0314a34b561761517e4f9d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd307d4f2fed4d5cd6aa6d35b9d3169a0844a8096'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to transfer and approve by direct call once their accounts take real code; relayed meta-transactions
  stop for them.
evidence_level: source
checks:
- id: mt-verify
  source: '0x79955bae039ef61e7b0314a34b561761517e4f9d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify() requires the user named in the call to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: mt-gate
  source: '0x79955bae039ef61e7b0314a34b561761517e4f9d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: the first check in executeMetaTransaction is the signature against the user's current nonce; no flag or
    pause precedes it
  for:
  - what
- id: mt-call
  source: '0x79955bae039ef61e7b0314a34b561761517e4f9d'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x79955bae039ef61e7b0314a34b561761517e4f9d'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 22
  has: sender = payable(msg.sender);
  says: the acting account is the appended address on a self-call, else the caller
  for:
  - evidence-2
  - justification
  - what
- id: tradable-sender
  source: '0x79955bae039ef61e7b0314a34b561761517e4f9d'
  file: contracts/ERC721Tradable.sol
  line: 55
  has: return ContextMixin.msgSender();
  says: _msgSender is the relay-aware sender for the token and owner functions
  for:
  - what
- id: direct-transfer
  source: '0x79955bae039ef61e7b0314a34b561761517e4f9d'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom moves a token when the caller owns it or is approved, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approval
  source: '0x79955bae039ef61e7b0314a34b561761517e4f9d'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll approves for the caller, with no signature
  for:
  - action
  - evidence-2
  - what
- id: only-owner
  source: '0x79955bae039ef61e7b0314a34b561761517e4f9d'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 42
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: owner-only functions accept the owner as direct caller or through the relay
  for:
  - evidence-2
  - what
- id: sel-emt
  selector: '0x79955bae039ef61e7b0314a34b561761517e4f9d'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relay function is in the runtime code
  for:
  - what
- id: no-1271
  bytecode: '0x79955bae039ef61e7b0314a34b561761517e4f9d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-oz
  bytecode: '0x79955bae039ef61e7b0314a34b561761517e4f9d'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: supply
  call: '0x79955bae039ef61e7b0314a34b561761517e4f9d'
  fn: totalSupply()(uint256)
  is: '95'
  says: 95 tokens exist, held by their owners
  for:
  - what
- id: owner
  call: '0x79955bae039ef61e7b0314a34b561761517e4f9d'
  fn: owner()(address)
  is: '0xd307d4f2fed4d5cd6aa6d35b9d3169a0844a8096'
  says: the owner is 0xd307…8096, who can call the owner-only functions
  for:
  - what
- id: owner-code
  code: '0xd307d4f2fed4d5cd6aa6d35b9d3169a0844a8096'
  is: empty
  says: the owner is a key without code, so its relay works today
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-79955bae, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): MasPass''s executeMetaTransaction checks
    ECDSA only against the user named in the call; transfers, approvals and owner calls stay open directly. Live:
    no guard on the relay, with 95 tokens minted. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction needs ecrecover == user (NativeMetaTransaction.sol 46-47, 96-104), no 1271; ERC721 and onlyOwner use _msgSender, so direct twins remain; no pause guards the relay"
  claims: "ac0e5c341366d55c340606b9a582d8eedede918956d817faf0f4ed09bc8a3219"
related: []
---

## What happens

MasPass is an NFT collection that runs a relayed call for a holder, or its owner, who signs it with ECDSA; the relay has no pause and is open. An account that takes real code loses the relay; transfers, approvals and owner settings by direct call still work, and an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x79955bae039ef61e7b0314a34b561761517e4f9d#code) runs a call as the user only if ecrecover returns that user; there is no ERC-1271 path.
- [transferFrom, setApprovalForAll and the owner's settings](https://etherscan.io/address/0x79955bae039ef61e7b0314a34b561761517e4f9d#code) take the caller as the acting account and need no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds the hash from the user's nonce, the user and the call data, and requires verify (89-105): userAddress non-zero and equal to ecrecover of the EIP-712 hash. It then bumps the nonce and calls itself with the user's address appended. _msgSender (ERC721Tradable.sol 49-56, ContentMixin.sol 11-22) reads that appended address on a self-call, else msg.sender. ERC721 transferFrom, safeTransferFrom, approve and setApprovalForAll and Ownable's onlyOwner use _msgSender, so a holder or the owner can act through the relay or by a direct call. The relay has no pause, phase or cap; its only guards are the signature and the per-user nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none, and the runtime code holds neither 0x1626ba7e nor its shifted form 0x0b135d3f.
- Ruled out: fixed gas: ecrecover is called as a Solidity builtin with all remaining gas.
- Ruled out: PQ-16/PQ-17: the recovered address is compared with the user named in the call, and every relayed act has a direct twin by plain call.
- Ruled out: minting through the relay: mintPublic and mintWhitelist use msg.sender, not _msgSender, so a relayed mint would act as the contract itself; mints are not part of the signed shortcut.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

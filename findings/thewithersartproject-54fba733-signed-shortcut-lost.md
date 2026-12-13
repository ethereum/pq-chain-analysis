---
id: thewithersartproject-54fba733-signed-shortcut-lost
format: 2
title: Withers Art holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path fails, and only after a holder moves to real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54fba733105c030d9f18d558a248b8f7775d6e90'
  name: TheWithersArtProject
  code: verified
  code_url: https://etherscan.io/address/0x54fba733105c030d9f18d558a248b8f7775d6e90#code
  copies: 1
  upgradeable: 'no'
  admin: '0x82f3f49f4b7dd5ec677e83be70e0030b4e1394be'
value:
  usd: 2779
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to transfer and approve by direct call; relayed calls fail for
  them.
evidence_level: source
checks:
- id: ecdsa
  source: '0x54fba733105c030d9f18d558a248b8f7775d6e90'
  file: contracts/polygon/NativeMetaTransaction.sol
  lines:
  - 98
  - 105
  has: ecrecover(
  says: verify compares the user named in the call with the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x54fba733105c030d9f18d558a248b8f7775d6e90'
  file: contracts/polygon/NativeMetaTransaction.sol
  line: 97
  has: 'require(signer != address(0), ''NativeMetaTransaction: INVALID_SIGNER'');'
  says: a zero signer is refused, so an empty recovery never matches
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x54fba733105c030d9f18d558a248b8f7775d6e90'
  file: contracts/polygon/NativeMetaTransaction.sol
  lines:
  - 47
  - 64
  has: address(this).call(
  says: after the signature check, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0x54fba733105c030d9f18d558a248b8f7775d6e90'
  file: contracts/polygon/ContextMixin.sol
  lines:
  - 10
  - 18
  has: mload(add(array, index))
  says: a self-call takes the appended address as the sender
  for:
  - what
- id: override
  source: '0x54fba733105c030d9f18d558a248b8f7775d6e90'
  file: contracts/TheWithersArtProject.sol
  line: 218
  has: return ContextMixin.msgSender();
  says: the contract's _msgSender is the relayed sender
  for:
  - what
- id: direct-transfer
  source: '0x54fba733105c030d9f18d558a248b8f7775d6e90'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the holder's own direct call
  for:
  - action
  - justification
  - what
- id: direct-approve
  source: '0x54fba733105c030d9f18d558a248b8f7775d6e90'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll accepts the holder's own direct call
  for:
  - action
  - justification
  - what
- id: withdraw
  source: '0x54fba733105c030d9f18d558a248b8f7775d6e90'
  file: contracts/TheWithersArtProject.sol
  lines:
  - 138
  - 141
  has: function withdraw() external onlyOwner
  says: only the owner can take the ETH the contract holds
  for:
  - whose
- id: owner
  call: '0x54fba733105c030d9f18d558a248b8f7775d6e90'
  fn: owner()(address)
  is: '0x82f3f49f4b7dd5ec677e83be70e0030b4e1394be'
  says: the owner at the block
  for:
  - whose
- id: owner-eoa
  code: '0x82f3f49f4b7dd5ec677e83be70e0030b4e1394be'
  is: empty
  says: the owner is an account without code
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-54fba733, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TheWithersArtProject (verified): executeMetaTransaction checks only an ECDSA signature, no ERC-1271
    fallback; transfers and approvals still work by direct call: migration notice, INFORMATIONAL (PQ-19), down from
    the study''s LOW. The 1.54 ETH is sale money only the owner withdraws (whose: operator); the public sale is
    on. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol 97-105) requires the user to equal ecrecover's result; transferFrom and setApprovalForAll take _msgSender, so a holder's direct call works"
  claims: "7ea4f5f4c561869883367998c0e87685ee58dab3683bfc687132bb6ce0546e23"
related: []
---

## What happens

The Withers Art Project, an NFT collection, runs a call on a holder's behalf when a relayer brings the holder's ECDSA signature. A holder whose account takes real code loses this relayed path; an EIP-7702 delegation keeps working. Transfers and approvals stay open by direct call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x54fba733105c030d9f18d558a248b8f7775d6e90#code) runs a call for the user named in it only if ecrecover returns that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 34-68) builds the EIP-712 hash of (nonce, userAddress, functionSignature), requires verify() to return true, bumps the nonce and calls address(this) with userAddress appended. verify (lines 90-106) requires userAddress != 0 and userAddress == ecrecover(...). _msgSender is overridden (TheWithersArtProject.sol line 218) by ContextMixin.msgSender, which reads the appended address when msg.sender is the contract itself. ERC721 approve, setApprovalForAll, transferFrom, safeTransferFrom, transferFromBulk and the onlyOwner functions all use _msgSender, so a holder can do each by direct call. Under EIP-8151 ecrecover returns nothing for a holder with real code, so verify fails and the relayed call reverts; nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 96-106).
- Ruled out: a rated issue: no constant gas is given to the precompile (Solidity ecrecover forwards all gas), and no signature is held by another party and checked later.
- Ruled out: purchase and mint cannot run through the relay: purchase requires msg.sender not to be a contract and tx.origin == msg.sender, mint checks MINTER_ROLE on msg.sender; both use msg.sender, not _msgSender.
- Ruled out: the owner (an EOA, nonce 173 at the block) withdraws the sale ETH with a 2,300-gas transfer to msg.sender; if the owner moved to real code that needs more gas to receive, withdraw would fail, but transferOwnership lets it hand the role to another address first. This is the owner's own migration, not the relayed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

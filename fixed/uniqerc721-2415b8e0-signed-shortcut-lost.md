---
id: uniqerc721-2415b8e0-signed-shortcut-lost
format: 2
title: UniqERC721 holders whose accounts take real code lose signed relays
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; direct transfers and approvals keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2415b8e02d23991424c521099cb0be8a44770f6c'
  name: UniqERC721
  code: verified
  code_url: https://etherscan.io/address/0x2415b8e02d23991424c521099cb0be8a44770f6c#code
  copies: 4
  family: 00133e0af9a182f6ecb5e2fd91ed56e8
  admin: '0x208429b9d0cb6eae9bedaa34aeee5d80524fb4ef'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to transfer and approve by direct call; the signed relay will
  refuse them.
evidence_level: source
checks:
- id: recover
  source: '0x2415b8e02d23991424c521099cb0be8a44770f6c'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify requires the named user to equal the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x2415b8e02d23991424c521099cb0be8a44770f6c'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 62
  has: address(this).call(
  says: after the check, the contract calls itself with the signed call data and the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0x2415b8e02d23991424c521099cb0be8a44770f6c'
  file: contracts/utils/common/meta-transactions/ContentMixin.sol
  line: 7
  has: if (msg.sender == address(this)) {
  says: a self-call takes the appended address as the sender, so the relayed function acts as the signer
  for:
  - evidence-1
  - what
- id: direct-approve
  source: '0x2415b8e02d23991424c521099cb0be8a44770f6c'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll also takes the holder's direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0x2415b8e02d23991424c521099cb0be8a44770f6c'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom also takes the owner's or an approved operator's direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x2415b8e02d23991424c521099cb0be8a44770f6c'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: supply
  call: '0x2415b8e02d23991424c521099cb0be8a44770f6c'
  fn: totalSupply()(uint256)
  args: []
  is: 1
  says: the number of tokens minted at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2415b8e0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UniqERC721: relayed calls run only when ecrecover returns the named user, and direct approvals
    and transfers stay open; one token is minted. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice;
    confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayed calls run only when ecrecover returns the user (recover, relay, sender); direct approve and transfer stay open (direct-approve, direct-transfer); one token minted (supply)"
  claims: "d025a50bf7caf8c6eb87c33a8cc3118abfe53135e5db582104159824fb661fbd"
related: []
---

## What happens

This NFT collection, with 1 token minted at the block, runs its functions for a user who signs with ECDSA, through a relayer. A holder whose account takes real code can no longer sign there; an EIP-7702 delegation keeps working, and direct calls stay open.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x2415b8e02d23991424c521099cb0be8a44770f6c#code) requires ecrecover to return the named user, then calls the contract as that user.
- [approve, setApprovalForAll and transferFrom](https://etherscan.io/address/0x2415b8e02d23991424c521099cb0be8a44770f6c#code) also take the holder's own direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 32-66) builds a MetaTransaction from the user's nonce, requires verify(), which rejects a zero user and compares userAddress with ecrecover of the EIP-712 hash (lines 88-104), bumps the nonce, then calls address(this) with the user's address appended (lines 60-62). msgSender (ContentMixin.sol, line 7) reads that appended address when the caller is the contract itself, and ERC721ClaimableV2 routes _msgSender to it, so the relayed function acts as the signer. ERC721 approve, setApprovalForAll and transferFrom use _msgSender, so a holder calling directly does the same act without a signature. The relay has no pause, window or cap: its only guards are the per-user nonce and the non-zero user. The administrator's functions (mintNFTTokens, setOwner, setAdministrator, recoverERC20) check msg.sender directly and cannot be relayed.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: verify has only ecrecover (lines 88-104), and the runtime code has no 0x1626ba7e selector.
- Ruled out: a rated issue: Solidity's ecrecover forwards all gas to the precompile, and the signature is checked in the same call that uses it, so nothing breaks with nobody migrating.
- Ruled out: a proxy or implementation: the address runs its own code with its own state; the other three addresses of its code family are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

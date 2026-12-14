---
id: boredaperacer-d633587a-signed-shortcut-lost
format: 2
title: Bored Ape Racers holders lose relayed calls once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for a holder whose account takes real code; the same calls stay open directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd633587a06e396d8bab8083bb70e0bda31911408'
  name: BoredApeRacer
  code: verified
  code_url: https://etherscan.io/address/0xd633587a06e396d8bab8083bb70e0bda31911408#code
  copies: 1
  upgradeable: 'no'
  admin: '0x56ad6ef4c7af77224ca5a94d7911aa2bcf7c5300'
value:
  usd: 72
  whose: operator
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell holders to call transfers and approvals directly, not through relayed signed calls, once their accounts
  take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd633587a06e396d8bab8083bb70e0bda31911408'
  file: NativeMetaTransaction.sol
  lines:
  - 99
  - 100
  has: ecrecover(
  says: verify() accepts the signature only if ecrecover returns the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xd633587a06e396d8bab8083bb70e0bda31911408'
  file: NativeMetaTransaction.sol
  line: 62
  has: address(this).call(
  says: after the signature check the contract calls itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0xd633587a06e396d8bab8083bb70e0bda31911408'
  file: ContentMixin.sol
  line: 7
  has: if (msg.sender == address(this)) {
  says: the appended user counts as the caller only on the self-call; otherwise the real caller counts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct
  source: '0xd633587a06e396d8bab8083bb70e0bda31911408'
  file: ERC721.sol
  line: 214
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the holder or an approved account calling directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xd633587a06e396d8bab8083bb70e0bda31911408'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 interface
  for:
  - what
- id: no-pause
  selector: '0xd633587a06e396d8bab8083bb70e0bda31911408'
  fn: paused()
  absent: true
  says: the code has no pause flag
  for:
  - what
- id: withdraw
  source: '0xd633587a06e396d8bab8083bb70e0bda31911408'
  file: BoredApeRacer.sol
  lines:
  - 60
  - 61
  has: payable(owner()).transfer(address(this).balance);
  says: the owner withdraws the contract's ETH, the sale proceeds
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd633587a06e396d8bab8083bb70e0bda31911408'
  is: '40000000000000000'
  says: the contract holds 0.04 ETH
  for:
  - whose
- id: owner
  call: '0xd633587a06e396d8bab8083bb70e0bda31911408'
  fn: owner()(address)
  is: '0x56aD6ef4C7af77224CA5a94d7911AA2bCf7C5300'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x56ad6ef4c7af77224ca5a94d7911aa2bcf7c5300'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x56ad6ef4c7af77224ca5a94d7911aa2bcf7c5300'
  is: 969
  says: the owner has sent 969 transactions
  for:
  - notes
- id: own-nfts
  call: '0xd633587a06e396d8bab8083bb70e0bda31911408'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd633587a06e396d8bab8083bb70e0bda31911408'
  is: '0'
  says: the contract holds none of its own NFTs
  for:
  - notes
- id: spam-1155
  call: '0xc832245dea72113f58c924bc9b77c2e04eeae257'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0xd633587a06e396d8bab8083bb70e0bda31911408'
  - '0'
  is: '1'
  says: the contract holds 1 unit of an unsolicited ERC-1155
  for:
  - notes
- id: no-1155-out
  selector: '0xd633587a06e396d8bab8083bb70e0bda31911408'
  fn: safeTransferFrom(address,address,uint256,uint256,bytes)
  absent: true
  says: the code has no ERC-1155 transfer, so it cannot move that token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d633587a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-19; relay live, direct twins, ETH is the operator''s.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires ecrecover == user (NativeMetaTransaction.sol:99-100), only nonce-guarded, no pause, so live; ContentMixin.sol:7 leaves direct calls open"
  claims: "6ad5014125a4c0584e80a161d2e75f59c442d02e2851a517892ace43a67f3953"
related: []
---

## What happens

This NFT collection runs its functions for a user whose ECDSA signature a relayer submits; nothing pauses this path, so it is live. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working, and transfers and approvals stay open by direct call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xd633587a06e396d8bab8083bb70e0bda31911408#code) requires that ecrecover returns the user named in the call, then calls the contract as that user.
- [transferFrom](https://etherscan.io/address/0xd633587a06e396d8bab8083bb70e0bda31911408#code) and the other token functions also accept the holder's own direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 34-68) builds a MetaTransaction with the user's nonce, requires verify(): the user is nonzero and equals ecrecover of the EIP-712 hash (lines 90-106); it bumps the nonce and calls address(this) with the function data plus the user's address appended. ContextMixin.msgSender (line 7) reads that appended address when msg.sender is the contract itself, else msg.sender; _msgSender is overridden to it, so ERC-721 transfers and approvals and onlyOwner treat the signer as the caller. No ERC-1271 branch. No value is forwarded, so buy() (which requires msg.value) cannot run through it. Every relayed act is also open by a direct call from the same account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent and verify() compares only the ecrecover result.
- Ruled out: a guard on the relayed path: no pause in the code (paused() absent); the only checks are the signature and the per-user nonce.
- Ruled out: a rated issue: the recovery forwards all gas (no fixed gas amount), no replays are recorded for this code, and nothing another party holds is checked later.
- Ruled out: holdings: 0.04 ETH (sale proceeds, which the owner, an account with no code and nonce 969, withdraws directly), none of its own NFTs (balanceOf 0), and 1 unit of an unsolicited ERC-1155 (0xc832...e257 id 0) that no function here can move; Etherscan lists no ERC-20 or ERC-721 received.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

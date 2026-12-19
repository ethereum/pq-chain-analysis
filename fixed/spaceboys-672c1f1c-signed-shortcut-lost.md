---
id: spaceboys-672c1f1c-signed-shortcut-lost
format: 2
title: SpaceBoys NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay stops for a holder with real code; the same acts stay open by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x672c1f1c978b8fd1e9ae18e25d0e55176824989c'
  name: SpaceBoys
  code: verified
  code_url: https://etherscan.io/address/0x672c1f1c978b8fd1e9ae18e25d0e55176824989c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7f8e4fd9acf59856ca2f4c94fc4dd46427ca9cc9'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 89
impact: liveness
action: Tell holders that a move to real code ends relayed calls for them, and that direct calls keep working.
evidence_level: source
checks:
- id: exec
  source: '0x672c1f1c978b8fd1e9ae18e25d0e55176824989c'
  file: SpaceBoys.sol
  lines:
  - 1624
  - 1658
  has: address(this).call(
  says: executeMetaTransaction verifies the user's signature and calls the contract as that user
  for:
  - evidence-1
  - what
  - whose
- id: verify
  source: '0x672c1f1c978b8fd1e9ae18e25d0e55176824989c'
  file: SpaceBoys.sol
  lines:
  - 1680
  - 1697
  has: ecrecover(
  says: the recovered address must equal the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x672c1f1c978b8fd1e9ae18e25d0e55176824989c'
  file: SpaceBoys.sol
  lines:
  - 743
  - 758
  has: sender = payable(msg.sender);
  says: a direct call acts as its caller
  for:
  - action
  - justification
  - what
- id: override
  source: '0x672c1f1c978b8fd1e9ae18e25d0e55176824989c'
  file: SpaceBoys.sol
  lines:
  - 1930
  - 1932
  has: return ContextMixin.msgSender();
  says: the contract's _msgSender is ContextMixin.msgSender, so every function that reads it is open by direct call
  for:
  - justification
  - what
- id: transfer
  source: '0x672c1f1c978b8fd1e9ae18e25d0e55176824989c'
  file: SpaceBoys.sol
  lines:
  - 1032
  - 1044
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for the holder named by _msgSender, so a relayed call moves the holder's own tokens
  for:
  - what
  - whose
- id: supply
  call: '0x672c1f1c978b8fd1e9ae18e25d0e55176824989c'
  fn: totalSupply()(uint256)
  is: '8888'
  says: 8,888 tokens are minted at the block
  for:
  - notes
- id: owner
  call: '0x672c1f1c978b8fd1e9ae18e25d0e55176824989c'
  fn: owner()(address)
  is: '0x7F8E4Fd9ACF59856cA2F4c94fC4DD46427ca9cc9'
  says: the owner is set at the block
  for:
  - notes
- id: owner-live
  nonce: '0x7f8e4fd9acf59856ca2f4c94fc4dd46427ca9cc9'
  min: 874
  says: the owner account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-672c1f1c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SpaceBoys (verified): executeMetaTransaction''s verify compares the named user only with ecrecover
    (lines 1680-1697), no ERC-1271; direct calls use the caller (lines 743-758, 1930-1932), so every relayed act
    stays open without a signature. The relayed path is live (no pause or window). PQ-19, INFORMATIONAL (re-rated
    from LOW), confirmed. Refuter agrees.'
- who: "reader-68"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (SpaceBoys.sol:1624-1658) needs ecrecover == userAddress (1680-1697); _msgSender is ContextMixin.msgSender (1930, 743-758), so direct calls do the same acts"
  claims: "ab5dd961f928530f285bba76f3b53d36821de088f5b86264361e581a54e97c4d"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: the relay verifies the user's ECDSA signature and every relayed act is also open to the holder's direct call"
  claims: "ab5dd961f928530f285bba76f3b53d36821de088f5b86264361e581a54e97c4d"
related: []
---

## What happens

This NFT contract runs a call, such as a transfer, on a holder's behalf when a relayer brings that holder's ECDSA signature. A holder whose account takes real code can no longer sign for it; an EIP-7702 delegation keeps working, and the holder can still call the contract directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x672c1f1c978b8fd1e9ae18e25d0e55176824989c#code) requires the recovered address to equal the named user, then calls the contract as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1624-1658) requires verify (lines 1680-1697): the ECDSA recovery of the EIP-712 hash of (nonce, from, functionSignature) must equal userAddress, which must be non-zero. It then increments the user's nonce and calls the contract itself with userAddress appended (line 1652). _msgSender (lines 1930-1932) uses ContextMixin.msgSender (lines 743-758), which reads the appended address when the caller is the contract itself and msg.sender otherwise. So every relayed function (transferFrom, safeTransferFrom, approve, setApprovalForAll) is also open to the holder's own direct call. The relay has no pause, flag or window: it is live at the block. All 8,888 tokens are minted at the block (totalSupply and _currentTokenId), so the relay serves transfers and approvals; the owner, an account that has sent transactions, can raise the supply cap with increaseMaxSupply (line 1933).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 1680-1697).
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin with all gas (line 1690).
- Ruled out: a path closed for good: executeMetaTransaction has no pause or window, and transfers of the 8,888 minted tokens go through it.
- Ruled out: a signature another party holds and acts on later: each signature is used once, at once, for the signer's own call (nonce incremented, line 1643).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

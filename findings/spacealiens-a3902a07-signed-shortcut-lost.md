---
id: spacealiens-a3902a07-signed-shortcut-lost
format: 2
title: SpaceAliens holders lose relayed calls if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed ECDSA path stops for such a holder; the same calls stay open by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3902a07efefd5502f8d792ea32130417f8f6541'
  name: SpaceAliens
  code: verified
  code_url: https://etherscan.io/address/0xa3902a07efefd5502f8d792ea32130417f8f6541#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7f8e4fd9acf59856ca2f4c94fc4dd46427ca9cc9'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Send transfers and approvals by calling the contract directly once your account takes real code; relayed
  signatures stop counting.
evidence_level: source
checks:
- id: ecrecover
  source: '0xa3902a07efefd5502f8d792ea32130417f8f6541'
  file: SpaceAliens.sol
  line: 1694
  has: ecrecover(
  says: the relayed call is accepted only when ecrecover returns the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: msgsender
  source: '0xa3902a07efefd5502f8d792ea32130417f8f6541'
  file: SpaceAliens.sol
  line: 748
  has: if (msg.sender == address(this)) {
  says: the self-call reads the signer appended to the calldata as the caller
  for:
  - justification
  - what
- id: xfer
  source: '0xa3902a07efefd5502f8d792ea32130417f8f6541'
  file: SpaceAliens.sol
  line: 1043
  has: _isApprovedOrOwner(_msgSender(), tokenId),
  says: transferFrom is public and acts for the caller, direct or relayed
  for:
  - action
  - justification
  - what
  - whose
- id: name
  call: '0xa3902a07efefd5502f8d792ea32130417f8f6541'
  fn: name()(string)
  args: []
  is: SpaceAliensNFT
  says: the collection is named SpaceAliensNFT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a3902a07, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SpaceAliens holders lose relayed calls if their account takes real code. A signed shortcut (permit,
    signed relay or vote) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19 INFORMATIONAL
    (a migration notice), was LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() (SpaceAliens.sol:1683-1700) is ecrecover-only with no ERC-1271; self-call reads appended signer (748); transferFrom/approve use _msgSender (1043) and stay public for direct calls."
  claims: "7bb10a03a1dcb134682ee1fb7e7b2d8e0502cd3cc427cc23accd48cc3bf38c6e"
related: []
---

## What happens

SpaceAliensNFT lets a relayer run an NFT holder's call if the holder signed it with ECDSA. A holder whose account takes real code stops being recognised on that path. Direct calls from the holder still work, and an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xa3902a07efefd5502f8d792ea32130417f8f6541#code) accepts the call only if ecrecover returns the named user.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1628-1660) builds a MetaTransaction for userAddress and requires verify(), which compares ecrecover of the typed hash with userAddress (lines 1694-1699). It then self-calls with userAddress appended; ContextMixin.msgSender (line 748) reads that address as the caller, so transferFrom, approve and the mint functions act for the signer. The same functions are public and use msg.sender when called directly, so a holder with real code can call them itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: verify has none (lines 1683-1700).
- Ruled out: Fixed gas: the recovery is the plain ecrecover opcode call with no gas amount.
- Ruled out: Claims: the mint window ended in 2021 (Enddate read at the block), but the owner, a live EOA, can reopen it with set_dates; not described as closed for good.
- Ruled out: Funds: the contract's ETH balance is 0 at the block; token balances were not read, so the card makes no claim on what it holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

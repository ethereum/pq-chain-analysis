---
id: seekersrelicdayzero-c89e4463-signed-shortcut-lost
format: 2
title: Seekers relic holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path breaks, for holders who move to real code; direct transfers and approvals still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc89e446323803c3011e4574ffbf12d9940453e40'
  name: SeekersRelicDayZero
  code: verified
  code_url: https://etherscan.io/address/0xc89e446323803c3011e4574ffbf12d9940453e40#code
  copies: 1
  upgradeable: 'no'
  admin: '0x906af7bd8a78f9041df5f0cf4e265d575bcdd113'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell relic holders that once their accounts take real code they must transfer and approve by direct call,
  not by relay.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc89e446323803c3011e4574ffbf12d9940453e40'
  file: SeekersRelicDayZero.sol
  lines:
  - 1066
  - 1067
  has: ecrecover(
  says: verify() accepts only when ecrecover returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xc89e446323803c3011e4574ffbf12d9940453e40'
  file: SeekersRelicDayZero.sol
  lines:
  - 1029
  - 1030
  has: abi.encodePacked(functionSignature, userAddress)
  says: the signed call is run on the contract with the user's address appended
  for:
  - action
  - evidence-1
  - justification
  - what
- id: open
  source: '0xc89e446323803c3011e4574ffbf12d9940453e40'
  file: SeekersRelicDayZero.sol
  lines:
  - 1001
  - 1007
  has: public payable returns (bytes memory) {
  says: executeMetaTransaction carries no pause or other modifier
  for:
  - what
- id: direct
  source: '0xc89e446323803c3011e4574ffbf12d9940453e40'
  file: SeekersRelicDayZero.sol
  lines:
  - 1500
  - 1506
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom can be called directly by the holder or an approved account
  for:
  - action
  - justification
  - what
- id: msgsender
  source: '0xc89e446323803c3011e4574ffbf12d9940453e40'
  file: SeekersRelicDayZero.sol
  line: 1093
  has: if (msg.sender == address(this)) {
  says: the appended user is read only for calls from the contract itself; direct callers act as msg.sender
  for:
  - notes
- id: supply
  call: '0xc89e446323803c3011e4574ffbf12d9940453e40'
  fn: totalSupply()(uint256)
  is: '1000'
  says: all 1,000 relics are minted
  for:
  - what
- id: paused
  call: '0xc89e446323803c3011e4574ffbf12d9940453e40'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
- id: burnflag
  call: '0xc89e446323803c3011e4574ffbf12d9940453e40'
  fn: burnToFlowActive()(bool)
  is: 'false'
  says: burn-to-Flow is switched off at the block
  for:
  - notes
- id: no1271
  selector: '0xc89e446323803c3011e4574ffbf12d9940453e40'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract asks no signer through ERC-1271
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc89e446323803c3011e4574ffbf12d9940453e40'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: ownrelics
  call: '0xc89e446323803c3011e4574ffbf12d9940453e40'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc89e446323803c3011e4574ffbf12d9940453e40'
  is: '0'
  says: the contract holds none of its own relics
  for:
  - notes
- id: owner-eoa
  code: '0x906af7bd8a78f9041df5f0cf4e265d575bcdd113'
  is: empty
  says: the owner is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c89e4463, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Seekers Relic Day Zero NFT: executeMetaTransaction checks only ECDSA, no ERC-1271; a holder whose
    account takes real code loses the relayed path and keeps direct transfer and approve. INFORMATIONAL PQ-19; live
    (no modifier or pause; all 1,000 minted; burn-to-Flow off, owner key can switch it on). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() compares the named user with ecrecover (lines 1066-1067); transferFrom/approve stay open by direct call; path live: no modifier, transfer hook empty, paused() false"
  claims: "d1f1e64b2e2dd3347fc7c34b98738d5e5d5a030e3bf761cfc5fdf2d960399be1"
related: []
---

## What happens

All 1,000 Seekers Day Zero relics are minted. A holder can transfer or approve them by a relayed call signed with ECDSA; that path has no pause or switch. A holder whose account takes real code loses it; a direct call still works, and an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xc89e446323803c3011e4574ffbf12d9940453e40#code) runs a call as the named user only if ecrecover returns that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1001-1035) builds a MetaTransaction from the user's nonce, requires verify() (lines 1057-1074), which compares the named user with ecrecover over the EIP-712 hash, then calls address(this) with the user appended. _msgSender (line 1892) returns ContextMixin.msgSender, which reads that appended address when the caller is the contract itself, so transferFrom, safeTransferFrom, approve and setApprovalForAll act for the user. The same functions called directly use msg.sender. executeMetaTransaction has no whenNotPaused or other modifier. At the block: paused() false, publicMintActive true but all 1,000 relics minted (totalSupply 1000, cap MAX_RELICS 1000), burnToFlowActive false (owner can switch it on; owner is an EOA 0x906a...d113 with nonce 64).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code has no isValidSignature selector, and verify() only compares ecrecover's result.
- Ruled out: a rated issue: no fixed gas to the precompile (plain ecrecover), no replay listed for this code, and no other party holds a signature that the contract checks later.
- Ruled out: holdings: no ETH at the block, none of its own relics, and Etherscan's token lists for the address show no transfer in; the owner's withdraw() moves only ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

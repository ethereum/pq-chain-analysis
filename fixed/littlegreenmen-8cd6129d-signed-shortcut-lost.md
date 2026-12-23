---
id: littlegreenmen-8cd6129d-signed-shortcut-lost
format: 2
title: Little Green Men NFT relayed signed calls stop for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path is lost; holders and the owner can still act by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8cd6129dc26c8c2b45b6436ef97ac19920a148ca'
  name: LittleGreenMen
  code: verified
  code_url: https://etherscan.io/address/0x8cd6129dc26c8c2b45b6436ef97ac19920a148ca#code
  copies: 1
  upgradeable: 'no'
  admin: '0x37c2349eb90d5e702dba7480b11cf9f944ac164f'
value:
  usd: 27
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to transfer and approve by direct call; relayed signed calls
  stop working for them.
evidence_level: source
checks:
- id: recover
  source: '0x8cd6129dc26c8c2b45b6436ef97ac19920a148ca'
  file: LittleGreenMen.sol
  lines:
  - 450
  - 459
  has: ecrecover(
  says: verify() requires the named user to equal the address ecrecover returns, with no other way to check a signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay-call
  source: '0x8cd6129dc26c8c2b45b6436ef97ac19920a148ca'
  file: LittleGreenMen.sol
  lines:
  - 414
  - 417
  has: address(this).call(
  says: after the signature passes, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: direct-sender
  source: '0x8cd6129dc26c8c2b45b6436ef97ac19920a148ca'
  file: LittleGreenMen.sol
  lines:
  - 107
  - 118
  has: sender = payable(msg.sender);
  says: outside a relayed call the user is the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x8cd6129dc26c8c2b45b6436ef97ac19920a148ca'
  file: LittleGreenMen.sol
  line: 1322
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the token's owner or an approved account as the sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approval-all
  source: '0x8cd6129dc26c8c2b45b6436ef97ac19920a148ca'
  file: LittleGreenMen.sol
  line: 1303
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll sets approval for the sender, direct or relayed
  for:
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x8cd6129dc26c8c2b45b6436ef97ac19920a148ca'
  fn: totalSupply()(uint256)
  args: []
  is: '25'
  says: 25 tokens are minted at the block
  for:
  - what
- id: withdraw
  source: '0x8cd6129dc26c8c2b45b6436ef97ac19920a148ca'
  file: LittleGreenMen.sol
  lines:
  - 1706
  - 1707
  has: 'payable(0x37c2349eB90D5E702dBA7480B11Cf9f944ac164F).call{value: address(this).balance}'
  says: the ETH the contract holds is mint proceeds that withdraw pays to the owner's address
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8cd6129dc26c8c2b45b6436ef97ac19920a148ca'
  is: '15000000000000000'
  says: the contract holds 0.015 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8cd6129d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LittleGreenMen: executeMetaTransaction verifies the user with raw ecrecover, no ERC-1271; transfers,
    approvals and owner functions stay open by direct call. LOW to INFORMATIONAL signed-shortcut notice (PQ-19);
    the relayed path is live. Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires ecrecover == user (recover, relay-call); direct transferFrom and setApprovalForAll use msg.sender (direct-sender, transfer, approval-all)"
  claims: "af6781773e956a562acd32aee4b86f8d6f450bac418a41fd477dc233918f27ca"
related: []
---

## What happens

This NFT collection, with 25 tokens minted, runs a relayed call for a user who signs it with ECDSA. Once a user's account takes real code its signature stops counting; an EIP-7702 delegation keeps working, and transfers and approvals stay open by direct call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x8cd6129dc26c8c2b45b6436ef97ac19920a148ca#code) runs a call only if ecrecover returns the named user; there is no ERC-1271 path.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0x8cd6129dc26c8c2b45b6436ef97ac19920a148ca#code) take the direct caller as the user when it is not a relayed call.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 387-421) builds a MetaTransaction from the user's nonce, address and call data, requires verify() (lines 443-460), which compares the named user with a raw ecrecover of the EIP-712 hash (lines 452-453), bumps the nonce and calls the contract itself with the user's address appended (line 415). _msgSender (line 1745) returns ContextMixin.msgSender, which reads the appended address only when msg.sender is the contract itself (line 107) and otherwise returns msg.sender (line 118). So approve, setApprovalForAll, transferFrom, safeTransferFrom and the owner-only setters (Ownable line 648) work the same by direct call. mint uses msg.sender, not _msgSender, so a relayed mint is no shortcut. The path has no pause or other guard: paused (false at the block) gates only mint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first branch: verify() is the project's own NativeMetaTransaction with a raw ecrecover (lines 443-460), no signature library (not OpenZeppelin ECDSA or SignatureChecker, not Solady), and no isValidSignature call.
- Ruled out: a dormant or closed path: executeMetaTransaction has no guard but the signature and the nonce; 25 tokens exist at the block, so holders can use it.
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas, not a fixed gas amount; no replay is listed for this code, and no signature is held and checked later by another party.
- Ruled out: an upgrade path: no proxy (the tool reads upgradeable no); the owner 0x37c2349e...164f is an account without code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

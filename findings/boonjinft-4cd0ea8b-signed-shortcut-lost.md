---
id: boonjinft-4cd0ea8b-signed-shortcut-lost
format: 2
title: Boonji NFT holders with real code lose relayed signed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path stops for holders whose accounts take real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4cd0ea8b1bdb5ab9249d96ccf3d8a0d3ada2bc76'
  name: BoonjiNft
  code: verified
  code_url: https://etherscan.io/address/0x4cd0ea8b1bdb5ab9249d96ccf3d8a0d3ada2bc76#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbc7ec3336e50894128aeaa42ad87bd3f2ecf1803'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 209
impact: liveness
action: Tell holders to transfer and approve by direct call once their accounts take real code; relayed signed calls
  stop then.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4cd0ea8b1bdb5ab9249d96ccf3d8a0d3ada2bc76'
  file: BoonjiNft.sol
  lines:
  - 1508
  - 1510
  has: ecrecover(
  says: verify() accepts the meta-transaction only if ECDSA recovers the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x4cd0ea8b1bdb5ab9249d96ccf3d8a0d3ada2bc76'
  file: BoonjiNft.sol
  lines:
  - 1472
  - 1473
  has: abi.encodePacked(functionSignature, userAddress)
  says: executeMetaTransaction calls the contract itself with the signing user's address appended
  for:
  - evidence-1
  - what
- id: sel
  selector: '0x4cd0ea8b1bdb5ab9249d96ccf3d8a0d3ada2bc76'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the relayed-call entry point
  for:
  - evidence-1
- id: direct
  source: '0x4cd0ea8b1bdb5ab9249d96ccf3d8a0d3ada2bc76'
  file: BoonjiNft.sol
  line: 1104
  has: if (msg.sender == address(this)) {
  says: the appended user is read only for calls from the contract itself; any other call acts for msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x4cd0ea8b1bdb5ab9249d96ccf3d8a0d3ada2bc76'
  file: BoonjiNft.sol
  line: 563
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the token's owner or an approved caller move it
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve
  source: '0x4cd0ea8b1bdb5ab9249d96ccf3d8a0d3ada2bc76'
  file: BoonjiNft.sol
  line: 547
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll records the caller's approval
  for:
  - action
  - evidence-2
  - what
- id: supply
  call: '0x4cd0ea8b1bdb5ab9249d96ccf3d8a0d3ada2bc76'
  fn: totalSupply()(uint256)
  is: '11111'
  says: 11,111 tokens exist and belong to their holders
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4cd0ea8b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BoonjiNft (verified): executeMetaTransaction lets a relayer act for a holder with the holder''s
    ECDSA signature, no ERC-1271; direct transfer and approve stay open. PQ-19, INFORMATIONAL (re-rated from LOW),
    confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() requires signer == ecrecover with no ERC-1271 (BoonjiNft.sol:1503-1516); msgSender falls back to msg.sender (1104), so transfer and approval stay open by direct call"
  claims: "fd98252a10caee1c845700e63d1366c70d1df0750c4e7eb3b0b0b723073afe07"
related: []
---

## What happens

This NFT collection lets a relayer act for a holder with the holder's ECDSA signature. A holder whose account takes real code can no longer sign such calls; an EIP-7702 delegation keeps working. The holder still transfers and approves by calling the contract directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x4cd0ea8b1bdb5ab9249d96ccf3d8a0d3ada2bc76#code) runs a call for the named user only if ECDSA recovers that user from the signature.
- [transferFrom and setApprovalForAll](https://etherscan.io/address/0x4cd0ea8b1bdb5ab9249d96ccf3d8a0d3ada2bc76#code) act for the direct caller when it is not the contract itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1444-1477) builds a MetaTransaction from the user's nonce, checks verify(), which requires userAddress == ecrecover of the EIP-712 hash (lines 1503-1516), bumps the nonce and calls the contract itself with the user's address appended. _msgSender (line 1576) reads that appended address when msg.sender is the contract (line 1104) and msg.sender otherwise. transferFrom, safeTransferFrom, approve and setApprovalForAll authorise _msgSender, so every relayed act is also open to the holder's direct call. ecrecover is called through Solidity with all remaining gas, so no fixed gas amount breaks under the change by itself. Minting is complete at the block (currentTokenId equals lastTokenId, 11,111), and mint needs an operator's direct call, not a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify() has none (lines 1503-1516), so the signed path is lost for them.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover with all gas, so nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and acts on later: the signed call runs at once and its nonce is consumed (lines 1462-1463).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

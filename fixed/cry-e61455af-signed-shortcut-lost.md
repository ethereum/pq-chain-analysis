---
id: cry-e61455af-signed-shortcut-lost
format: 2
title: CRY NFT holders whose accounts take real code lose relayed signed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed call stops for a holder with real code; transfers and approvals stay open
  by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe61455af99765fd42d3e0f636ee55d35a4761449'
  name: CRY
  code: verified
  code_url: https://etherscan.io/address/0xe61455af99765fd42d3e0f636ee55d35a4761449#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa27821db57018f76a841fa6d4dc7cfab586d8198'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: 'Holders: send transfers and approvals directly, not as relayed signed calls, once your account takes real
  code.'
evidence_level: source
checks:
- id: exec
  source: '0xe61455af99765fd42d3e0f636ee55d35a4761449'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 33
  - 50
  has: function executeMetaTransaction(
  says: executeMetaTransaction is public, with no pause, flag or window before the signature check
  for:
  - what
- id: ecdsa
  source: '0xe61455af99765fd42d3e0f636ee55d35a4761449'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify requires ecrecover to return the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xe61455af99765fd42d3e0f636ee55d35a4761449'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: the signed call runs on the contract with the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0xe61455af99765fd42d3e0f636ee55d35a4761449'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: msg.sender == address(this)
  says: a self-call takes the appended user as the sender
  for:
  - evidence-1
- id: direct-transfer
  source: '0xe61455af99765fd42d3e0f636ee55d35a4761449'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 153
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the holder's own direct call
  for:
  - action
  - justification
  - what
- id: direct-approve
  source: '0xe61455af99765fd42d3e0f636ee55d35a4761449'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 137
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll accepts the holder's own direct call
  for:
  - justification
  - what
- id: no1271
  selector: '0xe61455af99765fd42d3e0f636ee55d35a4761449'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: metatx-sel
  selector: '0xe61455af99765fd42d3e0f636ee55d35a4761449'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: executeMetaTransaction is in the deployed code
  for:
  - notes
- id: supply
  call: '0xe61455af99765fd42d3e0f636ee55d35a4761449'
  fn: totalSupply()(uint256)
  args: []
  is: '2375'
  says: 2,375 tokens exist at the block
  for:
  - notes
- id: owner-contract
  code: '0xa27821db57018f76a841fa6d4dc7cfab586d8198'
  is: contract
  says: the owner is a contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e61455af, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CRY NFT: executeMetaTransaction checks only ECDSA, no ERC-1271 or code-size branch; a holder whose
    account takes real code loses the relayed call and keeps direct transferFrom and setApprovalForAll. INFORMATIONAL
    PQ-19; live (no pause, flag, window or setter). Refuter agreed. After verify_card I added a check that the owner
    is a contract.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (NativeMetaTransaction.sol 33-67) has no guard and verify needs ecrecover to equal the user, no 1271; approve, setApprovalForAll, transferFrom take direct _msgSender"
  claims: "9296ea7f925be92de12e80ba34af1193d0e78973c292c8977c51c7bdf3cde0a5"
related: []
---

## What happens

This NFT lets anyone relay a holder's call signed with ECDSA; the path is live, with no pause or window. A holder whose account takes real code can no longer sign such calls; an EIP-7702 delegation keeps working. Direct transfers and approvals still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xe61455af99765fd42d3e0f636ee55d35a4761449#code) accepts a call only if ecrecover returns the named user, then runs it as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds the EIP-712 hash of nonce, user and call data, and verify (lines 89-105) requires ecrecover to return the named user. It then calls the contract itself with the user's address appended (line 61); ContextMixin.msgSender (ContentMixin.sol line 11) reads that address as the sender, so transferFrom, approve and setApprovalForAll act for the user. No pause, flag or window guards executeMetaTransaction. The same functions check _msgSender, which is msg.sender on a direct call (ERC721.sol lines 115, 137, 153), so the holder keeps every act by calling directly. The owner is a contract (0xa278...8198) and is reached only through onlyOwner functions (mintTo, transferOwnership); nothing it does changes the signed path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with real code: verify has none (lines 89-105) and the runtime code holds no isValidSignature selector 0x1626ba7e.
- Ruled out: A rated issue: the recovery forwards all gas (a plain ecrecover call), and nobody else holds a signature that the contract checks later; a relayed call is executed at once.
- Ruled out: Not an implementation behind a proxy: the address runs its own verified code with 2,375 tokens minted at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

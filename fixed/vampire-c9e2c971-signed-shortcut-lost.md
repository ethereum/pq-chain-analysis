---
id: vampire-c9e2c971-signed-shortcut-lost
format: 2
title: 0xVampire holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed relay path, and only by moving its account to real code; the direct
  calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9e2c9718ff7d3129b9ac12168195507e4275cea'
  name: Vampire
  code: verified
  code_url: https://etherscan.io/address/0xc9e2c9718ff7d3129b9ac12168195507e4275cea#code
  copies: 1
  upgradeable: 'no'
  admin: '0x56c179a9bd025166e106609f778c423d83febeee'
value:
  usd: 1083
  basis: held
activity:
  txs_90d: 87
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; direct transferFrom, approve and
  setApprovalForAll keep working.
evidence_level: source
checks:
- id: name
  call: '0xc9e2c9718ff7d3129b9ac12168195507e4275cea'
  fn: name()(string)
  is: 0xVampire
  says: the deployed contract is the 0xVampire token the source describes
  for:
  - notes
- id: exec-fn
  selector: '0xc9e2c9718ff7d3129b9ac12168195507e4275cea'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the relay function
  for:
  - what
- id: ecrecover
  source: '0xc9e2c9718ff7d3129b9ac12168195507e4275cea'
  file: contracts/NativeMetaTransaction.sol
  lines:
  - 99
  - 100
  has: ecrecover(
  says: the relayed call is accepted only when ecrecover returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc9e2c9718ff7d3129b9ac12168195507e4275cea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc9e2c9718ff7d3129b9ac12168195507e4275cea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: direct-transfer
  source: '0xc9e2c9718ff7d3129b9ac12168195507e4275cea'
  file: contracts/ERC721.sol
  lines:
  - 213
  - 215
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom needs only that the caller owns the token or is approved
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer-fn
  selector: '0xc9e2c9718ff7d3129b9ac12168195507e4275cea'
  fn: transferFrom(address,address,uint256)
  says: the deployed code has transferFrom
  for:
  - evidence-2
- id: direct-approve
  source: '0xc9e2c9718ff7d3129b9ac12168195507e4275cea'
  file: contracts/ERC721.sol
  lines:
  - 151
  - 153
  has: _msgSender() == owner
  says: approve needs only that the caller owns the token
  for:
  - action
  - justification
  - what
- id: direct-all
  source: '0xc9e2c9718ff7d3129b9ac12168195507e4275cea'
  file: contracts/ERC721.sol
  lines:
  - 185
  - 187
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for the caller with no signature
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9e2c971, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0xVampire holders whose accounts take real code lose relayed calls. The 0xVampire NFT lets a holder
    act through a relayed ECDSA-signed call (executeMetaTransaction) or by calling the token functions directly.
    A holder whose account takes real code can no longer use the signed path; an EIP-7702 delegation keeps working.
    Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NativeMetaTransaction.sol:99-100 requires ecrecover == user, no ERC-1271, and direct transferFrom/approve/setApprovalForAll exist in ERC721.sol; checks pass, no duplicate."
  claims: "9555576a323456e3a5e37e1ecce1f7bb18fa3ab79f5963068d838bedeaea83fd"
related: []
---

## What happens

The 0xVampire NFT lets a holder act through a relayed ECDSA-signed call (executeMetaTransaction) or by calling the token functions directly. A holder whose account takes real code can no longer use the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0xc9e2c9718ff7d3129b9ac12168195507e4275cea#code) recovers the signer with ecrecover and requires it to equal the named user; the code never asks the user's account.
- [transferFrom](https://etherscan.io/address/0xc9e2c9718ff7d3129b9ac12168195507e4275cea#code) accepts the caller as owner or approved, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, line 34) takes the user's address and a signature, verify (lines 90-106) requires ecrecover(...) to equal that address, then the contract calls itself with the user's address appended to the calldata. ContextMixin.msgSender (ContentMixin.sol, line 7) takes the user from the end of the calldata when the caller is the contract itself, and Vampire._msgSender (Vampire.sol, line 284) uses it, so the ERC-721 functions (transferFrom, approve, setApprovalForAll) act for that user. Each of them is also open to the user's own call with msg.sender. Under EIP-8151 the recovery returns nothing for an account with real code, so the signed path refuses it; a delegated account still recovers. Neither isValidSignature selector is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for users with code: verify (lines 90-106) has none, and neither isValidSignature selector is in the deployed code.
- Ruled out: a fixed-gas recovery: ecrecover is a plain Solidity call with no gas amount set, so no fixed-gas card applies.
- Ruled out: an act that only the signed path allows: setName and setStory test msg.sender directly, so they cannot be relayed at all; everything the relay can reach also works by a direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

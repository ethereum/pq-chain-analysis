---
id: kingdum-3d2dfa77-signed-shortcut-lost
format: 2
title: Kingdum NFT relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed call is lost for an account with real code; the holder can still call directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d2dfa778267e7d7f9f9e93a9c0ba3f1b1b51bd9'
  name: Kingdum
  code: verified
  code_url: https://etherscan.io/address/0x3d2dfa778267e7d7f9f9e93a9c0ba3f1b1b51bd9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf5dfaab9718195d7f829571966681ff24de65e53'
value:
  usd: 119
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Send transfers and approvals directly from the account once it holds real code; relayed calls stop.
evidence_level: source
checks:
- id: verify
  source: '0x3d2dfa778267e7d7f9f9e93a9c0ba3f1b1b51bd9'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: ecrecover(
  says: the recovered address must equal the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: self
  source: '0x3d2dfa778267e7d7f9f9e93a9c0ba3f1b1b51bd9'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on this contract with the user appended
  for:
  - justification
  - what
- id: sender
  source: '0x3d2dfa778267e7d7f9f9e93a9c0ba3f1b1b51bd9'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: a direct caller is the sender
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0x3d2dfa778267e7d7f9f9e93a9c0ba3f1b1b51bd9'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transfers check the caller, direct or relayed
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d2dfa77-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: executeMetaTransaction (NativeMetaTransaction.sol 33-67) checks that ecrecover over the EIP-712
    hash equals userAddress (lines 96-104), then calls this contract with userAddress appended. _msgSender (ContentMixin.sol
    11-23) reads that appended address when the caller is the contract itself, else msg.sender. ERC721 transfers
    and approvals check _msgSender, so a holder calling directly does the same act. INFORMATIONAL PQ-19 (was LOW),
    as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a source check that passes (ecrecover must equal userAddress; _msgSender is msg.sender on a direct call; ERC721 transfers check _msgSender). The card fits PQ-19 as an INFORMATIONAL migration notice with impact liveness, and its action is correct."
  claims: "9a8b755c266e9dbcacc98572616139f30f69cc8539435fb443ffda59a0c8c278"
related: []
---

## What happens

This NFT runs a relayed call for a user named in the call when that user's ECDSA signature recovers to it. A holder whose account takes real code loses the relayed call; an EIP-7702 delegation keeps working, and the same transfer or approval stays open by a direct call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x3d2dfa778267e7d7f9f9e93a9c0ba3f1b1b51bd9#code) requires the user named in the call to equal the address ecrecover returns.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) checks that ecrecover over the EIP-712 hash equals userAddress (lines 96-104), then calls this contract with userAddress appended. _msgSender (ContentMixin.sol 11-23) reads that appended address when the caller is the contract itself, else msg.sender. ERC721 transfers and approvals check _msgSender, so a holder calling directly does the same act.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the verified source has no isValidSignature; verify compares the ecrecover result only (lines 96-104).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

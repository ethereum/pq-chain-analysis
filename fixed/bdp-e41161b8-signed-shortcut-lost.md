---
id: bdp-e41161b8-signed-shortcut-lost
format: 2
title: Baby Duck Pond holders with real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for a holder whose account takes real code; the same calls stay open directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe41161b8692a2f8aeda6b85d5b92ec6f5724ced7'
  name: BDP
  code: verified
  code_url: https://etherscan.io/address/0xe41161b8692a2f8aeda6b85d5b92ec6f5724ced7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf5d610a5c1d02c6b3e9f9a7f758265a38f537d72'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to call transfers and approvals directly, not by signed relay, once their accounts take real
  code.
evidence_level: source
checks:
- id: entry
  selector: '0xe41161b8692a2f8aeda6b85d5b92ec6f5724ced7'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relay entry point is in the runtime code
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe41161b8692a2f8aeda6b85d5b92ec6f5724ced7'
  file: C/baby/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify requires the named user to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: relay-sender
  source: '0xe41161b8692a2f8aeda6b85d5b92ec6f5724ced7'
  file: C/baby/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on the contract with the user's address appended as sender
  for:
  - justification
  - what
- id: direct-sender
  source: '0xe41161b8692a2f8aeda6b85d5b92ec6f5724ced7'
  file: C/baby/contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: outside a relayed call, the sender is the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-direct
  source: '0xe41161b8692a2f8aeda6b85d5b92ec6f5724ced7'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 153
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: a holder moves its own tokens by calling transferFrom directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0xe41161b8692a2f8aeda6b85d5b92ec6f5724ced7'
  fn: totalSupply()(uint256)
  is: '2664'
  says: 2,664 tokens exist at the block, held by users
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0xe41161b8692a2f8aeda6b85d5b92ec6f5724ced7'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xe41161b8692a2f8aeda6b85d5b92ec6f5724ced7'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e41161b8, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19): Baby Duck Pond (verified) accepts relayed meta-transactions
    only on a plain ecrecover match with the named user, with no ERC-1271 path; holders still transfer and approve
    directly. 2,664 tokens; the owner is a minting contract. Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "4f5be0af60a02ce8ff9a0b448549973e61b2544ea7fdd3c9cbb139096b5965ba"
related: []
---

## What happens

This Baby Duck Pond NFT contract, with 2,664 tokens, runs a call a user signed with ECDSA, relayed by anyone, as if that user sent it. A user whose account takes real code can no longer sign such calls; an EIP-7702 delegation keeps working, and the user can still call every function directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xe41161b8692a2f8aeda6b85d5b92ec6f5724ced7#code) requires the named user to equal the address ecrecover returns, with no ERC-1271 path.
- In the [verified source](https://etherscan.io/address/0xe41161b8692a2f8aeda6b85d5b92ec6f5724ced7#code), a direct call counts its caller as the sender, so transfers need no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds the user's meta-transaction with its nonce, requires verify() to pass, bumps the nonce and calls the contract itself with the user's address appended (line 62). verify (lines 89-105) requires the named user to be non-zero and equal to ecrecover of the EIP-712 hash (lines 98-99). ERC721Tradable overrides _msgSender with ContextMixin.msgSender, which reads the appended address only when the caller is the contract itself; otherwise it returns msg.sender (ContentMixin.sol line 22). So transferFrom, safeTransferFrom, approve and setApprovalForAll (ERC721.sol, lines 115, 137, 153, 169) are also open by direct call. At block 26,438,999 totalSupply is 2,664. The owner, who alone can mintTo, is the Baby Duck Incubator factory contract 0xf5d6...7d72, itself owned by 0xfc20...c813, which also holds code; the owner path is a direct call and is not affected by the change.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: neither 1626ba7e nor its shifted form 0b135d3f is in the runtime code.
- Ruled out: a rated issue: the recovery is Solidity's ecrecover with all gas forwarded, no fixed gas amount; the dossier lists no replays or traced recoveries for this address.
- Ruled out: a signature another party holds and acts on later: each meta-transaction is executed in the same call it is checked, with a nonce.
- Ruled out: the copy 0xbca2991b (Baby Duck Pond) runs the same code; this card covers 0xe41161b8 alone, with its own owner and supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

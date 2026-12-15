---
id: hashgaragespecials-c89821c7-signed-shortcut-lost
format: 2
title: HashGarageSpecials gasless relay stops for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the gasless relay, and only by moving the account to real code; direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74'
  name: HashGarageSpecials
  project: hashgarage
  code: verified
  code_url: https://etherscan.io/address/0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9d1ef1a88518413ed54a8202cd2ff898529a6a32'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that the gasless relay stops once their account takes real code; direct transfer and approval
  calls keep working.
evidence_level: source
checks:
- id: relay-open
  source: '0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74'
  file: NativeMetaTransaction.sol
  lines:
  - 33
  - 39
  has: public payable
  says: 'the relay entry has no access limit: any sender may submit a user''s signed call'
  for:
  - what
- id: named-user
  source: '0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74'
  file: NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress
  says: the signature is checked against the user named in the relayed call
  for:
  - what
- id: recover
  source: '0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74'
  file: NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the relay recovers the signature with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74'
  file: NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: signer ==
  says: the recovered address must equal that named user, or the relay reverts
  for:
  - evidence-1
  - justification
  - what
- id: relay-run
  call: '0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74'
  data: '0x0c53c51c00000000000000000000000009b851d8a3a73035a70eb24803fafa7b857bfb9b00000000000000000000000000000000000000000000000000000000000000a0a07ab18736a61ba8eceb2b65408a900937e35e62c73b0378290c7c6a33acde414cd8ba0ae3bc820eca8cec9e3438e538d2fe83b7c12f6971568b25205e2edf3c000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000242d0335ab00000000000000000000000009b851d8a3a73035a70eb24803fafa7b857bfb9b00000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001'
  says: a simulated relay call at the block accepted a fresh key's signature for the user named in it and ran that
    user's read as the user
  for:
  - notes
- id: inner-call
  source: '0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74'
  file: NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the relay reruns the signed call with the user's address appended, so the call runs as that user
  for:
  - what
- id: direct-fallback
  source: '0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74'
  file: ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: a direct call's sender is the caller itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-caller
  source: '0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74'
  file: ERC721.sol
  line: 153
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks the caller through the same sender rule, so a holder can transfer directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so a user's account is never asked
  for:
  - what
- id: supply
  call: '0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74'
  fn: totalSupply()(uint256)
  is: 101
  says: the collection has 101 tokens at this block, so it is a live collection
  for:
  - notes
- id: uri-team
  source: '0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74'
  file: HashGarageSpecials.sol
  line: 17
  has: hashgarage.com
  says: the token metadata points at hashgarage.com, the team's own domain
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c89821c7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — relay proven open with a fresh key''s real EIP-712 signature at
    the block, mismatched recovery reverts, no ERC-1271 or second recovery in the 8,842 bytes; direct transferFrom
    needs no signature; project hashgarage from the baseTokenURI line.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 11 checks re-ran clean at the block: the relay-run proves the signed path is open and signature-gated today with a fixed, re-runnable signature, the mismatch revert is shown, no ERC-1271 selector or second recovery exists in the 8,842 bytes, and direct transferFrom works without a signature; the project claim carries the baseTokenURI check."
  claims: "d966d2fd679492ff21e1d00f7821d7065ea9f53562d7994942ff3535386b0ea5"
related: []
---

## What happens

Anyone can relay a holder's transfer or approval: the holder signs once, and the contract runs the call only when the signature recovers the holder. A holder whose account takes real code loses the relay; an EIP-7702 delegation still recovers, and direct transfers and approvals need no signature.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74#code) recovers the signature and requires the recovered address to be the user named in the call.
- [transferFrom](https://etherscan.io/address/0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74#code) and [setApprovalForAll](https://etherscan.io/address/0xc89821c78be73ec1461f197e3cdcdb52a7e6bf74#code) take the caller's own address: the holder can act directly with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) lets anyone submit a call on behalf of a user: it takes the user's address, the call and an ECDSA signature, and verify() (lines 89-105) requires the signature to recover exactly the user named in the call, over the EIP-712 hash of that user's nonce, address and call with the domain separator fixed in the constructor (name HashGarageSpecials, version 1, this contract, chain 1; the stored separator read at the block is 0x91133188efb41eb44f0f2327eb1a32a018ec66f6ece1dfcf7ada398f8472a252). It then increments the user's nonce and calls itself with the user's address appended to the calldata; ContextMixin.msgSender() (ContentMixin.sol, lines 6-25) returns that appended address inside this inner call and msg.sender for every direct call, and the OpenZeppelin ERC721 functions check the sender through it (transferFrom at ERC721.sol line 153). Under EIP-8151 ecrecover returns nothing for an account with real code, so such a user's relayed calls revert with 'Signer and signature do not match'; an account that holds an EIP-7702 delegation still recovers. A simulated relay call at the block took a fresh key's signature over nonce 0 and ran that user's getNonce as the user, returning the incremented nonce 1 (check relay-run). mintTo and the ownership functions are owner-only (ERC721Tradable.sol lines 43-47) and never needed a user signature, so the notice is about the token operations holders relay.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for users with real code: verify() only compares the recovered address with the user named in the call, and the runtime code holds neither isValidSignature selector (no-1271).
- Ruled out: a gas amount fixed at the recovery: the recovery is the compiler's ecrecover with no gas constant beside it in the source (line 99), so nothing fails for everyone when the recovery price rises; the dossier's two-week trace window holds no call to this address, and no replay is listed for it.
- Ruled out: a dormant or closed relay: a simulated call at the block ran a fresh key's signed relay for a fresh user (relay-run), and the collection has 101 tokens (supply).
- Ruled out: a second recovery in the code: the only signature check in the verified source is verify()'s ecrecover; the token functions take the caller directly (direct-fallback, transfer-caller).
- Ruled out: a signature checked later, after another party acted on it: the relay runs the user's call in the same transaction and stores nothing to check later (inner-call).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

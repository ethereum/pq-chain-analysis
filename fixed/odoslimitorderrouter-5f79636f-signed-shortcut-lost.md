---
id: odoslimitorderrouter-5f79636f-signed-shortcut-lost
format: 2
title: Odos limit orders signed with ECDSA stop filling once the owner has real code
status: confirmed
severity: INFORMATIONAL
justification: Only owners who move to real code lose the ECDSA order path; presigning on chain and ERC-1271 stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f79636fa7bc622ea48802e6cf80a5dae814dae1'
  name: OdosLimitOrderRouter
  project: odos
  code: verified
  code_url: https://etherscan.io/address/0x5f79636fa7bc622ea48802e6cf80a5dae814dae1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x498292dc123f19bdbc109081f6cf1d0e849a9daf'
value:
  usd: 385
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Re-place open ECDSA-signed orders with setPreSignature or an ERC-1271 signature before moving the owner
  account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5f79636fa7bc622ea48802e6cf80a5dae814dae1'
  file: OdosLimitOrderRouter.sol
  lines:
  - 2116
  - 2117
  has: account = ECDSA.recover(orderHash, encodedSignature);
  says: with the EIP712 method the order owner is the address ECDSA recovers
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x5f79636fa7bc622ea48802e6cf80a5dae814dae1'
  file: OdosLimitOrderRouter.sol
  line: 2127
  has: SignatureChecker.isValidERC1271SignatureNow(account, orderHash, signature)
  says: with the EIP1271 method the named owner is asked through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: presign-check
  source: '0x5f79636fa7bc622ea48802e6cf80a5dae814dae1'
  file: OdosLimitOrderRouter.sol
  line: 2139
  has: if (!preSignedOrders[account][orderHash]) {
  says: with the PreSign method the owner must have presigned the order hash
  for:
  - action
  - evidence-1
  - justification
  - what
- id: presign-set
  source: '0x5f79636fa7bc622ea48802e6cf80a5dae814dae1'
  file: OdosLimitOrderRouter.sol
  line: 2154
  has: preSignedOrders[msg.sender][orderHash] = preSigned;
  says: an owner presigns an order by a direct call, no signature needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pull
  source: '0x5f79636fa7bc622ea48802e6cf80a5dae814dae1'
  file: OdosLimitOrderRouter.sol
  line: 2588
  has: safeTransferFrom(orderOwner, context.inputReceiver, context.currentAmount)
  says: a fill pulls the input tokens from the order owner
  for:
  - what
- id: filler
  source: '0x5f79636fa7bc622ea48802e6cf80a5dae814dae1'
  file: OdosLimitOrderRouter.sol
  line: 2995
  has: if (!allowedFillers[msg.sender]) {
  says: only allowed fillers can fill orders
  for:
  - what
- id: sweep
  source: '0x5f79636fa7bc622ea48802e6cf80a5dae814dae1'
  file: OdosLimitOrderRouter.sol
  line: 2839
  has: if (msg.sender != liquidatorAddress && msg.sender != owner()) {
  says: what the router holds moves only at the owner's or liquidator's call
  for:
  - whose
- id: team
  source: '0x5f79636fa7bc622ea48802e6cf80a5dae814dae1'
  file: OdosLimitOrderRouter.sol
  line: 2321
  has: Routing contract for Odos Limit Orders
  says: the verified source names the contract Odos's limit order router
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f79636f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Odos limit-order router: ECDSA-signed orders of an owner whose account takes real code stop filling;
    owners keep ERC-1271 signatures and setPreSignature, and an EIP-7702 delegation still works. PQ-19, INFORMATIONAL
    (re-rated from LOW); operator''s funds. Team from the source''s @title. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _getOrderOwnerOrRevert (OdosLimitOrderRouter.sol:2108-2141) offers ECDSA, ERC-1271 or presign; setPreSignature (2154) is the direct path that stays, fills are filler-only (2995)"
  claims: "f91f63db4d186a66b342cf4dd2fb0aca203db7a1cbaf145d4e4fd4cac5587da2"
related: []
---

## What happens

Odos's limit order router fills an order from its owner's tokens when an allowed filler shows the owner's ECDSA or ERC-1271 signature or an on-chain presignature. An owner whose account takes real code loses the ECDSA path; an EIP-7702 delegation keeps it, and presigning by direct call stays open.

## Evidence

- [_getOrderOwnerOrRevert](https://etherscan.io/address/0x5f79636fa7bc622ea48802e6cf80a5dae814dae1#code) recovers the order owner with ECDSA, or asks ERC-1271, or reads a presignature.
- [setPreSignature](https://etherscan.io/address/0x5f79636fa7bc622ea48802e6cf80a5dae814dae1#code) lets an owner approve an order hash by a direct call, without a signature.

## Reviewer notes

### Mechanism

fillLimitOrder and fillMultiLimitOrder (callable only by allowedFillers, lines 2995 and 3172) call _getOrderOwnerOrRevert (lines 2108-2145). With method EIP712 it returns ECDSA.recover(orderHash, sig) (line 2117; OpenZeppelin 4.9 recover reverts when ecrecover returns zero, lines 1152-1154), and that address's tokens are pulled with safeTransferFrom (line 2588). Under EIP-8151 the recovery returns nothing for an owner with real code, so the fill reverts. With method EIP1271 the first 20 bytes name the owner and isValidERC1271SignatureNow asks it (line 2127); with PreSign the owner must have set preSignedOrders[owner][hash] by calling setPreSignature itself (line 2154). Cancelling is a direct call (line 2747). The Permit2 fills take the owner from the call and leave signature checking to Permit2 (line 2614). The router's own holdings move only by transferRouterFunds or swapRouterFunds, callable by the owner or liquidator (line 2839). Owner at the block: a Safe at 0x498292dc…; it adds fillers (line 2863).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the contract does not switch to ERC-1271 by itself for an owner with code; the filler picks the method, and an ECDSA-signed order of such an owner reverts. ERC-1271 and PreSign are the remaining paths, so nothing is locked and this is a notice.
- Ruled out: breaks-by-itself: the recovery goes through Solidity's ecrecover with all gas forwarded; no gas constant here. The dossier lists no replays.
- Ruled out: rechecked-later: the order owner can cancel an order by a direct call (cancelLimitOrder, line 2747), so no other party holds a signature it relies on.
- Ruled out: fillers: which fillers are allowed needs event logs; the owner Safe can add them, so the path is not closed for good. No calls in the 90 days to the block (dossier lead).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

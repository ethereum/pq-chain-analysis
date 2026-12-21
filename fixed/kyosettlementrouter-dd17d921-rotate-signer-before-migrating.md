---
id: kyosettlementrouter-dd17d921-rotate-signer-before-migrating
format: 2
title: Swap deposits stop if the router's signers move to real code unprepared
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; the owner can answer ERC-1271 or add another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  name: KyoSettlementRouter
  code: verified
  code_url: https://etherscan.io/address/0xdd17d9216bd1683c8076b13b045bd1331aadccd7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 17878
impact: liveness
action: Before moving the owner key to real code, make that code answer ERC-1271, or add an EOA identity signer
  with setIdentitySigner.
evidence_level: source
checks:
- id: recover
  source: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  file: KyoSettlementRouter.sol
  line: 1368
  has: return ecrecover(digest, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  file: KyoSettlementRouter.sol
  lines:
  - 1310
  - 1315
  has: if (signer == owner || identitySigners[signer]) {
  says: a recovered signer must be the owner or an identity signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  file: KyoSettlementRouter.sol
  lines:
  - 1318
  - 1320
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, digest, signature)
  says: when recovery gives zero and the owner has code, only the owner is asked through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: callsite
  source: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  file: KyoSettlementRouter.sol
  line: 493
  has: _requireAuthorizedSwapAndDepositSignature(
  says: the swap-and-deposit path requires the signature check
  for:
  - what
- id: setter
  source: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  file: KyoSettlementRouter.sol
  lines:
  - 364
  - 366
  has: identitySigners[signer] = allowed;
  says: setIdentitySigner adds or removes an identity signer
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  file: KyoSettlementRouter.sol
  line: 364
  has: function setIdentitySigner(address signer, bool allowed) external onlyOwner {
  says: only the owner can call setIdentitySigner
  for:
  - action
  - evidence-2
- id: owner
  call: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  fn: owner()(address)
  is: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: empty
  says: the owner is an account with no code at the block
  for:
  - evidence-2
- id: paused
  call: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  fn: paused()(bool)
  is: 'false'
  says: the router is not paused
  for:
  - notes
- id: today
  replay: '0x75325b8270022033dfb4b8c68ad5ad69355547bfd6f35d29cec5f1125d9336ad'
  run: eip8151
  ok: true
  says: a real swap deposit still succeeds under EIP-8151 with nobody migrating
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dd17d921, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KyoSettlementRouter (verified): swap deposits need an ECDSA signature of the owner 0x7b99 (no
    code) or of an identity signer; the owner''s signature still counts by ERC-1271 if its new code answers it,
    identity signers have none. The owner replaces identity signers with setIdentitySigner. Re-rated from LOW to
    INFORMATIONAL PQ-17. A real swap deposit passes under EIP-8151 alone. Refuter agreed; no correction by the reader.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 1310-1320 and 1368 recover by ecrecover, accept owner or identitySigners, ERC-1271 only via owner; setIdentitySigner onlyOwner (364); owner EOA at block"
  claims: "1edfe02ff0681ad272abb0c02661e936363945c2a846b7cfc80bd0a3ca7414dc"
related: []
---

## What happens

This router swaps a user's token and deposits it only with an ECDSA signature from its owner or an identity signer. An owner that moves to real code still counts if that code answers ERC-1271; an identity signer does not. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xdd17d9216bd1683c8076b13b045bd1331aadccd7#code) recovers the signature with ECDSA; only the owner is asked through ERC-1271.
- The [owner](https://etherscan.io/address/0x7b99bed47a9faba58a431d5456d5edfde012d3a3) has no code and can add or remove identity signers.

## Reviewer notes

### Mechanism

swapAndDeposit and swapAndDepositWithAction call _requireAuthorizedSwapAndDepositSignature (line 493). It recovers the EIP-712 digest with ecrecover (_recoverEOASigner, line 1368, all gas forwarded). A non-zero signer must be the owner or in identitySigners (line 1312), else InvalidSigner. Only when recovery gives zero, and the owner has code (line 1318), is the owner asked through ERC-1271 with the full signature. Under EIP-8151 a signer with real code recovers zero: the owner then falls through to its own ERC-1271 answer; an identity signer has no such path. The router's own isValidSignature (lines 370-390) applies the same rule. setIdentitySigner (line 364, onlyOwner) adds or removes identity signers; ownership moves by transferOwnership and acceptOwnership. At the block the owner is an account with no code, the router is not paused, and the owner is not itself in identitySigners. The study's traces show the owner as the only recovered address (117 calls in two weeks).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a break with nobody migrating: the replay of a real swap deposit under EIP-8151 alone succeeds.
- Ruled out: plain deposits: depositNative and depositERC20 (line 415) need no signature, so only the swap-and-deposit path is affected.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas forwarded (line 1368).
- Ruled out: the replay with real code at the signer reverts, but the code it installs is not known to answer ERC-1271, so it is not cited.
- Ruled out: identity signers other than the owner cannot be listed without event logs; the card does not depend on who they are.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

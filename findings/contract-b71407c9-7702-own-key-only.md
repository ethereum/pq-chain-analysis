---
id: contract-b71407c9-7702-own-key-only
format: 2
title: This EIP-7702 account locks its ETH and USDT if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the account keeps its delegation; as real code its own-key checks fail and it cannot
  send.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb71407c9d2a6ad37c87ebcce1268559d328ce575'
  code: verified
  code_url: https://etherscan.io/address/0x1731f5d284f86bb845bbde149daeb8770f168a18#code
  copies: 5
  family: '0x0e0f6e0ba1ef6b46d7ff4f6a514c516c090a794c78961651f1742d6e482060ac'
value:
  usd: 25
  basis: held
activity: {}
impact: funds-locked
action: Keep the delegation, or move the ETH and USDT out before giving the account real code.
evidence_level: source
checks:
- id: delegated
  code: '0xb71407c9d2a6ad37c87ebcce1268559d328ce575'
  is: delegation
  target: '0x1731f5d284f86bb845bbde149daeb8770f168a18'
  says: the account's code is an EIP-7702 delegation to GasSponsorDelegation
  for:
  - action
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb71407c9d2a6ad37c87ebcce1268559d328ce575'
  is: '8262467698804930'
  says: the account holds 0.008 ETH
  for:
  - action
  - what
- id: selfcheck
  source: '0x1731f5d284f86bb845bbde149daeb8770f168a18'
  file: contracts/GasSponsorDelegation.sol
  line: 438
  has: if (recovered == address(this)) {
  says: isValidSignature accepts only a signature recovered to the account itself
  for:
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x1731f5d284f86bb845bbde149daeb8770f168a18'
  file: contracts/GasSponsorDelegation.sol
  line: 239
  has: EIP712Utils.verifySignature(digest, signature, address(this), address(this));
  says: executeBatch verifies the signature against the account itself
  for:
  - evidence-2
  - what
- id: direct
  source: '0x1731f5d284f86bb845bbde149daeb8770f168a18'
  file: contracts/GasSponsorDelegation.sol
  line: 333
  has: require(msg.sender == address(this), "Only owner");
  says: executeBatchDirect needs the account itself as caller
  for:
  - evidence-1
  - justification
  - what
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb71407c9d2a6ad37c87ebcce1268559d328ce575'
  is: '9666827'
  says: the account holds 9.666827 USDT
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-b71407c9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-3: the account also holds 9.67 USDT, locked too; say ETH and USDT; idle: nonce 28
    at 26,000,000 and at the pinned block, no sentence says so (the card was edited after this answer)'
- who: reader-44, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to the verified GasSponsorDelegation: a batch runs only on a signature
    recovering to the account itself or when the account calls itself, so as real code its ETH and USDT lock. PQ-20,
    INFORMATIONAL (a key holder moves its own account to code); fix: keep the delegation or move the funds out first.
    The refuter objected that the card named only ETH while the account also holds 9.67 USDT: accepted, I added
    the usdt-held check and named USDT in the text, title and action (draft corrected, refute.json kept as refute-before-edit.json).
    Its second objection, that the card should say the account is idle because its nonce is 28 at blocks 26,000,000
    and 26,438,999: declined, since a batch sent through a sponsor does not move the account''s nonce, so the nonce
    shows no use or idleness; the card claims neither.'
- who: "reader-44"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeBatch (GasSponsorDelegation.sol:239) and isValidSignature (:438) accept only address(this); executeBatchDirect (:333) needs msg.sender == address(this); no other signer or owner path."
  claims: "b815d04002efc6469d7b763195793e88a6318ae42eaeb7771b7803e103e879d1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 5) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "8bd14c1ac0844385ab6b5da1e32e5e3d0b4eaa688d5b1068cfcd45be0d2e2070"
related: []
---

## What happens

This account delegates through EIP-7702 to GasSponsorDelegation and holds ETH and 9.67 USDT. Its logic runs a batch only on a signature that recovers to the account itself, or when the account calls itself. With real code, neither works and its funds are locked.

## Evidence

- [executeBatchDirect](https://etherscan.io/address/0x1731f5d284f86bb845bbde149daeb8770f168a18#code) requires the caller to be the account itself.
- [isValidSignature](https://etherscan.io/address/0x1731f5d284f86bb845bbde149daeb8770f168a18#code) accepts only a signature recovered to the account itself.

## Reviewer notes

### Mechanism

executeBatch calls EIP712Utils.verifySignature with the account as expected signer. Because the account has code (the delegation), it asks isValidSignature on itself, which recovers with ECDSA and accepts only recovered == address(this). executeBatchDirect requires msg.sender == address(this). No stored key, no ERC-1271 path for another signer, no admin or owner function moves the account's funds. The delegation target is not upgradeable. Under EIP-8151 ecrecover fails for an account with real code, and an account with code cannot send transactions, so both paths close. A delegation keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: another path for another key: the delegate has none (isValidSignature accepts only the account itself).
- Ruled out: use in recent months: the dossier lists no transactions; not stated on the card.
- Ruled out: account use: its transaction count is not a sign of use, since batches can be sent through a sponsor; the card says nothing about use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 1 -> 5, every account on the delegate at block 26,438,999 (#3670).

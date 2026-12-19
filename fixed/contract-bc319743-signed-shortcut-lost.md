---
id: contract-bc319743-signed-shortcut-lost
format: 2
title: CapsuleCoin signed grants stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed grant is lost after a holder moves to real code; a direct transfer still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc3197431326bd9f0065abb9b9ab7f0c80de958b'
  code: decompiled
  code_url: code/0x787fd2da42d589f3a09339f1d1195f4018024f4dd09bc1121dd68503a8f00d78.sol
  copies: 2
  family: 2597e810a8f87006136420ea077e851a
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to send tokens with a direct transfer once their accounts take real code; signed grants stop
  counting.
evidence_level: bytecode
checks:
- id: claim-fn
  bytecode: '0xbc3197431326bd9f0065abb9b9ab7f0c80de958b'
  has: 63f9ed9f03
  says: the code dispatches selector 0xf9ed9f03, the signed grant function
  for:
  - justification
  - what
- id: bad-proof
  bytecode: '0xbc3197431326bd9f0065abb9b9ab7f0c80de958b'
  has: 5465726e6f613a206261642070726f6f66
  says: 'the code holds the revert text ''Ternoa: bad proof'' used when the recovered signer is not the holder'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  bytecode: '0xbc3197431326bd9f0065abb9b9ab7f0c80de958b'
  has: 5465726e6f613a206e6f6e636520616c72656164792075736564
  says: each grant nonce can be used once per holder
  for:
  - what
- id: transfer-fn
  selector: '0xbc3197431326bd9f0065abb9b9ab7f0c80de958b'
  fn: transfer(address,uint256)
  says: holders can move their own tokens with a direct transfer
  for:
  - action
  - justification
  - what
  - whose
- id: no-1271
  selector: '0xbc3197431326bd9f0065abb9b9ab7f0c80de958b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc319743, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CapsuleCoin (CACO, unverified): its signed grant (0xf9ed9f03) is checked only against the holder''s
    own ECDSA signature (all gas, no ERC-1271), and a direct transfer stays open to every holder: Re-rated from
    LOW to INFORMATIONAL PQ-19. This address holds $0 and had no calls in 90 days; the row''s $4,692 and 1,806 transactions
    cover both copies of the code (the other copy, 0x03be5c90, is not this card). Stays a candidate (bytecode only).
    The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed-grant path recovers and compares to 'from' with no ERC-1271 check, while a direct transfer stays open: PQ-19, migration-notice, INFORMATIONAL as the rules require; every check passes and name() returns CapsuleCoin at the block."
  claims: "80481c50b47b8f2fa8879e89bbaf26b7c7d298a592ce944326d073e01188ef91"
related: []
---

## What happens

This token lets a holder sign an ECDSA grant that anyone can submit to move the holder's tokens. A holder whose account takes real code can no longer sign grants; an EIP-7702 delegation keeps working, and a direct transfer stays open.

## Evidence

- The [contract code](https://etherscan.io/address/0xbc3197431326bd9f0065abb9b9ab7f0c80de958b#code) recovers the grant's signer and reverts with "Ternoa: bad proof" unless it is the holder; it has no ERC-1271 check.

## Reviewer notes

### Mechanism

Unverified code; read from bytecode and a decompilation. Selector 0xf9ed9f03 (claim of an off-chain grant: signature, from, to, amount, earliest block, nonce) requires the block to be reached and the nonce unused for 'from', hashes the grant, recovers the signer with ecrecover (65-byte signature, low s), requires the recovered address to equal 'from' (revert 'Ternoa: bad proof'), marks the nonce used and moves 'amount' of from's balance to 'to'. The recovery is a STATICCALL forwarding all remaining gas. transfer (0xa9059cbb) moves the caller's own balance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent and the only comparison is with 'from'.
- Ruled out: fixed gas: the code has one GAS-STATICCALL and no PUSH2 0x0bb8.
- Ruled out: proxy or upgrade: the tool reads no proxy and upgradeable no.
- Ruled out: label 'Ternoa: CAPS Token' is not used: the chain name is CapsuleCoin, symbol CACO.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

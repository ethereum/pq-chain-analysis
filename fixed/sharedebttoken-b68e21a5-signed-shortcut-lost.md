---
id: sharedebttoken-b68e21a5-signed-shortcut-lost
format: 2
title: Silo debt token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; the direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb68e21a53f337f5a921e66b234fd953e9141f2a6'
  name: ShareDebtToken
  code: verified
  code_url: https://etherscan.io/address/0xd9070b732cdd4ab18a97b0da4f9c7c60741ac001#code
  proxy_of: '0xd9070b732cdd4ab18a97b0da4f9c7c60741ac001'
  copies: 109
  family: 8c9dd4c7c95c68cfc7da085bce037222
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xd9070b732cdd4ab18a97b0da4f9c7c60741ac001'
  file: gitmodules/openzeppelin-contracts-upgradeable-5/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the permit signer is recovered with ECDSA and compared with the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd9070b732cdd4ab18a97b0da4f9c7c60741ac001'
  file: silo-core/contracts/utils/ShareToken.sol
  line: 158
  has: function approve(address spender, uint256 value)
  says: the token has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xb68e21a53f337f5a921e66b234fd953e9141f2a6'
  fn: totalSupply()(uint256)
  is: '0'
  says: no debt token exists at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b68e21a5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ShareToken.permit (ShareToken.sol:170) calls ERC20PermitUpgradeable ECDSA.recover with no ERC-1271; ShareToken.approve (line 158) is the direct path; supply 0 stated."
  claims: "fd70a181568c39a2079aca70d6f2f422aa477e06e202c5e979387feb12e8ccee"
related: []
---

## What happens

This Silo debt token accepts permit signatures checked only with ECDSA. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. Approve is still open to that holder. No debt token exists at this block.

## Evidence

- [permit](https://etherscan.io/address/0xd9070b732cdd4ab18a97b0da4f9c7c60741ac001#code) recovers the signer with ECDSA and compares it with the owner; no ERC-1271 call.
- [approve](https://etherscan.io/address/0xd9070b732cdd4ab18a97b0da4f9c7c60741ac001#code) lets the holder set an allowance by a direct call.

## Reviewer notes

### Mechanism

The address is a 45-byte clone of the ShareDebtToken implementation. ShareToken.permit calls ERC20PermitUpgradeable.permit (OpenZeppelin 5 upgradeable), which recovers with ECDSA.recover and reverts unless the result equals owner; there is no isValidSignature fallback. Under EIP-8151 an owner whose account has real code recovers nothing. ShareToken.approve sets the allowance by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 109 addresses run this code.
- Ruled out: an ERC-1271 path: the permit code has none (lines 49-70).
- Ruled out: Other copies of the code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

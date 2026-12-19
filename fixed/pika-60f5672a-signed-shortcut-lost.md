---
id: pika-60f5672a-signed-shortcut-lost
format: 2
title: Pika holders whose accounts take real code can no longer approve by permit
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move to real code lose permit; they still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60f5672a271c7e39e787427a18353ba59a4a3578'
  name: Pika
  code: verified
  code_url: https://etherscan.io/address/0x3794f08ac1dc0317627847f9ead9c336066ff319#code
  proxy_of: '0x3794f08ac1dc0317627847f9ead9c336066ff319'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4464a10f26991bf109599513bd7bdfe061a9b4cd'
value:
  usd: 134
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve with a direct call instead of permit before their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x3794f08ac1dc0317627847f9ead9c336066ff319'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3794f08ac1dc0317627847f9ead9c336066ff319'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the token owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x3794f08ac1dc0317627847f9ead9c336066ff319'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 136
  - 138
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0x60f5672a271c7e39e787427a18353ba59a4a3578'
  fn: totalSupply()(uint256)
  args: []
  is: '46556023134205965426715971827319'
  says: the token has a live supply at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-60f5672a-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The proxy delegates to the Pika implementation, which inherits OpenZeppelin ERC20PermitUpgradeable.
    permit (lines 47-65) builds the EIP-712 hash, recovers the signer with ECDSAUpgradeable.recover, which calls
    ecrecover with all gas, and requires it to equal owner. ERC20Upgradeable.approve (line 136) sets the caller''s
    allowance with no signature. INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (lines 62-63), approve is a direct path (136-138), proxy is live; PQ-19, migration-notice, INFORMATIONAL follow the rules and the claims are backed by passing checks."
  claims: "14b7ace1e97f27dbb632102c80569da655238ace0cb2cb20d5c201f03408c1e2"
related: []
---

## What happens

The Pika token lets a holder approve a spender with an ECDSA signature through permit. Once a holder's account takes real code, the signature no longer recovers its address and permit fails; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x3794f08ac1dc0317627847f9ead9c336066ff319#code) recovers the signer with ECDSA and requires it to be the owner.
- [approve](https://etherscan.io/address/0x3794f08ac1dc0317627847f9ead9c336066ff319#code) sets the allowance for the caller directly.

## Reviewer notes

### Mechanism

The proxy delegates to the Pika implementation, which inherits OpenZeppelin ERC20PermitUpgradeable. permit (lines 47-65) builds the EIP-712 hash, recovers the signer with ECDSAUpgradeable.recover, which calls ecrecover with all gas, and requires it to equal owner. ERC20Upgradeable.approve (line 136) sets the caller's allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 62-63).
- Ruled out: a fixed gas amount: the recovery uses the ecrecover builtin, which forwards all gas.
- Ruled out: the token not in use here: the proxy has a live supply at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

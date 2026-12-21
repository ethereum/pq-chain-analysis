---
id: stealthkeyregistry-31fe5660-signed-shortcut-lost
format: 2
title: Umbra stealth key owners whose accounts take real code lose signed updates
status: confirmed
severity: INFORMATIONAL
justification: A user loses only the signed way, and only by moving its account to real code; the direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31fe56609c65cd0c510e7125f051d440424d38f3'
  name: StealthKeyRegistry
  code: verified
  code_url: https://etherscan.io/address/0x31fe56609c65cd0c510e7125f051d440424d38f3#code
  copies: 3
  family: 5a951a13dcb4513730370958d60a9b65
  upgradeable: 'no'
value:
  usd: 961
  basis: held
activity:
  txs_90d: 441
impact: liveness
action: Tell users to register their stealth keys with a direct call before moving their account to real code; an
  EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x31fe56609c65cd0c510e7125f051d440424d38f3'
  file: contracts/StealthKeyRegistry.sol
  line: 121
  has: address _recovered = ecrecover(_digest, _v, _r, _s);
  says: the signed path recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x31fe56609c65cd0c510e7125f051d440424d38f3'
  file: contracts/StealthKeyRegistry.sol
  line: 122
  has: require(_recovered == _registrant,
  says: the recovered address must equal the registrant
  for:
  - evidence-1
  - justification
  - what
- id: on-behalf
  source: '0x31fe56609c65cd0c510e7125f051d440424d38f3'
  file: contracts/StealthKeyRegistry.sol
  line: 92
  has: function setStealthKeysOnBehalf(
  says: the signed function takes the registrant as an argument
  for:
  - evidence-1
  - what
- id: direct
  selector: '0x31fe56609c65cd0c510e7125f051d440424d38f3'
  fn: setStealthKeys(uint256,uint256,uint256,uint256)
  says: the deployed code has the direct setStealthKeys function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-body
  source: '0x31fe56609c65cd0c510e7125f051d440424d38f3'
  file: contracts/StealthKeyRegistry.sol
  line: 76
  has: _setStealthKeys(msg.sender,
  says: the direct function sets the caller's own keys
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x31fe56609c65cd0c510e7125f051d440424d38f3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x31fe56609c65cd0c510e7125f051d440424d38f3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31fe5660, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Umbra stealth key owners whose accounts take real code lose signed updates. The Umbra stealth key
    registry lets a user set stealth keys by a direct call, or with an ECDSA signature that someone else submits.
    A user whose account takes real code loses the signed path and keeps the direct call; an EIP-7702 delegation
    keeps working. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setStealthKeysOnBehalf recovers via ecrecover == registrant (StealthKeyRegistry.sol:121-122); direct setStealthKeys at line 76 stays; no isValidSignature selector."
  claims: "b6cae0d90187abcff576aa58d1e993531fd064fb43e314a3353bc1977aa3b5cd"
related: []
---

## What happens

The Umbra stealth key registry lets a user set stealth keys by a direct call, or with an ECDSA signature that someone else submits. A user whose account takes real code loses the signed path and keeps the direct call; an EIP-7702 delegation keeps working.

## Evidence

- [setStealthKeysOnBehalf](https://etherscan.io/address/0x31fe56609c65cd0c510e7125f051d440424d38f3#code) recovers the signer with ecrecover and requires it to equal the registrant; it never asks the registrant's account.
- [setStealthKeys](https://etherscan.io/address/0x31fe56609c65cd0c510e7125f051d440424d38f3#code) sets the caller's own keys without a signature.

## Reviewer notes

### Mechanism

setStealthKeysOnBehalf (StealthKeyRegistry.sol, line 92) builds an EIP-712 digest, recovers the signer with ecrecover on line 121 and requires it to equal the registrant argument (line 122) before calling _setStealthKeys. setStealthKeys (line 70) calls _setStealthKeys for msg.sender (line 76) with no signature. Neither isValidSignature selector is in the code. Under EIP-8151 ecrecover returns nothing for a registrant whose account has real code, so the signed path reverts; the direct call is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for registrants with code: neither isValidSignature selector is in the code, and the source has no such branch.
- Ruled out: another signed function: the only ecrecover in the source is in setStealthKeysOnBehalf (line 121).
- Ruled out: a fixed gas amount: the code calls ecrecover with the compiler's default (all gas), not a constant.
- Ruled out: copies: two more addresses run the same code (the study's family); this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

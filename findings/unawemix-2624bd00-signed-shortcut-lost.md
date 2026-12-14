---
id: unawemix-2624bd00-signed-shortcut-lost
format: 2
title: una WEMIX holders lose signed permits once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder whose account takes real code; approve by direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2624bd0094f474713ac9c634b37a5ebef4e0b1fe'
  name: UnaWEMIX
  code: verified
  code_url: https://etherscan.io/address/0x2624bd0094f474713ac9c634b37a5ebef4e0b1fe#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to approve spenders by a direct approve call, not by permit, once their accounts take real
  code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x2624bd0094f474713ac9c634b37a5ebef4e0b1fe'
  file: UnaWEMIX.sol
  line: 2188
  has: 'require(signer == owner, "URC20Permit: invalid signer");'
  says: permit accepts the approval only when the ECDSA-recovered signer is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0x2624bd0094f474713ac9c634b37a5ebef4e0b1fe'
  file: UnaWEMIX.sol
  line: 2179
  has: 'require(block.timestamp <= deadline, "URC20Permit: expired signature");'
  says: the only guard before the recovery is the deadline
  for:
  - what
- id: permit-approve
  source: '0x2624bd0094f474713ac9c634b37a5ebef4e0b1fe'
  file: UnaWEMIX.sol
  line: 2190
  has: _approve(owner, spender, value);
  says: permit sets an allowance over the owner's own tokens
  for:
  - whose
- id: approve
  source: '0x2624bd0094f474713ac9c634b37a5ebef4e0b1fe'
  file: UnaWEMIX.sol
  lines:
  - 940
  - 944
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x2624bd0094f474713ac9c634b37a5ebef4e0b1fe'
  fn: totalSupply()(uint256)
  is: '1699149461732644198076'
  says: holders own 1,699 una.WEMIX at the block
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2624bd00, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: una WEMIX permit is ECDSA-only, direct approve open; the refuter
    agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "07ac74eb39af1f94d54e4cf86a728e9fd3ead1568258d27c610f7ab6a4c0a867"
related: []
---

## What happens

The una WEMIX token lets a holder approve a spender with an ECDSA-signed permit; the path is live, guarded only by a deadline and a nonce. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x2624bd0094f474713ac9c634b37a5ebef4e0b1fe#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

permit and permitWithSignature (URC20Permit, lines 2170-2220) check the deadline, build the EIP-712 digest with the owner's nonce, recover the signer with ECDSA.recover (ecrecover at line 2088) and require signer == owner, then call _approve(owner, spender, value). No ERC-1271 path. ERC20.approve (lines 940-944) sets the caller's own allowance with no signature, and increaseAllowance does the same. No pause or switch guards permit. The contract is not a proxy (EIP-1967 slot empty, no upgradeTo) and holds no ETH or priced tokens; its supply of 1,699 una.WEMIX belongs to holders. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for that holder only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit and permitWithSignature have none (lines 2170-2220).
- Ruled out: a rated issue: no fixed gas amount (ECDSA.recover uses the ecrecover builtin with all gas), and nobody else's held signature is checked later; a holder loses only its own signed shortcut.
- Ruled out: the last permit use was not established: the token emitted no logs at block 26,194,319 (the last of three calls in 90 days) and no transaction in that block is sent to it directly; the path is open by its guards regardless.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

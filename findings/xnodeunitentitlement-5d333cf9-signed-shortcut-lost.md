---
id: xnodeunitentitlement-5d333cf9-signed-shortcut-lost
format: 2
title: Signed activation stops for token holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A signed activation is lost for a holder whose account takes real code; activate by direct call remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d333cf91ab662bebd8e12fc45a083fb8e653b85'
  name: XnodeUnitEntitlement
  code: verified
  code_url: https://etherscan.io/address/0x5d333cf91ab662bebd8e12fc45a083fb8e653b85#code
  copies: 1
  admin: '0x24496d746fd003397790e41d0d1ce61f4f7fd61f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call activate from the holder's own account instead of signing before moving that account to real code.
evidence_level: source
checks:
- id: sig
  source: '0x5d333cf91ab662bebd8e12fc45a083fb8e653b85'
  file: src/XnodeUnitEntitlement.sol
  lines:
  - 51
  - 56
  has: function activateBySig(
  says: the signature is recovered with ECDSA and the recovered address authorises the transfer
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x5d333cf91ab662bebd8e12fc45a083fb8e653b85'
  file: src/XnodeUnitEntitlement.sol
  lines:
  - 44
  - 48
  has: function activate(
  says: the direct call passes the caller as the authorising account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth
  source: '0x5d333cf91ab662bebd8e12fc45a083fb8e653b85'
  file: lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol
  lines:
  - 190
  - 194
  has: _isAuthorized
  says: the authorising account must be the owner or approved
  for:
  - notes
- id: name
  source: '0x5d333cf91ab662bebd8e12fc45a083fb8e653b85'
  file: src/XnodeUnitEntitlement.sol
  line: 13
  has: contract XnodeUnitEntitlement is
  says: the contract's name
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x5d333cf9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: question: a PQ-19 INFORMATIONAL card is writable from source checks (activateBySig 51-56, activate
    44-48, ERC721 _isAuthorized 190-194); change the issue to signed-shortcut-lost; wording: the card must not call
    the path live or dormant, and whose money is not established (the card was edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19 signed-shortcut-lost: activateBySig acts for the ECDSA-recovered address and activate
    does the same act for the caller; the refuter found the first draft''s question the wrong outcome and the author
    wrote the card as a candidate (whether the called minter accepts this contract is under Questions).'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: activateBySig (src/XnodeUnitEntitlement.sol:51-56) passes the ECDSA-recovered signer as _update auth; activate (44-48) passes msg.sender, as the card says."
  claims: "27c18efdf2045e19231ef95b3ab191a8b87b00adebe91940698fbda76d09aa9f"
related: []
---

## What happens

activateBySig recovers the signer with ECDSA and passes it as the authorising account of the token transfer. A holder whose account takes real code can no longer sign it; activate does the same act with the caller.

## Evidence

- [activateBySig](https://etherscan.io/address/0x5d333cf91ab662bebd8e12fc45a083fb8e653b85#code) recovers the signer with ECDSA; activate takes the caller instead.

## Reviewer notes

### Mechanism

sig: the recovered address is the auth argument of the transfer. direct: activate passes the caller. auth: the authorising account must be the owner or approved.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored signer or setter: none is read in sig.

### Questions

- Whether the minter contract called by both functions accepts this contract is not read here, so whether the signed path can run is not stated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

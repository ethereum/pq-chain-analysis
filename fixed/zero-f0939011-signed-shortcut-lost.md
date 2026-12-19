---
id: zero-f0939011-signed-shortcut-lost
format: 2
title: ZERO holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: 'Only a way of signing is lost: the holder can still approve and transfer by calling the token directly.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0939011a9bb95c3b791f0cb546377ed2693a574'
  name: ZERO
  label: 'Zero Exchange: ZERO Token'
  code: verified
  code_url: https://etherscan.io/address/0xf0939011a9bb95c3b791f0cb546377ed2693a574#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1552
  whose: users
  basis: held
activity:
  txs_90d: 288
impact: liveness
action: Tell holders that once their accounts take real code, they approve and transfer ZERO by direct call.
evidence_level: source
checks:
- id: recover
  source: '0xf0939011a9bb95c3b791f0cb546377ed2693a574'
  file: ZERO.sol
  line: 84
  has: recoveredAddress == signer
  says: the recovered address must equal the named holder
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0xf0939011a9bb95c3b791f0cb546377ed2693a574'
  file: ZERO.sol
  line: 174
  has: _validateSignedData(owner, encodeData, v, r, s);
  says: permit approves on the holder's signature
  for:
  - evidence-1
  - what
  - whose
- id: auth
  source: '0xf0939011a9bb95c3b791f0cb546377ed2693a574'
  file: ZERO.sol
  line: 197
  has: _validateSignedData(from, encodeData, v, r, s);
  says: transferWithAuthorization moves the holder's tokens on its signature
  for:
  - evidence-1
  - what
  - whose
- id: approve
  source: '0xf0939011a9bb95c3b791f0cb546377ed2693a574'
  file: ZERO.sol
  line: 151
  has: _approve(msg.sender, spender, value);
  says: approve acts for the caller without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xf0939011a9bb95c3b791f0cb546377ed2693a574'
  file: ZERO.sol
  line: 156
  has: _transfer(msg.sender, to, value);
  says: transfer acts for the caller without a signature
  for:
  - action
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
- who: r-f0939011, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZERO token (verified): permit and transferWithAuthorization accept only an ECDSA signature from
    the named holder (ZERO.sol 74-85), with no ERC-1271 path. approve and transfer do the same acts for the caller
    directly. Re-rated LOW -> INFORMATIONAL PQ-19, liveness, whose users (the holders'' own tokens). The $1,552
    of other tokens sent to the address is not part of the card. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/transferWithAuthorization require ecrecover == holder (ZERO.sol:84, no ERC-1271); approve/transfer act for msg.sender (151,156): PQ-19 holds"
  claims: "8473de72716847bc7bc71a6d19cd0a7618af5a58d35c8d937defa9761b14a640"
related: []
---

## What happens

The ZERO token lets a holder approve a spender or send tokens with an ECDSA signature that anyone can submit. A holder whose account takes real code can no longer sign these; it still calls approve and transfer itself.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0xf0939011a9bb95c3b791f0cb546377ed2693a574#code) check the recovered address equals the holder; approve and transfer act for the caller.

## Reviewer notes

### Mechanism

permit (lines 170-177) and transferWithAuthorization (lines 179-204) build an EIP-712 digest and call _validateSignedData (lines 74-85), which recovers the signer with ecrecover and requires it to equal the owner or from argument. There is no ERC-1271 fallback. approve (150-153) and transfer (155-158) act for msg.sender with no signature, so a holder with real code keeps both acts by direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _validateSignedData has none (lines 74-85).
- Ruled out: a loss of rights: approve and transfer by direct call do the same acts for the same holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

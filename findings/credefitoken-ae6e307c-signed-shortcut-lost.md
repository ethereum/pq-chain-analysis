---
id: credefitoken-ae6e307c-signed-shortcut-lost
format: 2
title: CREDI holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: approve and transfer stay open to the holder''s own account.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b'
  name: CredefiToken
  code: verified
  code_url: https://etherscan.io/address/0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3191
impact: liveness
action: Before moving an account to real code, plan to call approve and transfer directly; signed permits stop counting.
evidence_level: source
checks:
- id: recover
  source: '0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b'
  file: CredefiToken.sol
  lines:
  - 158
  - 160
  has: recoveredAddress == signer
  says: the signature is recovered with ecrecover and must equal the named holder; no other scheme is tried
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit
  source: '0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b'
  file: CredefiToken.sol
  lines:
  - 101
  - 105
  has: _validateSignedData(owner, encodeData, v, r, s);
  says: permit sets an allowance for the owner after checking the owner's signature
  for:
  - what
- id: twa
  source: '0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b'
  file: CredefiToken.sol
  lines:
  - 126
  - 131
  has: _validateSignedData(from, encodeData, v, r, s);
  says: transferWithAuthorization moves the holder's tokens after checking the holder's signature
  for:
  - what
- id: approve
  source: '0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b'
  file: CredefiToken.sol
  lines:
  - 66
  - 69
  has: _approve(msg.sender, spender, value);
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b'
  file: CredefiToken.sol
  lines:
  - 71
  - 74
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - justification
  - what
  - whose
- id: balances
  call: '0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b'
  fn: totalSupply()(uint256)
  is: '939978336000000000000000000'
  says: about 940 million CREDI are held by holders at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ae6e307c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xae6e307c is CredefiToken (CREDI, verified, not upgradeable): permit and transferWithAuthorization
    accept only a signature whose ecrecover result is the holder (lines 150-161), with no ERC-1271 path, so a holder
    whose account takes real code loses them; approve and transfer stay open. About 940M CREDI in holders'' hands.
    PQ-19, INFORMATIONAL (re-rated from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Source lines 158-160: ecrecover must equal the holder, no ERC-1271; approve/transfer (lines 66-74) act for msg.sender \u2014 PQ-19's signed shortcut beside a direct call."
  claims: "7d2d71d93cfbb39dbe58bddddda1cabb4c3d1eb6371154285ca3a13336f7cef0"
related: []
---

## What happens

The CREDI token lets holders approve by signed permit and move tokens by a signed transfer authorization, both checked with ECDSA against the holder. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and approve and transfer still work.

## Evidence

- [_validateSignedData](https://etherscan.io/address/0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b#code) recovers the signer with ecrecover and requires it to equal the holder; there is no ERC-1271 path.

## Reviewer notes

### Mechanism

permit (CredefiToken.sol, lines 90-106) and transferWithAuthorization (lines 108-132) both call _validateSignedData (lines 150-161), which recovers the EIP-712 digest with ecrecover and requires the result to be nonzero and equal to the owner or from argument. Under EIP-8151 the recovery returns nothing for an account with real code, so both revert for such a holder. approve (lines 66-69) and transfer (lines 71-74) act for msg.sender with no signature, so the holder keeps both acts by a direct call. The contract is not a proxy; at the block its totalSupply is about 940 million CREDI and its timelock is 0x19068f0c..., which can only mint and change the timelock, not the signature check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: _validateSignedData has none (lines 150-161).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin, which forwards the available gas; nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and acts on later: permits and authorizations are consumed in the same call, and the holder can act directly instead.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

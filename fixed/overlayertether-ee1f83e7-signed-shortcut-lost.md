---
id: overlayertether-ee1f83e7-signed-shortcut-lost
format: 2
title: C+ holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost for a holder that moves to real code; approve stays open, nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee1f83e766235db707ab7658b3e232e9f6baf959'
  name: OverlayerTether
  code: verified
  code_url: https://etherscan.io/address/0xee1f83e766235db707ab7658b3e232e9f6baf959#code
  copies: 4
  family: 93e45c0e4a3580825c7aa572e3f86f5b
  upgradeable: 'no'
  admin: '0xabe9a7c88107c55283a211b847f747e26edc09ed'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set C+ allowances with approve instead of permit before moving an account to real code.
evidence_level: source
checks:
- id: name
  source: '0xee1f83e766235db707ab7658b3e232e9f6baf959'
  file: OverlayerTether.sol
  line: 8731
  has: contract OverlayerTether is OverlayerWrap {
  says: the verified contract is OverlayerTether
  for:
  - name
- id: recover
  source: '0xee1f83e766235db707ab7658b3e232e9f6baf959'
  file: OverlayerTether.sol
  line: 7171
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xee1f83e766235db707ab7658b3e232e9f6baf959'
  file: OverlayerTether.sol
  line: 7172
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the token owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0xee1f83e766235db707ab7658b3e232e9f6baf959'
  file: OverlayerTether.sol
  lines:
  - 3062
  - 3063
  has: address owner = _msgSender();
  says: approve sets the allowance of the caller directly, without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: supply
  call: '0xee1f83e766235db707ab7658b3e232e9f6baf959'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no C+ is in circulation at this address at the block
  for:
  - what
- id: paused
  call: '0xee1f83e766235db707ab7658b3e232e9f6baf959'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ee1f83e7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OverlayerTether (C+): permit ECDSA only, approve direct; live, not paused, zero supply. PQ-19
    INFORMATIONAL. 3 other copies not covered. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified OverlayerTether: permit ECDSA only, no 1271; approve direct; live path with zero supply stated. PQ-19 INFORMATIONAL fits."
  claims: "43b7127b9ff07cd832934409d746eee79e84aeda9b170985779768c1eaa27eb5"
related: []
---

## What happens

The C+ token lets a holder grant an allowance by an ECDSA permit signature or by calling approve. Permit stops working for a holder whose account takes real code; an EIP-7702 delegation keeps it working. At the block its supply is zero and it is not paused.

## Evidence

- [permit](https://etherscan.io/address/0xee1f83e766235db707ab7658b3e232e9f6baf959#code) recovers the signer with ECDSA and reverts unless it is the owner; approve sets the caller's allowance.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit v5.4.0, lines 7154-7177) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 7171) and reverts unless it equals owner (line 7172), then calls _approve. There is no ERC-1271 branch. approve (line 3062) sets the allowance of msg.sender directly. _approve is not overridden and has no pause or blacklist guard; the blacklist (notDisabled) applies only to _update, mint and redeem. So the signed path is live at the block: only the deadline and the owner's nonce guard it. totalSupply() is 0 and paused() is false at block 26,438,999, so no holder has a balance at this address yet.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 7154-7177).
- Ruled out: a closed path: permit has no pause, blacklist or role guard; only the deadline and nonce.
- Ruled out: a rated issue: nobody else holds and later rechecks a permit signature; the holder can always call approve directly.
- Ruled out: copies: three other addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

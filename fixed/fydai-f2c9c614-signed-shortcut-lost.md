---
id: fydai-f2c9c614-signed-shortcut-lost
format: 2
title: fyDai holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcuts stop; approve and addDelegate by direct call do the same, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2c9c61487d796032cdb9d57f770121218ac5f91'
  name: FYDai
  code: verified
  code_url: https://etherscan.io/address/0xf2c9c61487d796032cdb9d57f770121218ac5f91#code
  copies: 6
  family: ddfecb0e540ee29f74898856d15cb132
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: 'Holders: before moving your account to real code, plan to use approve and addDelegate directly instead
  of signatures.'
evidence_level: source
checks:
- id: permit
  source: '0xf2c9c61487d796032cdb9d57f770121218ac5f91'
  file: FYDai.sol
  lines:
  - 1293
  - 1296
  has: signer != address(0) && signer == owner
  says: permit recovers the ECDSA signer and requires it to equal the owner named
  for:
  - evidence-1
  - justification
  - what
- id: delsig
  source: '0xf2c9c61487d796032cdb9d57f770121218ac5f91'
  file: FYDai.sol
  lines:
  - 412
  - 415
  has: signer != address(0) && signer == user
  says: addDelegateBySignature recovers the ECDSA signer and requires it to equal the user named
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf2c9c61487d796032cdb9d57f770121218ac5f91'
  file: FYDai.sol
  lines:
  - 1054
  - 1056
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: adddel
  source: '0xf2c9c61487d796032cdb9d57f770121218ac5f91'
  file: FYDai.sol
  lines:
  - 382
  - 384
  has: _addDelegate(msg.sender, delegate);
  says: addDelegate adds a delegate for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: maturity
  call: '0xf2c9c61487d796032cdb9d57f770121218ac5f91'
  fn: maturity()(uint256)
  is: '1609459199'
  says: the series' maturity is 2020-12-31 23:59:59 UTC
  for:
  - what
- id: mature
  call: '0xf2c9c61487d796032cdb9d57f770121218ac5f91'
  fn: isMature()(bool)
  is: 'true'
  says: the series has been matured
  for:
  - what
- id: supply
  call: '0xf2c9c61487d796032cdb9d57f770121218ac5f91'
  fn: totalSupply()(uint256)
  is: '1967290875114843451431'
  says: holders still hold about 1,967 fyDai of this series
  for:
  - whose
- id: no1271
  bytecode: '0xf2c9c61487d796032cdb9d57f770121218ac5f91'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
- id: no1271oz
  bytecode: '0xf2c9c61487d796032cdb9d57f770121218ac5f91'
  has: 0b135d3f
  absent: true
  says: the code has no shifted ERC-1271 selector either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f2c9c614, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: fyDai 20Dec (verified): permit (FYDai.sol 1293-1296) and addDelegateBySignature (412-415) accept
    only the named holder''s ecrecover result, with no code-size branch and no ERC-1271 selector in either form;
    approve (1054-1056) and addDelegate (382-384) act directly, and redeem is direct (374-377). Matured 2020-12-31,
    about 1,967 fyDai outstanding. Migration notice under PQ-19, INFORMATIONAL (re-rated from the study''s LOW).
    The refuter agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FYDai.sol:1293-1296 and 412-415 require ecrecover==owner/user; approve (1054) and addDelegate (382) are direct twins; no isValidSignature, 1626ba7e/0b135d3f absent"
  claims: "c46e9051e94fd6934007fe5b1d88aaaf4520beb5566a413c8ff2d6602ff6ef75"
related: []
---

## What happens

This Yield fyDai token, matured on 2020-12-31, lets a holder approve a spender or add a delegate with an ECDSA signature. A holder whose account takes real code loses both signed paths; an EIP-7702 delegation keeps working. approve and addDelegate still work by direct call.

## Evidence

- [permit and addDelegateBySignature](https://etherscan.io/address/0xf2c9c61487d796032cdb9d57f770121218ac5f91#code) accept only an ECDSA signature whose recovered address equals the holder named.
- [approve and addDelegate](https://etherscan.io/address/0xf2c9c61487d796032cdb9d57f770121218ac5f91#code) do the same acts for the caller, with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 1271-1301) builds the EIP-712 digest, recovers it with ecrecover and requires signer == owner before _approve. addDelegateBySignature (Delegable, lines 392-420) does the same with signer == user before _addDelegate. Neither asks a signer with code through ERC-1271. approve (line 1054) and addDelegate (line 382) do the same acts for msg.sender. Delegates matter for redeem, which takes the holder or a delegate (line 1429). The series matured: maturity() is 1609459199 (2020-12-31) and isMature() is true; totalSupply() is 1,967.29 fyDai at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x0b135d3f is in the runtime code, and the source has no isValidSignature.
- Ruled out: a fixed gas amount: both recoveries are plain ecrecover calls in Solidity 0.6, which forward all gas.
- Ruled out: the five other addresses running this code are separate rows and are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

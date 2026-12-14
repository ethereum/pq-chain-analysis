---
id: mrs-95324ae4-signed-shortcut-lost
format: 2
title: Miras token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95324ae4b5d91c7444868228e10faa7fa9fbe48a'
  name: MRS
  code: verified
  code_url: https://etherscan.io/address/0x95324ae4b5d91c7444868228e10faa7fa9fbe48a#code
  copies: 1
  admin: '0x824dfce16f665967efb8ae37dd1d110a85c78393'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly, since permit stops accepting their
  signatures.
evidence_level: source
checks:
- id: ecdsa
  source: '0x95324ae4b5d91c7444868228e10faa7fa9fbe48a'
  file: MRS.sol
  line: 201
  has: address recovered = ecrecover(digest, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x95324ae4b5d91c7444868228e10faa7fa9fbe48a'
  file: MRS.sol
  line: 202
  has: 'require(recovered != address(0) && recovered == owner_, "Permit: invalid signature");'
  says: the recovered address must be nonzero and equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: set-allowance
  source: '0x95324ae4b5d91c7444868228e10faa7fa9fbe48a'
  file: MRS.sol
  line: 205
  has: allowance[owner_][spender] = value;
  says: on a match permit sets the holder's allowance for the spender
  for:
  - evidence-1
  - what
  - whose
- id: approve
  source: '0x95324ae4b5d91c7444868228e10faa7fa9fbe48a'
  file: MRS.sol
  lines:
  - 135
  - 136
  has: allowance[msg.sender][spender] = value;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x95324ae4b5d91c7444868228e10faa7fa9fbe48a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector, so a holder with code is not asked another
    way
  for:
  - what
- id: supply
  call: '0x95324ae4b5d91c7444868228e10faa7fa9fbe48a'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000'
  says: the supply is 1,000 MRS
  for:
  - evidence-3
- id: owner
  call: '0x95324ae4b5d91c7444868228e10faa7fa9fbe48a'
  fn: owner()(address)
  is: '0x824dfce16f665967efb8ae37dd1d110a85c78393'
  says: the token's owner
  for:
  - evidence-3
- id: owner-bal
  call: '0x95324ae4b5d91c7444868228e10faa7fa9fbe48a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x824dfce16f665967efb8ae37dd1d110a85c78393'
  is: '800000000000000000000'
  says: the owner holds 800 MRS
  for:
  - evidence-3
- id: owner-eoa
  code: '0x824dfce16f665967efb8ae37dd1d110a85c78393'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-3
- id: cap-unset
  call: '0x95324ae4b5d91c7444868228e10faa7fa9fbe48a'
  fn: cap()(uint256)
  is: 0
  says: the supply cap is unset (0 means no cap)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-95324ae4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Miras (MRS) token: its permit recovers only the holder''s ECDSA signature (MRS.sol 201-205),
    and approve and increaseAllowance stay open with no signature. 1,000 MRS in supply; the owner (no code) holds
    800. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: MRS.sol:169-207 confirms live ECDSA-only permit; approve preserves direct allowances, pinned reads confirm supply and owner facts, and no duplicate is filed."
  claims: "41aa480653076d7180b872d3031edd2d5749948283bf7835ddc3c9d41fe737e8"
related: []
---

## What happens

The Miras (MRS) token's permit sets an allowance when an ECDSA signature recovers to the holder. A holder whose account takes real code no longer passes that check; an EIP-7702 delegation keeps working. That holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x95324ae4b5d91c7444868228e10faa7fa9fbe48a#code) recovers the signature with ECDSA, requires it to equal the holder, then sets the allowance.
- [approve](https://etherscan.io/address/0x95324ae4b5d91c7444868228e10faa7fa9fbe48a#code) sets the same allowance for the caller with no signature.
- The [supply](https://etherscan.io/token/0x95324ae4b5d91c7444868228e10faa7fa9fbe48a) is 1,000 MRS; the owner, an account without code, holds 800.

## Reviewer notes

### Mechanism

permit (lines 169-207) checks the deadline, v and the low-s bound, builds the EIP-712 digest with the holder's nonce, recovers it with ecrecover (line 201) and requires the result to be nonzero and equal to owner_ (line 202). It then bumps the nonce and writes allowance[owner_][spender] (lines 204-205). Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, the recovered address reads as zero and the require reverts. approve (lines 135-139), increaseAllowance and decreaseAllowance write the same allowance for msg.sender with no signature, so the holder keeps the act by a direct call. At the block the supply is 1,000 MRS, the cap is unset, and the owner 0x824dfce16f665967efb8ae37dd1d110a85c78393 is an account without code holding 800 MRS; who holds the other 200 needs Transfer logs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b, and permit has no code-size branch (lines 169-207).
- Ruled out: a fault that breaks with nobody migrating: permit forwards all gas to the precompile (a plain ecrecover call, line 201), so the higher recovery cost fixes no gas amount here.
- Ruled out: a proxy or other code: the tool found the EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty, and the verified source is this token itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

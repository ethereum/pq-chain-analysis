---
id: aquatoken-d34a2400-signed-shortcut-lost
format: 2
title: Aqua holders lose permit and signed transfer when their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the signed shortcut only by moving its own account to real code; the direct call stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd34a24006b862f4e9936c506691539d6433ad297'
  name: AquaToken
  code: verified
  code_url: https://etherscan.io/address/0xd34a24006b862f4e9936c506691539d6433ad297#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Stop relying on permit and signed transfers before moving a holding account to real code; call approve and
  transfer directly.
evidence_level: source
checks:
- id: ecrecover
  source: '0xd34a24006b862f4e9936c506691539d6433ad297'
  file: contracts/AquaToken.sol
  line: 65
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: every signature the token checks is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd34a24006b862f4e9936c506691539d6433ad297'
  file: contracts/AquaToken.sol
  line: 66
  has: recoveredAddress == signer
  says: the recovered address must be non-zero and equal to the owner the call names, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0xd34a24006b862f4e9936c506691539d6433ad297'
  file: contracts/AquaToken.sol
  line: 170
  has: _validateSignedData(owner, encodeData, v, r, s);
  says: permit sets the allowance only on the named owner's signature
  for:
  - action
  - what
- id: twa
  source: '0xd34a24006b862f4e9936c506691539d6433ad297'
  file: contracts/AquaToken.sol
  line: 193
  has: _validateSignedData(from, encodeData, v, r, s);
  says: transferWithAuthorization moves the tokens only on the named sender's signature
  for:
  - action
  - what
- id: approve
  source: '0xd34a24006b862f4e9936c506691539d6433ad297'
  file: contracts/AquaToken.sol
  lines:
  - 130
  - 133
  has: _approve(msg.sender, spender, value)
  says: approve sets the caller's own allowance on a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0xd34a24006b862f4e9936c506691539d6433ad297'
  file: contracts/AquaToken.sol
  lines:
  - 139
  - 142
  has: _transfer(msg.sender, to, value)
  says: transfer moves the caller's own tokens on a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: no-erc1271
  selector: '0xd34a24006b862f4e9936c506691539d6433ad297'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the token never asks a signer's contract through the final ERC-1271 interface
  for:
  - evidence-1
- id: supply
  call: '0xd34a24006b862f4e9936c506691539d6433ad297'
  fn: totalSupply()(uint256)
  is: '1403855868781333880693224815'
  says: about 1.4 billion AQUA (18 decimals) was in supply at the block
  for:
  - evidence-2
- id: code
  code: '0xd34a24006b862f4e9936c506691539d6433ad297'
  is: contract
  bytes: 11145
  says: 'the address runs the token''s own 11,145-byte contract: no proxy, no delegation'
  for:
  - notes
- id: valid-sig
  call: '0xd34a24006b862f4e9936c506691539d6433ad297'
  data: '0xd505accf0000000000000000000000005a776c128d032328278f1c039faae038849fb1ad000000000000000000000000d34a24006b862f4e9936c506691539d6433ad2970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cf85e694486eafce8758c1e790f5f2c4efc2c3bf1b83dec85c0cac61bf07d01b91f9cf76509ec20224b34cb98019f3af12243daea4666385b87b4e2835f664df9'
  from: '0x00000000000000000000000000000000000dEaD0'
  is: 0x
  says: a permit signed off chain with a fresh holder key over the contract's own domain succeeds when an unrelated
    address submits it
  for:
  - what
- id: erc1271-absent
  call: '0xd34a24006b862f4e9936c506691539d6433ad297'
  data: '0x1626ba7edd5f4a40891243106ad927058f4519a6fd2037f7356b0a02219316326a4f20250000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000003c19457468657265756d205369676e6564204d6573736167653a0a3332dd5f4a40891243106ad927058f4519a6fd2037f7356b0a02219316326a4f202500000000'
  reverts: true
  says: 'calling ERC-1271 isValidSignature on the contract reverts: the code has no contract-wallet path'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d34a2400, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-102, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Aqua (AQUA token): a holder approves or moves tokens with an ECDSA signature via permit and transferWithAuthorization.
    INFORMATIONAL PQ-19 migration notice: a holder whose account takes real code loses both signed paths, direct
    approve and transfer still work and an EIP-7702 delegation recovers them, so nothing is locked (fix: approve
    and transfer directly or keep the delegation). Corrections per the lead''s ruling in PR #2756: added the attempts
    as checks — valid-sig (a fresh valid permit succeeds at block 26438999) and erc1271-absent (an ERC-1271 isValidSignature
    call reverts) — wired into what[0] and what[1]. Refuter agreed on every part.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The two source checks pin every signature path to ECDSA recovery against the holder the call names, permit and transferWithAuthorization are the only signature-taking functions, and the direct approve/transfer checks show the same act stays open. The two new checks execute both sides: a fresh valid permit succeeds from an unrelated sender and the ERC-1271 isValidSignature call reverts. Supply (about 1.4 billion AQUA) is read at the block and matches evidence-2 and the notes; header facts re-read clean."
  claims: "93877aa90e42e16de2582ae1cb9f2a135e8b7e622835136f20097ba43a0d5c51"
related: []
---

## What happens

A holder can approve a spender or move AQUA with an ECDSA signature: permit, transferWithAuthorization. A holder whose account takes real code loses both: the recovery returns nothing and the calls revert; an EIP-7702 delegation recovers. Direct approve and transfer still work, so nothing is locked.

## Evidence

- Lines 65-66 of the [verified source](https://etherscan.io/address/0xd34a24006b862f4e9936c506691539d6433ad297#code) recover every signature with ECDSA and require the holder's own address; no ERC-1271 fallback.
- About 1.4 billion AQUA was in supply at the block ([token page](https://etherscan.io/token/0xd34a24006b862f4e9936c506691539d6433ad297)).

## Reviewer notes

### Mechanism

permit (lines 157-173) and transferWithAuthorization (lines 175-199) are the only two functions that take a signature. Both pass it to _validateSignedData (lines 57-67), which builds the EIP-712 digest with the token's domain separator, recovers an address with ecrecover, and requires it to be non-zero and equal to the signer argument: the owner named in the permit call (line 170) or the from address named in the transferWithAuthorization call (line 193). On a match, permit sets the allowance (line 172) and transferWithAuthorization marks the nonce used and moves the tokens (lines 195-198). Under EIP-8151, ecrecover returns nothing when the recovered account has real code, so the require on line 66 reverts and both signed paths stop for that holder; an account holding an EIP-7702 delegation still recovers. The same act stays open without a signature: approve (lines 130-133) sets the caller's own allowance, transfer (lines 139-142) moves the caller's own tokens, and transferFrom (lines 144-155) works against a set allowance. The token is its own contract, not a proxy, and its code defines no upgrade function and no call to a signer's contract, so the signed paths cannot gain a fallback; about 1,403,855,868.78 AQUA (18 decimals) existed in supply at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for accounts with code: the final ERC-1271 selector is absent from the runtime code, and the source defines no call to a signer's contract.
- Ruled out: a second signed path or an owner override: the source holds a single ecrecover, used only by _validateSignedData, and no other function takes v, r, s.
- Ruled out: a proxy or an upgrade path behind a live implementation: the address runs the token's own 11,145-byte code, and the source defines no function that changes it.
- Ruled out: a closed or paused state: the source defines no pause, and permit and transferWithAuthorization are callable by anyone at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

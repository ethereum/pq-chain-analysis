---
id: zero-b0ed33f7-signed-shortcut-lost
format: 2
title: ZERO holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve and transfer still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0ed33f79d89541dfdcb04a8f04bc2c6be025ecc'
  name: Zero
  project: zeroliquid
  code: verified
  code_url: https://etherscan.io/address/0xb0ed33f79d89541dfdcb04a8f04bc2c6be025ecc#code
  copies: 2
  family: 9ab9e9688ef35f2d9bcd16d19ea39986
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell holders that permit and signed transfers stop once their account takes real code; approve and transfer
  still work.
evidence_level: source
checks:
- id: recover
  source: '0xb0ed33f79d89541dfdcb04a8f04bc2c6be025ecc'
  file: src/Zero.sol
  lines:
  - 47
  - 48
  has: recoveredAddress != address(0) && recoveredAddress == signer
  says: the ecrecover result must equal the named signer, with no ERC-1271 alternative
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0xb0ed33f79d89541dfdcb04a8f04bc2c6be025ecc'
  file: src/Zero.sol
  lines:
  - 74
  - 78
  has: _validateSignedData(owner, encodeData, v, r, s);
  says: permit approves a spender for the owner after the signature check
  for:
  - action
  - evidence-1
  - what
- id: twa
  source: '0xb0ed33f79d89541dfdcb04a8f04bc2c6be025ecc'
  file: src/Zero.sol
  lines:
  - 100
  - 105
  has: _validateSignedData(from, encodeData, v, r, s);
  says: transferWithAuthorization moves the holder's tokens after the signature check
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0xb0ed33f79d89541dfdcb04a8f04bc2c6be025ecc'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0xb0ed33f79d89541dfdcb04a8f04bc2c6be025ecc'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 113
  - 115
  has: _transfer(owner, to, amount);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - justification
  - what
  - whose
- id: mint
  source: '0xb0ed33f79d89541dfdcb04a8f04bc2c6be025ecc'
  file: src/Zero.sol
  line: 41
  has: _mint(addresses[i], amounts[i]);
  says: the supply is minted to holders' addresses, so the tokens are the holders'
  for:
  - whose
- id: name
  source: '0xb0ed33f79d89541dfdcb04a8f04bc2c6be025ecc'
  file: src/Zero.sol
  line: 35
  has: ERC20("ZeroLiquid", "ZERO")
  says: the token is ZeroLiquid's ZERO
  for:
  - project
- id: supply
  call: '0xb0ed33f79d89541dfdcb04a8f04bc2c6be025ecc'
  fn: totalSupply()(uint256)
  is: '66551080327442716049382717'
  says: about 66.55 million ZERO exist at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b0ed33f7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ZeroLiquid ZERO token: permit and transferWithAuthorization (Zero.sol 45-49) accept a signature
    only when ecrecover returns the named holder, with no ERC-1271 path; direct approve and transfer keep working.
    A holder whose account takes real code loses only the signed paths. Re-rated LOW to INFORMATIONAL PQ-19. Not
    a proxy, no owner; about 66.55 million unpriced ZERO held by users. Project zeroliquid from the constructor''s
    ERC20("ZeroLiquid", "ZERO") line. Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: permit and transferWithAuthorization accept only an ecrecover result equal to the holder, no ERC-1271 path; approve and transfer are direct. The project rests on the verified constructor line naming ZeroLiquid. INFORMATIONAL PQ-19 fits."
  claims: "0f828d784e5fdb433813870723314a8bf1cf88e70c3b28d78df474d917316690"
related: []
---

## What happens

The ZeroLiquid token lets a holder approve a spender or send tokens with an ECDSA signature that anyone can submit. A holder whose account takes real code loses that signed path; an EIP-7702 delegation keeps working, and direct approve and transfer calls still work.

## Evidence

- [_validateSignedData](https://etherscan.io/address/0xb0ed33f79d89541dfdcb04a8f04bc2c6be025ecc#code) requires the ecrecover result to equal the named holder, for permit and transferWithAuthorization.

## Reviewer notes

### Mechanism

permit (Zero.sol lines 61-79) and transferWithAuthorization (lines 81-106) build an EIP-712 digest and call _validateSignedData (lines 45-49), which runs ecrecover and requires the result to be non-zero and equal to the owner or from argument; then _approve or _transfer runs. There is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an account with real code, so these calls revert for such a holder. The inherited OpenZeppelin ERC20 approve (line 136) and transfer (line 113) act for msg.sender with no signature, so the same acts stay open by a direct call. The contract has no owner, no proxy and no upgrade path; the supply was minted in the constructor to listed addresses.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: _validateSignedData (lines 45-49) has only ecrecover.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin, which forwards the remaining gas; the scanner found no gas constant.
- Ruled out: a signature held by another party and checked later: permit and transferWithAuthorization act at once when submitted; nothing is stored for a later check.
- Ruled out: the address not in use: totalSupply is about 66.55 million ZERO at the block and the dossier lists 9 calls in the 90 days before it. One other address runs the same code; it is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

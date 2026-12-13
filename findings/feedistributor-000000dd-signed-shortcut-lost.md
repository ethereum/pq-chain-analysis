---
id: feedistributor-000000dd-signed-shortcut-lost
format: 2
title: Fee distributor's signed claim-lock opt-in stops for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a signed setting stops for holders whose accounts take real code; the direct call still sets
  it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000dd5e3922232566fdac8cb8bf4e7e4b70e8'
  name: FeeDistributor
  code: verified
  code_url: https://etherscan.io/address/0x000000dd5e3922232566fdac8cb8bf4e7e4b70e8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2254
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Turn the only-caller option on or off with a direct setOnlyCallerCheck call instead of a signature after
  moving to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x000000dd5e3922232566fdac8cb8bf4e7e4b70e8'
  file: src/lib/EOASignaturesValidator.sol
  lines:
  - 95
  - 98
  has: recoveredAddress == account
  says: the signature is recovered with ecrecover and must equal the named account
  for:
  - evidence-1
  - justification
  - what
- id: signed
  source: '0x000000dd5e3922232566fdac8cb8bf4e7e4b70e8'
  file: src/lib/OptionalOnlyCaller.sol
  lines:
  - 42
  - 46
  has: _ensureValidSignature(user, structHash, signature, INVALID_SIGNATURE_ERROR);
  says: the signed function sets the user's only-caller flag after checking the user's signature
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x000000dd5e3922232566fdac8cb8bf4e7e4b70e8'
  file: src/lib/OptionalOnlyCaller.sol
  lines:
  - 38
  - 40
  has: _setOnlyCallerCheck(msg.sender, enabled);
  says: the same flag can be set by a direct call for the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x000000dd5e3922232566fdac8cb8bf4e7e4b70e8'
  file: src/lib/OptionalOnlyCaller.sol
  lines:
  - 57
  - 63
  has: if (msg.sender != user) {
  says: when the flag is set, only the user may call the claim functions for itself
  for:
  - what
- id: holders
  source: '0x000000dd5e3922232566fdac8cb8bf4e7e4b70e8'
  file: src/FeeDistributor.sol
  lines:
  - 32
  - 33
  has: Distributes any tokens transferred to the contract
  says: the contract distributes the tokens it receives among vetoken holders
  for:
  - what
  - whose
- id: payout
  source: '0x000000dd5e3922232566fdac8cb8bf4e7e4b70e8'
  file: src/FeeDistributor.sol
  line: 400
  has: token.safeTransfer(user, amount);
  says: a claim pays the user's share to the user
  for:
  - whose
- id: sel
  selector: '0x000000dd5e3922232566fdac8cb8bf4e7e4b70e8'
  fn: setOnlyCallerCheckWithSignature(address,bool,bytes)
  says: the deployed code has the signed function
  for:
  - notes
- id: cursor
  call: '0x000000dd5e3922232566fdac8cb8bf4e7e4b70e8'
  fn: getTimeCursor()(uint256)
  is: '1791417600'
  says: the distributor was checkpointed into October 2026
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-000000dd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FeeDistributor: a holder turns on caller-only claims by ECDSA signature or by a direct setOnlyCallerCheck
    call; only the signed route stops if the holder''s account takes real code, nothing locks. INFORMATIONAL PQ-19
    notice, not LOW. The old note''s solmate permit does not apply (ERC20 imported only as a type). Refuter agreed.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setOnlyCallerCheckWithSignature needs ecrecover == user with no ERC-1271 (EOASignaturesValidator.sol:95-98); setOnlyCallerCheck (OptionalOnlyCaller.sol:38-40) sets the same flag for the caller."
  claims: "e0828e7c98c2ea7f74e81729abaf4afc5f432cffa4aae76bc688d577f1f1c71b"
related: []
---

## What happens

This contract shares the tokens it receives among vetoken holders, and a holder can choose that only it may claim its share. A signed request can set it, but stops counting for a holder whose account takes real code; an EIP-7702 delegation keeps working. The holder can still set it by a direct call.

## Evidence

- [setOnlyCallerCheckWithSignature](https://etherscan.io/address/0x000000dd5e3922232566fdac8cb8bf4e7e4b70e8#code) accepts only an ECDSA signature recovering to the named user; setOnlyCallerCheck sets it for the caller.

## Reviewer notes

### Mechanism

setOnlyCallerCheckWithSignature (OptionalOnlyCaller, lines 42-46) builds an EIP-712 hash over the user, the flag and the user's nonce and calls _ensureValidSignature, which recovers it with ecrecover and requires the recovered address to equal the user, not zero (EOASignaturesValidator, lines 95-98); there is no ERC-1271 branch. setOnlyCallerCheck (lines 38-40) sets the same flag for msg.sender. The flag is read by _verifyCaller (lines 57-63), the optionalOnlyCaller modifier on claimToken and claimTokens: when set, only the user may claim. Claims always pay the user (FeeDistributor line 400). No other function in the contract recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user with code: _isValidSignature (lines 73-99) compares the recovered address only.
- Ruled out: a lock of funds: the signature only sets an opt-in flag; claims pay the user whoever calls, and the user can call directly.
- Ruled out: a break with nobody migrating: the recovery is a plain ecrecover with all gas forwarded, and the dossier lists no replay.
- Ruled out: a dormant contract: the global time cursor reads 1791417600 (early October 2026) at the block, and the dossier records one call in the last 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: eng402-775a91df-signed-shortcut-lost
format: 2
title: ENG402 holders whose accounts take real code lose signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only signed transfers stop for a holder that moves to real code; direct transfer and approve keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x775a91df9d6a6dbf57c2b49d450d73ef8f7cca42'
  name: ENG402
  code: verified
  code_url: https://etherscan.io/address/0x775a91df9d6a6dbf57c2b49d450d73ef8f7cca42#code
  copies: 2
  family: 943f0802e79edbc8996e1019793bc59d
  upgradeable: 'no'
  admin: '0x9d67aa1179f0c7dcd0147ba8e3e93b0b67f9de27'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that signed transfers stop once their account takes real code; direct transfer and approve
  keep working.
evidence_level: source
checks:
- id: recover
  source: '0x775a91df9d6a6dbf57c2b49d450d73ef8f7cca42'
  file: ENG402.sol
  line: 6199
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: the authorization's signer is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x775a91df9d6a6dbf57c2b49d450d73ef8f7cca42'
  file: ENG402.sol
  line: 6200
  has: if (signer != expectedSigner) revert InvalidSigner(signer, expectedSigner);
  says: the recovered address must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twa
  source: '0x775a91df9d6a6dbf57c2b49d450d73ef8f7cca42'
  file: ENG402.sol
  lines:
  - 6128
  - 6130
  has: _transfer(from, to, value);
  says: transferWithAuthorization checks the holder's signature, then moves the holder's tokens
  for:
  - what
- id: transfer
  source: '0x775a91df9d6a6dbf57c2b49d450d73ef8f7cca42'
  file: ENG402.sol
  lines:
  - 4570
  - 4573
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x775a91df9d6a6dbf57c2b49d450d73ef8f7cca42'
  file: ENG402.sol
  lines:
  - 4593
  - 4597
  has: _approve(owner, spender, value);
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x775a91df9d6a6dbf57c2b49d450d73ef8f7cca42'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: supply
  call: '0x775a91df9d6a6dbf57c2b49d450d73ef8f7cca42'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: 10,000 ENG402 exist at the block
  for:
  - notes
- id: mints
  call: '0x775a91df9d6a6dbf57c2b49d450d73ef8f7cca42'
  fn: mintCount()(uint256)
  is: '1'
  says: one of the allowed mints has been made
  for:
  - notes
- id: pool
  call: '0x775a91df9d6a6dbf57c2b49d450d73ef8f7cca42'
  fn: liquidityDeployed()(bool)
  is: 'false'
  says: the liquidity pool is not deployed at the block
  for:
  - notes
- id: name
  call: '0x775a91df9d6a6dbf57c2b49d450d73ef8f7cca42'
  fn: name()(string)
  is: ENG402
  says: the token's name is ENG402
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-775a91df, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: ENG402 EIP-3009 transfer/receive/cancelAuthorization ECDSA-only, transfer and approve
    open. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: eng402-775a91df-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "a7dbb378bb76a66c806084eb681d06923b51ace6a96ba13265dd0be45598f5bf"
related: []
---

## What happens

The ENG402 token lets a holder move tokens with an ECDSA-signed authorization that anyone can submit. A holder whose account takes real code can no longer sign these; an EIP-7702 delegation keeps working. Direct transfer and approve still work for that holder.

## Evidence

- [_requireValidSignature](https://etherscan.io/address/0x775a91df9d6a6dbf57c2b49d450d73ef8f7cca42#code) recovers the signer with ECDSA and requires it to equal the token holder.
- [transfer](https://etherscan.io/address/0x775a91df9d6a6dbf57c2b49d450d73ef8f7cca42#code) moves the caller's own tokens with no signature.

## Reviewer notes

### Mechanism

transferWithAuthorization and receiveWithAuthorization (EIP-3009) check the time window (_validateTimeframe), mark the nonce used (_useAuthorization), then call _requireValidSignature, which hashes the EIP-712 struct, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover with all remaining gas) and reverts unless it equals `from`; then _transfer moves the tokens. receiveWithAuthorization also requires `to == msg.sender`. cancelAuthorization uses the same check. No pause flag, role or ERC-1271 path sits on this path. Under EIP-8151 a holder with real code no longer recovers, so its signed authorizations fail; the inherited ERC20 transfer, approve and transferFrom move the same tokens with no signature. At the block 10,000 ENG402 exist (one mint of 50,000 allowed) and the liquidity pool is not deployed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: _requireValidSignature (lines 6194-6201) has none, and the runtime code holds no isValidSignature selector 0x1626ba7e.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin (line 434), which forwards all gas.
- Ruled out: a pause or role on the signed path: none between the entry points and the recovery (lines 6111-6201).
- Ruled out: cancelAuthorization without a direct counterpart: once the holder's account has real code its outstanding authorizations no longer recover, so nothing is left to cancel.
- Ruled out: a rated issue: the signature is checked in the same call that uses it, so no other party relies on it later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

---
id: axstoken-5da7b2b8-signed-shortcut-lost
format: 2
title: AxsToken permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit shortcut is lost; holders keep approve by direct call, and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5da7b2b8898214bb3c96d248fc0cfa7ca4ed58c4'
  name: AxsToken
  code: verified
  code_url: https://etherscan.io/address/0x295e53b5b88afcf8a7e276564197005fe4bdbe13#code
  proxy_of: '0x295e53b5b88afcf8a7e276564197005fe4bdbe13'
  copies: 1
  upgradeable: 'yes'
  admin: '0x12db2ded7abc007bfe5caaa7fbaae478cee88802'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by direct call, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x295e53b5b88afcf8a7e276564197005fe4bdbe13'
  file: lib/openzeppelin-contracts-upgradeable-v5/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires the holder and approves the spender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x295e53b5b88afcf8a7e276564197005fe4bdbe13'
  file: lib/openzeppelin-contracts-v5/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x295e53b5b88afcf8a7e276564197005fe4bdbe13'
  file: lib/openzeppelin-contracts-upgradeable-v5/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the allowance for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x5da7b2b8898214bb3c96d248fc0cfa7ca4ed58c4'
  fn: owner()(address)
  is: '0x12db2ded7abc007bfe5caaa7fbaae478cee88802'
  says: the proxy is initialized and has an owner, so the address is in use
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5da7b2b8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AxsToken proxy: permit is ECDSA only, beside approve for the caller; initialized with an owner.
    Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed; no correction
    by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must be the holder (permit, ecrecover); approve sets the same allowance (approve); initialized with an owner (owner)"
  claims: "1b875d4998dba07611bf37d562dd4bb7b4477719a3de787375744618749673a7"
related: []
---

## What happens

This token takes an EIP-2612 permit, an ECDSA signature by which a holder approves a spender without sending a transaction. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve by direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x295e53b5b88afcf8a7e276564197005fe4bdbe13#code) recovers the signer with ECDSA and requires it to be the holder; approve sets the same allowance for the caller.

## Reviewer notes

### Mechanism

The proxy delegates to AxsToken, an upgradeable ERC-20 and LayerZero OFT. permit (ERC20PermitUpgradeable, lines 47-70) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer through ECDSA.recover, which calls the ecrecover precompile (ECDSA.sol line 190), requires it to equal the owner argument, and calls _approve. approve (ERC20Upgradeable, lines 143-147) calls the same _approve for the caller. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it; approve keeps working. The proxy is initialized and has an owner at the block, so the address is in use.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20PermitUpgradeable lines 64-67).
- Ruled out: a pause or blacklist guard on permit: _update and _spendAllowance carry them, and permit reaches only _approve, which AxsToken does not override.
- Ruled out: another recovery in AxsToken or its OFT code: the only ECDSA.recover call in the verified source is in permit.
- Ruled out: a rated issue: OpenZeppelin ECDSA forwards all gas to the precompile, and permit checks the signature in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

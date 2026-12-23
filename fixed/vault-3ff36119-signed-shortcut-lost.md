---
id: vault-3ff36119-signed-shortcut-lost
format: 2
title: sinvUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ff361197036ae1d24b939146d8a449a80f8427d'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x3ff361197036ae1d24b939146d8a449a80f8427d#code
  copies: 7
  family: c10e21864b0e2ca998f835f5aae867fc
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x3ff361197036ae1d24b939146d8a449a80f8427d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3ff361197036ae1d24b939146d8a449a80f8427d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-fn
  selector: '0x3ff361197036ae1d24b939146d8a449a80f8427d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x3ff361197036ae1d24b939146d8a449a80f8427d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x3ff361197036ae1d24b939146d8a449a80f8427d'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x3ff361197036ae1d24b939146d8a449a80f8427d'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x3ff361197036ae1d24b939146d8a449a80f8427d'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x3ff361197036ae1d24b939146d8a449a80f8427d'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: supply
  call: '0x3ff361197036ae1d24b939146d8a449a80f8427d'
  fn: totalSupply()(uint256)
  is: '279858374958696078736849'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x3ff361197036ae1d24b939146d8a449a80f8427d'
  fn: symbol()(string)
  is: sinvUSD
  says: the token's symbol is sinvUSD
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: solmate permit (ERC20.sol:130,154) uses ecrecover only, no ERC-1271; direct approve (line 68) remains, matching PQ-19."
  claims: "9d9b9606dce17684fb114c331a6ef51e24958fcd23b0d7de880f5acca191c8c0"
related: []
---

## What happens

The sinvUSD vault lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3ff361197036ae1d24b939146d8a449a80f8427d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3ff361197036ae1d24b939146d8a449a80f8427d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, line 116) recovers the signer with ecrecover (line 130) and requires it to equal the holder (line 154) before setting the allowance. approve (line 68) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused address: totalSupply() is nonzero at this address.
- Ruled out: the parent card's product: this address is a different deployment (name, symbol and supply differ), so only the code is shared; its state is read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

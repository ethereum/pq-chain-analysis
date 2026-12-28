---
id: viitum-577c454f-signed-shortcut-lost
format: 2
title: VIITUM holders whose accounts take real code lose gasless permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder with real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x577c454f1aa066fd8d42d3c0d4578e5d18d50394'
  name: VIITUM
  code: verified
  code_url: https://etherscan.io/address/0x577c454f1aa066fd8d42d3c0d4578e5d18d50394#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa19c25d29e9b5f59a0ab7dd70d0109e022d14584'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve from the holder's own account instead of signing a permit once that account takes real code.
evidence_level: source
checks:
- id: inherits
  source: '0x577c454f1aa066fd8d42d3c0d4578e5d18d50394'
  file: contracts/erc20.sol
  line: 14
  has: contract VIITUM is ERC20, ERC20Burnable, Ownable2Step, ERC20Permit {
  says: the token inherits OpenZeppelin's ERC20Permit
  for:
  - what
- id: permit-recover
  source: '0x577c454f1aa066fd8d42d3c0d4578e5d18d50394'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the holder, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x577c454f1aa066fd8d42d3c0d4578e5d18d50394'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-577c454f, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VIITUM, an ERC-20 token with OpenZeppelin''s ECDSA-only permit. PQ-19, INFORMATIONAL. A direct approve
    gives the same allowance. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit takes only the holder's ECDSA signature, approve sets the same allowance directly, both cited: PQ-19, INFORMATIONAL."
  claims: "6542d8a1a0058637a8148a675403bf9232a766291393b99745503caee19c29a2"
related: []
---

## What happens

VIITUM is an ERC-20 token whose permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call still works.

## Evidence

- [permit](https://etherscan.io/address/0x577c454f1aa066fd8d42d3c0d4578e5d18d50394#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the same allowance by a direct call.

## Reviewer notes

### Mechanism

VIITUM (contracts/erc20.sol line 14) inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol lines 42-65) builds the EIP-712 hash with the holder's nonce, recovers the signer with ECDSA.recover (which calls the ecrecover precompile with all remaining gas, ECDSA.sol line 148) and reverts unless the signer equals the holder; then it sets the allowance. approve (ERC20.sol lines 120-124) sets the same allowance for msg.sender with no signature. Under EIP-8151 a holder whose account has real code no longer recovers, so only its permit stops; under the amended text its wallet can vouch for the signature in the transaction that uses it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit.sol lines 42-65 compare only the recovered address).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover through Solidity with all remaining gas (ECDSA.sol line 148).
- Ruled out: a proxy or an implementation used elsewhere: the tool found no proxy slot and no copies; the owner is 0xa19c25d29e9b5f59a0ab7dd70d0109e022d14584, and minter is unset, which bears on minting only.
- Ruled out: a signature held and rechecked later by another party: a permit acts at once and the holder can already reset the allowance by approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.

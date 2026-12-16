---
id: pump-24575e12-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose the permit shortcut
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
  address: '0x24575e1250467f1a90a1c16f1e921c1674b70e6e'
  name: PUMP
  code: verified
  code_url: https://etherscan.io/address/0x24575e1250467f1a90a1c16f1e921c1674b70e6e#code
  copies: 2
  family: b98822c3928905bea39ac9303b0d791e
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
  bytecode: '0x24575e1250467f1a90a1c16f1e921c1674b70e6e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x24575e1250467f1a90a1c16f1e921c1674b70e6e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x24575e1250467f1a90a1c16f1e921c1674b70e6e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x24575e1250467f1a90a1c16f1e921c1674b70e6e'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x24575e1250467f1a90a1c16f1e921c1674b70e6e'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x24575e1250467f1a90a1c16f1e921c1674b70e6e'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x24575e1250467f1a90a1c16f1e921c1674b70e6e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: match
  source: '0x24575e1250467f1a90a1c16f1e921c1674b70e6e'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x24575e1250467f1a90a1c16f1e921c1674b70e6e'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x24575e1250467f1a90a1c16f1e921c1674b70e6e'
  fn: totalSupply()(uint256)
  is: 20282409603651000000000000000000
  says: the token has a non-zero supply at this address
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
- who: r-24575e12, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC20Permit token at 0x24575e1250467f1a90a1c16f1e921c1674b70e6e: permit recovers the signer with
    ECDSA/ecrecover and requires it to equal the named holder (ERC20Permit.sol lines 49, 64-65); approve sets the
    caller''s own allowance directly (ERC20.sol lines 136-140). A valid permit succeeds at the block and a mismatched
    owner reverts. No ERC-1271 path, no owner, pause or upgrade function, and not a proxy. A holder whose account
    takes real code loses permit, while an EIP-7702 delegation keeps working and direct approve still works. LOW
    -> INFORMATIONAL PQ-19, liveness. totalSupply is 20,282,409,603,651e18; the contract holds no ETH or own tokens.
    The verified contract name is PUMP while on-chain name()/symbol() return DUMP; the card does not name the token.
    The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires equality with the holder, approve sets the caller's allowance directly, no ERC-1271 selector exists, and supply/balances match the node."
  claims: "c5f63862eeb1795642006a8b018dd24a78ad22017695f2ed5dda1b56586bcef8"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x24575e1250467f1a90a1c16f1e921c1674b70e6e#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x24575e1250467f1a90a1c16f1e921c1674b70e6e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol, lines 49-68) checks the deadline, builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 64 and requires signer == owner on line 65 before calling _approve(owner, spender, value) on line 67. ECDSA.recover calls the ecrecover precompile on line 139 of ECDSA.sol. approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, lines 136-140) calls _approve(_msgSender(), spender, amount) with no signature. The code has no ERC-1271 selector and no other function recovers a signature. Under EIP-8151 the recovery returns no address for an account with real code, so permit's comparison fails; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the bytecode, and permit has no code check.
- Ruled out: another signed function left out of this card: the only call to ECDSA.recover in the source is permit, and ECDSA.sol line 139 is its only ecrecover.
- Ruled out: an unused copy: totalSupply() at this address is non-zero at block 26,438,999 (supply check).
- Ruled out: the old row claim was a bulk-placed permit template; this card was read from the verified source and re-checked on the chain at the pinned block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

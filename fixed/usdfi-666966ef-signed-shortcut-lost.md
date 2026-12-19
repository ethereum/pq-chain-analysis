---
id: usdfi-666966ef-signed-shortcut-lost
format: 2
title: USDFI holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x666966ef3925b1c92fa355fda9722899f3e73451'
  name: USDFI
  code: verified
  code_url: https://etherscan.io/address/0x666966ef3925b1c92fa355fda9722899f3e73451#code
  copies: 3
  family: 45203f32cfc62ce75fca073c92a47654
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell USDFI holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0x666966ef3925b1c92fa355fda9722899f3e73451'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0x666966ef3925b1c92fa355fda9722899f3e73451'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x666966ef3925b1c92fa355fda9722899f3e73451'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 136
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allgas
  source: '0x666966ef3925b1c92fa355fda9722899f3e73451'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ecrecover is called with all remaining gas, no fixed amount
  for:
  - notes
- id: roles
  source: '0x666966ef3925b1c92fa355fda9722899f3e73451'
  file: USDFI.sol
  lines:
  - 36
  - 77
  has: onlyRole(CONTROLLER_ROLE)
  says: mint and the supply settings are role-gated calls with no signature
  for:
  - notes
- id: no-1271
  selector: '0x666966ef3925b1c92fa355fda9722899f3e73451'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x666966ef3925b1c92fa355fda9722899f3e73451'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - notes
- id: supply
  call: '0x666966ef3925b1c92fa355fda9722899f3e73451'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply is zero at the block, so no account holds USDFI
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-666966ef, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDFI: OpenZeppelin permit is ECDSA only, beside approve for the caller; no supply at the block,
    and the minter roles are still held. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed.
    The refuter agreed after three reads; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit sets the allowance only when ECDSA recovers the holder, no ERC-1271 (recover, permit, no-1271); approve is direct (approve); supply 0 read (supply)"
  claims: "97ba8a4c184e0191b657890530df5636ec07efbb584d824051b6c298789a7a21"
related: []
---

## What happens

The USDFI token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. At the block no one holds USDFI; its total supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0x666966ef3925b1c92fa355fda9722899f3e73451#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x666966ef3925b1c92fa355fda9722899f3e73451#code) sets the caller's own allowance directly, with no signature.

## Reviewer notes

### Mechanism

USDFI inherits OpenZeppelin v5 ERC20Permit and overrides neither permit nor approve. permit (ERC20Permit.sol, lines 44-67) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 142), reverts unless the signer equals the owner argument, and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20.sol, lines 132-136) sets the caller's own allowance with no signature, so a holder whose account takes real code sets the same allowance by a direct call. The constructor (USDFI.sol, lines 26-34) grants the admin, minter and controller roles; minting is limited by a free-mint allowance the controller sets (lines 36-59). totalSupply at block 26,438,999 is 0, so no account holds USDFI yet; tokens exist only after a minter mints within the free-mint supply the controller adds.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 44-67) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas (ECDSA.sol line 142), no fixed gas amount, and the dossier lists no replays for this code.
- Ruled out: a second signed path: the only recovery in the source is permit; mint, addFreeMintSupply and subFreeMintSupply are role-gated calls with no signature (USDFI.sol lines 36-77).
- Ruled out: implementation code unused on its own: the address is not a proxy and its constructor set its roles at deployment; two other addresses run the same code and are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

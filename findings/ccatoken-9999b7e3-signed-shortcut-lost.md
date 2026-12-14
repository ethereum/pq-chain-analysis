---
id: ccatoken-9999b7e3-signed-shortcut-lost
format: 2
title: CCA token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve() still grants the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9999b7e3cc6979223ff1af980b7d8b90b75d9999'
  name: CCAToken
  code: verified
  code_url: https://etherscan.io/address/0x4987225285a27c182130fb9bf50a979fbe85ebbb#code
  proxy_of: '0x4987225285a27c182130fb9bf50a979fbe85ebbb'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve() instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x4987225285a27c182130fb9bf50a979fbe85ebbb'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x4987225285a27c182130fb9bf50a979fbe85ebbb'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance for the spender
  for:
  - evidence-1
- id: approve
  source: '0x4987225285a27c182130fb9bf50a979fbe85ebbb'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: _approve(owner, spender, value);
  says: approve sets the same allowance with the caller as the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl
  storage: '0x9999b7e3cc6979223ff1af980b7d8b90b75d9999'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004987225285a27c182130fb9bf50a979fbe85ebbb'
  says: the proxy's implementation slot names the CCAToken code
  for:
  - what
- id: zap
  call: '0x9999b7e3cc6979223ff1af980b7d8b90b75d9999'
  fn: zap()(address)
  is: '0x5cc9400ffb4da168cf271e912f589462c3a00d1f'
  says: the proxy was initialized, since initialize sets a nonzero zap
  for:
  - what
- id: supply
  call: '0x9999b7e3cc6979223ff1af980b7d8b90b75d9999'
  fn: totalSupply()(uint256)
  is: 9600147626602357495084241639
  says: tokens have been minted at this address, so it is in use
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
- who: r-9999b7e3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CCAToken proxy: OpenZeppelin permit is ECDSA only, beside approve for the caller; initialized,
    with supply. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed;
    no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must be the owner (permit); approve direct (approve); initialized with supply (zap, supply)"
  claims: "23c2ffa1ddf293e70916cdcc53115a50bb7f0cefa8342b0fa4328871afc4413d"
related: []
---

## What happens

This proxy runs the CCA token, whose holders can grant an allowance with an ECDSA-signed permit. A holder whose account takes real code can no longer sign one; an EIP-7702 delegation keeps working. The holder can still grant the same allowance by calling approve().

## Evidence

- [permit](https://etherscan.io/address/0x4987225285a27c182130fb9bf50a979fbe85ebbb#code) recovers the signer with ECDSA and grants the allowance only when it is the holder.
- [approve](https://etherscan.io/address/0x4987225285a27c182130fb9bf50a979fbe85ebbb#code) grants the same allowance on a direct call from the holder.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation is CCAToken (ERC20PermitUpgradeable, UUPS, Pausable). permit (ERC20PermitUpgradeable.sol, lines 47-70) checks the deadline, hashes the EIP-712 struct with the holder's nonce, recovers the signer with ECDSA.recover (line 64), requires it to equal the owner (line 65) and calls _approve(owner, spender, value) (line 69). approve (ERC20Upgradeable.sol, lines 143-147) calls the same _approve with the caller as owner. _approve does not pass through CCAToken's _update override, so the transfer whitelist and the pause do not guard either path. Under EIP-8151 the recovery fails for a holder whose account has real code, so permit reverts for that holder while approve stays open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20PermitUpgradeable.sol, lines 47-70).
- Ruled out: a re-checked signature: permit uses the signature in the same call that grants the allowance, so nobody relies on it later.
- Ruled out: a lock of funds: no transfer, exchange or burn needs a signature; non-whitelisted holders may send only to the zap, which is unrelated to the signature.
- Ruled out: a pause guard on permit: whenNotPaused guards only exchange and exchangeFrom (CCAToken.sol, lines 59-67).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

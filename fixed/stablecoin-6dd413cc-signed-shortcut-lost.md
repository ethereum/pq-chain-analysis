---
id: stablecoin-6dd413cc-signed-shortcut-lost
format: 2
title: Stablecoin holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6dd413ccf802face8cc2c140c58ac5e421dfe681'
  name: Stablecoin
  code: verified
  code_url: https://etherscan.io/address/0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac#code
  proxy_of: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x6dd413ccf802face8cc2c140c58ac5e421dfe681'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000055e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  says: the proxy runs the Stablecoin implementation
  for:
  - what
- id: initialized
  storage: '0x6dd413ccf802face8cc2c140c58ac5e421dfe681'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy has been initialized, so permit's domain and roles are set here
  for:
  - what
- id: supply
  call: '0x6dd413ccf802face8cc2c140c58ac5e421dfe681'
  fn: totalSupply()(uint256)
  is: 40000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: no-1271
  bytecode: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
- id: permit-body
  source: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: sets-allowance
  source: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - what
- id: approve-body
  source: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-no-pause
  source: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 308
  - 316
  has: $._allowances[owner][spender] = value;
  says: _approve writes the allowance with no pause or blacklist check
  for:
  - notes
- id: pause-on-update
  source: '0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PausableUpgradeable.sol'
  line: 37
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: the pause gates transfers, not approvals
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
- who: r-6dd413cc, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this Stablecoin proxy runs 0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac,
    whose permit checks ECDSA only; approve stays open, and pause and blacklist gate transfers only. Live. The refuter
    agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner (ERC20PermitUpgradeable.sol:66-67), no ERC-1271 selector in code, approve sets caller's allowance (ERC20Upgradeable.sol:155-157)"
  claims: "9605375a39276ed9198435c0cd3a7abdedbd3525441b048cb5264a73e61e24b8"
related: []
---

## What happens

This token lets a holder set an allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x55e77d47fa76eeaa7c209cedd95949fd96d0a4ac#code) sets the caller's own allowance and takes no signature.

## Reviewer notes

### Mechanism

The proxy delegates to the Stablecoin implementation (EIP-1967 slot). permit (ERC20PermitUpgradeable.sol, line 49) checks the deadline, hashes the struct with the holder's next nonce (line 62), recovers the signer with ECDSA (line 66), reverts unless it equals the holder (line 67) and sets the allowance (line 71, _approve in ERC20Upgradeable.sol, lines 308-316). _approve has no pause or blacklist check: those sit in _update (ERC20PausableUpgradeable.sol, line 37; Stablecoin.sol, lines 117-125), which gates transfers, not approvals. So the signed path is live at the block: the proxy is initialized and has a supply. approve (ERC20Upgradeable.sol, lines 155-158) sets the caller's own allowance. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits revert; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor 0b135d3f is in the implementation's code, and permit's lines have no such branch.
- Ruled out: another signed function: permit is the only caller of ECDSA.recover in the implementation's source.
- Ruled out: an implementation not in use here: the proxy's EIP-1967 slot points to it, the proxy is initialized and has a supply.
- Ruled out: a pause or blacklist closing the signed path: _approve checks neither; they gate _update only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

---
id: hypervisor-b62d4803-signed-shortcut-lost
format: 2
title: Holders of this vault share whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb62d4803a769c3ec7fb5bc5b5b6c511c89011abf'
  name: Hypervisor
  code: verified
  code_url: https://etherscan.io/address/0xb62d4803a769c3ec7fb5bc5b5b6c511c89011abf#code
  copies: 8
  family: dc29affdf4368f56ce212826b9fa695b
  upgradeable: 'no'
  admin: '0x29dd400e78b4019004bd1681845197f9d0f41e4a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 95
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xb62d4803a769c3ec7fb5bc5b5b6c511c89011abf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb62d4803a769c3ec7fb5bc5b5b6c511c89011abf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xb62d4803a769c3ec7fb5bc5b5b6c511c89011abf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xb62d4803a769c3ec7fb5bc5b5b6c511c89011abf'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: recover
  source: '0xb62d4803a769c3ec7fb5bc5b5b6c511c89011abf'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb62d4803a769c3ec7fb5bc5b5b6c511c89011abf'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xb62d4803a769c3ec7fb5bc5b5b6c511c89011abf'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 139
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance, with no signature
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0xb62d4803a769c3ec7fb5bc5b5b6c511c89011abf'
  fn: totalSupply()(uint256)
  is: 1412536
  says: 'the vault share has holders at this address: it is in use here'
  for:
  - what
  - whose
- id: vault
  source: '0xb62d4803a769c3ec7fb5bc5b5b6c511c89011abf'
  file: contracts/Hypervisor.sol
  lines:
  - 19
  - 22
  has: fungible liquidity
  says: the token is a share of pooled liquidity
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b62d4803, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hypervisor vault share aUSDC-USDT (verified, in use, supply 1,412,536): permit (OpenZeppelin
    4.9) checks ECDSA only against the holder, no ERC-1271; direct approve stays open. PQ-19, INFORMATIONAL (re-rated
    from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer == owner (ERC20Permit.sol:64-65), no 1271 selector in code; approve (ERC20.sol:136) stays a direct path, as PQ-19 defines"
  claims: "b03c081b494edbc537d4241fcdfcde3e5f583f9cec6279e2ed2d689b491b5b6d"
related: []
---

## What happens

This liquidity vault share lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb62d4803a769c3ec7fb5bc5b5b6c511c89011abf#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb62d4803a769c3ec7fb5bc5b5b6c511c89011abf#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin 4.9 ERC20Permit, line 49) builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 64 and requires it to equal the holder on line 65 before setting the allowance on line 67. approve (ERC20.sol, line 136) sets the caller's own allowance with no signature. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so that holder's permits are refused; a delegated account still recovers. The vault's deposit and withdraw take no signature (deposit is gated to the whitelisted address, withdraw requires from == msg.sender).

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector is in the runtime code, and the permit source (lines 49-68) has no such branch.
- Ruled out: another signed function: Hypervisor.sol has no recovery; only ERC20Permit.permit calls ECDSA.recover.
- Ruled out: an unused address: totalSupply() is 1,412,536 base units and getTotalAmounts() returns 0 and 1,428,783 at the block, so the vault is in use here.
- Ruled out: the other seven addresses running this code: each is its own row; this card states only this address's state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

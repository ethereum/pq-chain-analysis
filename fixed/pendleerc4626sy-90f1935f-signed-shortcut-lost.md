---
id: pendleerc4626sy-90f1935f-signed-shortcut-lost
format: 2
title: SY-sDAI holders whose accounts take real code lose permit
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
  address: '0x90f1935f733dd8826dca2bd01ccfc600f20e978e'
  name: PendleERC4626SY
  code: verified
  code_url: https://etherscan.io/address/0x90f1935f733dd8826dca2bd01ccfc600f20e978e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 14931
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x90f1935f733dd8826dca2bd01ccfc600f20e978e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x90f1935f733dd8826dca2bd01ccfc600f20e978e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x90f1935f733dd8826dca2bd01ccfc600f20e978e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x90f1935f733dd8826dca2bd01ccfc600f20e978e'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: recover
  source: '0x90f1935f733dd8826dca2bd01ccfc600f20e978e'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x90f1935f733dd8826dca2bd01ccfc600f20e978e'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 54
  has: require(signer == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x90f1935f733dd8826dca2bd01ccfc600f20e978e'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  line: 135
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) {
  says: approve is a direct call that sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x90f1935f733dd8826dca2bd01ccfc600f20e978e'
  fn: totalSupply()(uint256)
  is: '12626444054690226996228'
  says: the token has a supply at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-90f1935f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY-sDAI (verified, not a proxy): permit recovers an ECDSA signer and requires it to equal
    the holder (PendleERC20Permit.sol 53-54), no ERC-1271, approve open; in use (13 calls in 90 days); whose and
    project left empty. INFORMATIONAL PQ-19; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and requires signer==owner (PendleERC20Permit.sol:53-54); no 1271 selector in code; direct approve remains; all checks ok."
  claims: "efb8725ea1436f26c9d4df69cc8c512c44c7f85d60890b62a4239b5ae4d8448b"
related: []
---

## What happens

The SY-sDAI token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x90f1935f733dd8826dca2bd01ccfc600f20e978e#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x90f1935f733dd8826dca2bd01ccfc600f20e978e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

PendleERC20Permit.permit (contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol, lines 36-57) builds the digest, recovers the signer with ECDSA.recover (line 53) and requires it to equal the owner argument (line 54) before calling _approve. PendleERC20.approve (PendleERC20.sol, line 135) sets the caller's own allowance. Neither isValidSignature selector is in the runtime code, so an owner with real code is never asked. Under EIP-8151 the recovery returns nothing for such an account, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the runtime code and permit has no such branch (lines 36-57).
- Ruled out: another signed function: the only ECDSA.recover in the Pendle sources is in permit (the other recovery is the OpenZeppelin ERC20Permit copy, which SYBase does not inherit: SYBase.sol line 15 inherits PendleERC20Permit).
- Ruled out: a pause closing permit: permit has no whenNotPaused modifier; paused() is false at the block.
- Ruled out: an unused address: totalSupply() is 12,626 SY-sDAI at the block and 13 calls reached the address in the 90 days before it.
- Ruled out: an upgrade path: the address is not a proxy (full code at the address, no implementation slot), so the permit logic is fixed.
- Ruled out: a rated issue beside the notice: no recovery with a fixed gas amount, no replay in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

---
id: liquiditygaugev6-eb15909c-signed-shortcut-lost
format: 2
title: Curve PYUSDUSDS gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb15909cba81c1c1e052ac23d12276bb493d7807'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xeb15909cba81c1c1e052ac23d12276bb493d7807#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to set gauge allowances with approve instead of permit once their account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xeb15909cba81c1c1e052ac23d12276bb493d7807'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose recovered signer equals the owner it names
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-nonzero
  source: '0xeb15909cba81c1c1e052ac23d12276bb493d7807'
  file: LiquidityGaugeV6.vy
  line: 558
  has: assert _owner != empty(address)
  says: the owner a permit names cannot be the zero address the empty answer decodes to
  for:
  - what
- id: sets-allowance
  source: '0xeb15909cba81c1c1e052ac23d12276bb493d7807'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a permit whose signer matches sets the named owner's allowance
  for:
  - what
- id: approve
  source: '0xeb15909cba81c1c1e052ac23d12276bb493d7807'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0xeb15909cba81c1c1e052ac23d12276bb493d7807'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: erc1271-final
  bytecode: '0xeb15909cba81c1c1e052ac23d12276bb493d7807'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no final ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-1
- id: erc1271-legacy
  bytecode: '0xeb15909cba81c1c1e052ac23d12276bb493d7807'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature(bytes,bytes) selector either
  for:
  - evidence-1
- id: erc1271-call-final
  call: '0xeb15909cba81c1c1e052ac23d12276bb493d7807'
  fn: isValidSignature(bytes32,bytes)(bytes32)
  args:
  - '0x08aa1a2c934fa1b5a81e45a75acb8561a82beeba9c15461bed5a1c379776b952'
  - '0x412bb173433e3cfcc6f610f6db34616776cd4c172a9de5fe60e274376b08f28a149cde2bda666d7154477a0016750715d978554df51ada005a22fcb2a15a491a1b'
  reverts: true
  says: 'calling the gauge on the final ERC-1271 signature check reverts: it answers none'
  for:
  - notes
- id: erc1271-call-legacy
  call: '0xeb15909cba81c1c1e052ac23d12276bb493d7807'
  fn: isValidSignature(bytes,bytes)(bytes32)
  args:
  - '0x08aa1a2c934fa1b5a81e45a75acb8561a82beeba9c15461bed5a1c379776b952'
  - '0x412bb173433e3cfcc6f610f6db34616776cd4c172a9de5fe60e274376b08f28a149cde2bda666d7154477a0016750715d978554df51ada005a22fcb2a15a491a1b00000000000000000000000000000000'
  reverts: true
  says: calling the gauge on the legacy ERC-1271 signature check reverts as well
  for:
  - notes
- id: nonce-zero
  call: '0xeb15909cba81c1c1e052ac23d12276bb493d7807'
  fn: nonces(address)(uint256)
  args:
  - '0xf06187dbd85a46028622941dec97f71acb7172f0'
  is: 0
  says: the account the signature below recovers has not permitted anything here
  for:
  - notes
- id: permit-works
  call: '0xeb15909cba81c1c1e052ac23d12276bb493d7807'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xf06187dbd85a46028622941dec97f71acb7172f0'
  - '0xf06187dbd85a46028622941dec97f71acb7172f0'
  - 1
  - 2000000000
  - 27
  - '0x412bb173433e3cfcc6f610f6db34616776cd4c172a9de5fe60e274376b08f28a'
  - '0x149cde2bda666d7154477a0016750715d978554df51ada005a22fcb2a15a491a'
  is: true
  says: a key-signing account's permit succeeds today and sets the allowance
  for:
  - evidence-2
  - what
- id: approve-works
  call: '0xeb15909cba81c1c1e052ac23d12276bb493d7807'
  fn: approve(address,uint256)(bool)
  args:
  - '0xf06187dbd85a46028622941dec97f71acb7172f0'
  - 1
  from: '0xf06187dbd85a46028622941dec97f71acb7172f0'
  is: true
  says: the same act by a direct call succeeds with no signature
  for:
  - action
  - what
- id: supply
  call: '0xeb15909cba81c1c1e052ac23d12276bb493d7807'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: lpheld
  call: '0xa632d59b9b804a956bfaa9b48af3a1b74808fc1f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeb15909cba81c1c1e052ac23d12276bb493d7807'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - what
- id: ec-valid
  call: '0x0000000000000000000000000000000000000001'
  data: '0x08aa1a2c934fa1b5a81e45a75acb8561a82beeba9c15461bed5a1c379776b952000000000000000000000000000000000000000000000000000000000000001b412bb173433e3cfcc6f610f6db34616776cd4c172a9de5fe60e274376b08f28a149cde2bda666d7154477a0016750715d978554df51ada005a22fcb2a15a491a'
  is: '0x000000000000000000000000f06187dbd85a46028622941dec97f71acb7172f0'
  says: the precompile returns the signer of a valid signature
  for:
  - notes
- id: ec-zero
  call: '0x0000000000000000000000000000000000000001'
  data: '0x08aa1a2c934fa1b5a81e45a75acb8561a82beeba9c15461bed5a1c379776b9520000000000000000000000000000000000000000000000000000000000000000412bb173433e3cfcc6f610f6db34616776cd4c172a9de5fe60e274376b08f28a149cde2bda666d7154477a0016750715d978554df51ada005a22fcb2a15a491a'
  is: 0x
  says: a recovery that fails returns empty output
  for:
  - what
- id: ec-wrong-signer
  call: '0x0000000000000000000000000000000000000001'
  data: '0x08aa1a2c934fa1b5a81e45a75acb8561a82beeba9c15461bed5a1c379776b952000000000000000000000000000000000000000000000000000000000000001b412bb173433e3cfcc6f610f6db34616776cd4c172a9de5fe60e274376b08f28b149cde2bda666d7154477a0016750715d978554df51ada005a22fcb2a15a491a'
  is: '0x000000000000000000000000273c70ae0aeeb94538eea0b4560fddeec2ffbe55'
  says: one flipped bit of this r recovers a wrong signer rather than nothing
  for:
  - notes
- id: change-ref
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cd61bb590b98d5943231e643728af8bccbb997a5/studies/eip-8151-impact/README.md
  says: 'the study records the change: ecrecover returns the address only when the recovered account''s code is
    empty or a 7702 delegation indicator'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb15909c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve PYUSDUSDS gauge (lp_token read on chain backs the pool identity):
    permit''s only signature test is the ecrecover == _owner assert (LiquidityGaugeV6.vy:573), both ERC-1271 selectors
    absent from the runtime and both isValidSignature calls revert, so a holder whose account takes real code loses
    permit while approve works signature-free even from a coded account; at block 26438999 the gauge is live but
    holds nothing (totalSupply 0, 0 LP, 0 ETH); confirmed INFORMATIONAL PQ-19 migration notice, project curve, value
    0; the refuter added the pool-identity and signer-has-no-code checks. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: permit's only signature test is the ecrecover == owner assert, both ERC-1271 selectors absent and both isValidSignature calls revert, approve works signature-free even from a coded account, and the gauge is live but holds nothing at the block; the pool identity is backed by the refuter's lp_token and symbol reads."
  claims: "d6dd124dcbe31cfee18f945f09c8dfe84153b0339896f68da5abff0ed5ff98be"
related: []
---

## What happens

This gauge sets spending allowances by signed permit or by direct approve. Permit accepts only a signature whose recovered signer is the named owner, so it fails when that owner's account takes real code. A 7702 delegation still recovers, approve needs no signature, and nobody holds its tokens now.

## Evidence

- [permit](https://etherscan.io/address/0xeb15909cba81c1c1e052ac23d12276bb493d7807#code) requires the ECDSA signer to equal the owner it names; no ERC-1271 check exists in its code.
- [approve](https://etherscan.io/address/0xeb15909cba81c1c1e052ac23d12276bb493d7807#code) sets the caller's allowance with no signature, and a plain key's permit still succeeds today.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest from the gauge's domain separator, asserts _owner is not the zero address (line 558), asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and bumps the owner's nonce. Under EIP-8151 ecrecover returns empty output when the recovered account holds real code, so the assert fails and permit stops for that owner; an account holding an EIP-7702 delegation still recovers. Executed at the block against the precompile at 0x01: a valid signature returns its signer, a recovery that fails (v neither 27 nor 28) returns empty output, and one flipped bit of this signature's r recovers a wrong signer rather than nothing, so the empty answer comes from the change's code check, not from a degenerate r. approve (lines 514-530) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call. The permit docstring (line 547) says it supports ERC-1271 wallets, but no ERC-1271 check exists here: the interface (lines 27-28) is declared and never called, both isValidSignature selectors are absent from the runtime code, and calls to both overloads revert. At block 26,438,999 totalSupply is 0, the gauge holds 0 of its LP token and reward_count is 1; the study's 90-day read holds one call to the gauge.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: the permit docstring (line 547) claims ERC-1271 support, but the code only compares ecrecover with _owner (line 573); the interface (lines 27-28) is declared and never called, both isValidSignature selectors are absent from the runtime code, and calls to both overloads revert.
- Ruled out: A failure under the change with nobody migrating: the recovery is Vyper's ecrecover builtin, which forwards gas, with no fixed gas amount at the call site, and the dossier lists no replayed transaction for this address.
- Ruled out: An unused implementation or retired copy: the gauge is initialized (its symbol, lp_token and domain separator are set) and the study's 90-day read holds one call to it, though its supply is 0 at the block.
- Ruled out: A rechecked signature (the rated pattern beside this notice): permit checks the signature in the same call that sets the allowance; no other party holds it first.
- Ruled out: Another recovery site: the code has one ecrecover call, in permit (line 573).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

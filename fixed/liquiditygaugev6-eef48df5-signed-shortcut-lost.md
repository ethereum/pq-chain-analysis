---
id: liquiditygaugev6-eef48df5-signed-shortcut-lost
format: 2
title: ec2usd-gauge holders whose accounts take real code lose permit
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
  address: '0xeef48df5f1c509cd9730774b4e8a4464626ef8d5'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xeef48df5f1c509cd9730774b4e8a4464626ef8d5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xeef48df5f1c509cd9730774b4e8a4464626ef8d5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xeef48df5f1c509cd9730774b4e8a4464626ef8d5'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: permit-body
  source: '0xeef48df5f1c509cd9730774b4e8a4464626ef8d5'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xeef48df5f1c509cd9730774b4e8a4464626ef8d5'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-guard
  source: '0xeef48df5f1c509cd9730774b4e8a4464626ef8d5'
  file: LiquidityGaugeV6.vy
  line: 558
  has: assert _owner != empty(address)
  says: permit refuses a zero owner, so an empty recovery can never pass
  for:
  - what
- id: approve-body
  source: '0xeef48df5f1c509cd9730774b4e8a4464626ef8d5'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xeef48df5f1c509cd9730774b4e8a4464626ef8d5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xeef48df5f1c509cd9730774b4e8a4464626ef8d5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xeef48df5f1c509cd9730774b4e8a4464626ef8d5'
  fn: totalSupply()(uint256)
  is: '0'
  says: no gauge tokens exist at the block
  for:
  - what
- id: symbol
  call: '0xeef48df5f1c509cd9730774b4e8a4464626ef8d5'
  fn: symbol()(string)
  is: ec2usd-gauge
  says: the token's symbol is ec2usd-gauge
  for:
  - notes
- id: killed
  call: '0xeef48df5f1c509cd9730774b4e8a4464626ef8d5'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - notes
- id: nonce-zero
  call: '0xeef48df5f1c509cd9730774b4e8a4464626ef8d5'
  fn: nonces(address)(uint256)
  args:
  - '0x427bc2a76fcfd6a84622a5d917bc6922a97e3ee4'
  is: '0'
  says: the digest's holder has nonce 0 at the block
  for:
  - notes
- id: permit-sim
  call: '0xeef48df5f1c509cd9730774b4e8a4464626ef8d5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x427bc2a76fcfd6a84622a5d917bc6922a97e3ee4'
  - '0x40907540d8a6c65c637785e8f8b742ae6b0b9968'
  - '1000000000000000000'
  - '1794969479'
  - 27
  - '0xf77ab2fd27accbbbfbc00370a7ba1fde11c3ffcc9de2de84f3a5902492ac2d86'
  - '0x60d9ab3df850899c8618f14dd6c2a83ec3a3e127415110f1c94122fdcb1d7c7f'
  is: true
  says: a permit naming owner 0x427bc2a76fcfd6a84622a5d917bc6922a97e3ee4, signed over the digest the contract builds,
    returns true at the block
  for:
  - what
- id: ec-control
  call: '0x0000000000000000000000000000000000000001'
  data: '0x3c9bd6034d1ad337dbb45869c3b1c48df5c7956b7d0794fcd7fd893ad4ea2868000000000000000000000000000000000000000000000000000000000000001bf77ab2fd27accbbbfbc00370a7ba1fde11c3ffcc9de2de84f3a5902492ac2d8660d9ab3df850899c8618f14dd6c2a83ec3a3e127415110f1c94122fdcb1d7c7f'
  is: '0x000000000000000000000000427bc2a76fcfd6a84622a5d917bc6922a97e3ee4'
  says: the precompile, given that digest and signature, returns the owner the permit names
  for:
  - notes
- id: ec-flip
  call: '0x0000000000000000000000000000000000000001'
  data: '0x3c9bd6034d1ad337dbb45869c3b1c48df5c7956b7d0794fcd7fd893ad4ea2868000000000000000000000000000000000000000000000000000000000000001bf77ab2fd27accbbbfbc00370a7ba1fde11c3ffcc9de2de84f3a59024d2ac2d8660d9ab3df850899c8618f14dd6c2a83ec3a3e127415110f1c94122fdcb1d7c7f'
  is: 0x
  says: 'the same input with one bit of r flipped returns nothing: the precompile can return no address'
  for:
  - what
- id: ec-flip-near
  call: '0x0000000000000000000000000000000000000001'
  data: '0x3c9bd6034d1ad337dbb45869c3b1c48df5c7956b7d0794fcd7fd893ad4ea2868000000000000000000000000000000000000000000000000000000000000001bf77ab2fd27accbbbfbc00370a7ba1fde11c3ffcc9de2de84f3a59024b2ac2d8660d9ab3df850899c8618f14dd6c2a83ec3a3e127415110f1c94122fdcb1d7c7f'
  is: '0x00000000000000000000000027af5fb6e453d443559f00fb7c7f218a0f97ad30'
  says: with the neighbouring bit of r flipped instead, it returns another address, so the empty result comes from
    the flip
  for:
  - notes
- id: last-use
  logs: '0xeef48df5f1c509cd9730774b4e8a4464626ef8d5'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26305267
  to: 26305267
  count: 1
  says: 'one event in block 26,305,267: the gauge manager was set, the address''s only use in the 90-day window'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eef48df5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — permit''s only signature check is the ecrecover==owner equality
    at line 573 (zero-owner guard at 558, so an empty recovery can never pass), the code holds neither ERC-1271
    selector despite the docstring''s claim of support, approve sets the caller''s own allowance with no signature,
    and the executed precompile trio (owner recovered, flipped bit empty, neighbouring bit wrong signer) plus a
    simulated accepted permit and a code-account approve back it; supply is 0 at the block, so nothing is locked:
    a migration notice. No objections from the refuter.'
- who: "reader-102"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block: permit's only signature check is the ecrecover==owner equality at line 573 with the zero-owner guard at 558, so an empty recovery can never pass; the runtime code holds neither ERC-1271 selector despite the docstring's claim, so nothing ever asks the holder's account; approve sets the caller's own allowance with no signature; and the executed trio at the precompile (unflipped r recovers the permit's owner, one flipped bit returns nothing, the neighbouring bit recovers a wrong signer) plus a simulated accepted permit and a code-account approve make the evidence executed. Supply is 0 at the block, so nothing is locked: PQ-19 migration notice, INFORMATIONAL."
  claims: "74456e97ab5831bfd541f2c2125e0073ff13150a6b190aa1901917f41a66ba6d"
related: []
---

## What happens

The ec2usd-gauge token lets a holder approve a spender by a signed permit or a direct approve call. Its supply is 0 at the block. A holder whose account takes real code loses permit: the recovery returns nothing; an EIP-7702 delegation keeps working. A direct approve call keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xeef48df5f1c509cd9730774b4e8a4464626ef8d5#code) recovers the signer and requires it to equal the holder; nothing asks the holder's account.
- [approve](https://etherscan.io/address/0xeef48df5f1c509cd9730774b4e8a4464626ef8d5#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, line 534) builds the EIP-712 digest from the holder's nonce and the domain separator cached at deployment, then line 573 requires ecrecover(digest, _v, _r, _s) to equal the _owner named in the call; _owner must not be zero (line 558), so a recovery that returns nothing can never pass. The code declares the ERC-1271 interface and the docstring claims support, but nothing calls the holder's account: neither isValidSignature selector is in the runtime code. approve (line 514) sets the caller's own allowance with no signature. Under the change a recovery of an account with real code returns nothing, so permit stops for holders whose accounts take real code; an EIP-7702 delegation still recovers. Simulations at the block: a key generated for the checks signs a permit naming owner 0x427bc2a76fcfd6a84622a5d917bc6922a97e3ee4, spender 0x40907540d8a6c65c637785e8f8b742ae6b0b9968 (the gauge's manager), value 1e18, deadline 1794969479 (the block's timestamp) and nonce 0; the call returns true, so the digest and signature are ones the contract accepts. The same digest and signature at the precompile returns that owner; with one bit of r flipped it returns nothing; with the neighbouring bit flipped it returns another address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: the interface is declared and the docstring claims support, but permit's source (lines 534-578) never calls the holder's account, and neither isValidSignature selector is in the runtime code.
- Ruled out: another signed function: the only recovery in the source is permit's; no other function recovers a signature.
- Ruled out: a rated issue: the scanner records no constant gas for the recovery (Vyper's ecrecover forwards all gas), and a permit is consumed when submitted, so no party holds a signature this contract checks later.
- Ruled out: a closed path: permit succeeds in simulation at the block and the gauge is not killed; its supply is 0, and the one transaction that called it in the last 90 days set the gauge manager (one event in block 26,305,267).
- Ruled out: a sender-gas-limit issue: no transaction of this family is replayed in the dossier, and the recovery takes all remaining gas, so no fixed limit is set in code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

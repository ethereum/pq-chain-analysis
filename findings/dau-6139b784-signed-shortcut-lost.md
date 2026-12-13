---
id: dau-6139b784-signed-shortcut-lost
format: 2
title: TDAUg holders whose accounts take real code lose permit, not approve
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses its permit signatures but can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6139b784c4e5b794fbb814cbcb49a8a7fb5ca1dc'
  name: DAU
  code: verified
  code_url: https://etherscan.io/address/0x93b21105f2b65bceda507830f91c49b34f404291#code
  proxy_of: '0x93b21105f2b65bceda507830f91c49b34f404291'
  copies: 2
  family: db9a1ea979c7f943c981206196d2f4e9
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 29
impact: liveness
action: Use a direct approve call instead of permit for any holder whose account will take real code.
evidence_level: source
checks:
- id: impl
  storage: '0x6139b784c4e5b794fbb814cbcb49a8a7fb5ca1dc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000093b21105f2b65bceda507830f91c49b34f404291'
  says: the proxy runs implementation 0x93b21105…
  for:
  - what
- id: name
  call: '0x6139b784c4e5b794fbb814cbcb49a8a7fb5ca1dc'
  fn: name()(string)
  is: TDAUg Gold Gram Token
  says: the token's on-chain name is TDAUg Gold Gram Token
  for:
  - what
- id: supply
  call: '0x6139b784c4e5b794fbb814cbcb49a8a7fb5ca1dc'
  fn: totalSupply()(uint256)
  is: '21288949309423513000'
  says: about 21.29 tokens are in holders' hands at the block
  for:
  - whose
- id: permit-sel
  bytecode: '0x93b21105f2b65bceda507830f91c49b34f404291'
  has: 63d505accf1461091057
  says: selector 0xd505accf (permit) is dispatched to pc 0x910
  for:
  - evidence-1
  - what
- id: permit-typehash
  bytecode: '0x93b21105f2b65bceda507830f91c49b34f404291'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit typehash
  for:
  - what
- id: ecrecover
  bytecode: '0x93b21105f2b65bceda507830f91c49b34f404291'
  has: 606082015282805260015afa
  says: the signer is recovered by a STATICCALL to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  bytecode: '0x93b21105f2b65bceda507830f91c49b34f404291'
  has: 5b6001600160a01b0316848103610a4857506108d493506149ab565b84906325c0072360e11b5f5260045260245260445ffd
  says: 'permit compares the recovered address with the owner: equal goes to _approve (0x49ab), else it reverts
    with ERC2612InvalidSigner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-sel
  bytecode: '0x93b21105f2b65bceda507830f91c49b34f404291'
  has: 63095ea7b314612ebe57
  says: selector 0x095ea7b3 (approve) is dispatched to pc 0x2ebe
  for:
  - action
  - evidence-2
- id: approve-direct
  bytecode: '0x93b21105f2b65bceda507830f91c49b34f404291'
  has: 60243590336149ab56
  says: approve calls the same _approve (0x49ab) with the caller as owner, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no1271
  selector: '0x93b21105f2b65bceda507830f91c49b34f404291'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no1271-oz
  bytecode: '0x93b21105f2b65bceda507830f91c49b34f404291'
  has: 0b135d3f
  absent: true
  says: the shifted OpenZeppelin 5.6 encoding of the ERC-1271 selector is absent too
  for:
  - justification
  - what
- id: src-name
  source: '0x93b21105f2b65bceda507830f91c49b34f404291'
  file: src/DAU.sol
  line: 87
  has: contract DAU is
  says: the verified implementation is the contract DAU
  for:
  - name
  - what
- id: src-permit
  source: '0x93b21105f2b65bceda507830f91c49b34f404291'
  file: ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit, inherited unchanged, recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
- id: src-approve
  source: '0x93b21105f2b65bceda507830f91c49b34f404291'
  file: ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance directly, without a signature
  for:
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6139b784, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-74, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TDAUg (DAU proxy, implementation verified): permit inherited from OpenZeppelin ERC20PermitUpgradeable
    recovers with ECDSA only (no ERC-1271 selector in either form), approve stays a direct call. Migration notice
    under PQ-19, INFORMATIONAL (re-rated from the study''s LOW). Card check rejected the first text for calling
    the implementation unverified; I added the name and verified source lines, the substance is unchanged.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers by ECDSA only (ERC20PermitUpgradeable.sol:64-65, bytecode cmp at 0xa2d) and approve stays direct; 1626ba7e and 0b135d3f both absent; DAU.sol overrides neither"
  claims: "95358c565597a907393972faec22dec89803690942b79646e0267f476df053b3"
related: []
---

## What happens

This TDAUg Gold Gram Token proxy lets a holder approve a spender by a signed permit, which it checks with ECDSA against the holder's address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x93b21105f2b65bceda507830f91c49b34f404291#code) in the verified implementation recovers the signer with ECDSA and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0x93b21105f2b65bceda507830f91c49b34f404291#code) in the same implementation sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot holds 0x93b21105… (verified as DAU, src/DAU.sol; permit and approve are inherited unchanged from OpenZeppelin ERC20PermitUpgradeable lines 47-70 and ERC20Upgradeable lines 143-146). permit (0xd505accf, dispatched to pc 0x910) checks the deadline, increments the nonce, hashes the EIP-2612 Permit typehash with the EIP-712 domain, and recovers the signer by a STATICCALL to precompile 0x01 with all remaining gas (pc 0x5218). At pc 0xa2d it compares the recovered address with the owner argument; on a match it jumps to _approve at 0x49ab, else it reverts with ERC2612InvalidSigner (0x25c00723 << 1 = 0x4b800e46). approve (0x095ea7b3, pc 0x2ebe) calls the same _approve at 0x49ab with CALLER as owner. Nothing on the permit path checks the owner's code size or asks ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor its OpenZeppelin 5.6 encoding 0x0b135d3f is in the implementation's code.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS right before STATICCALL).
- Ruled out: an unused implementation: the row's address is the proxy itself, which has a non-zero supply and 29 calls in the 90 days to the block.
- Ruled out: a pause or freeze on the permit path: permit goes straight from the signer comparison to _approve, as approve does; paused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

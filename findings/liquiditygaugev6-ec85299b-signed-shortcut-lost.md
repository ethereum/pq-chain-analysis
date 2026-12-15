---
id: liquiditygaugev6-ec85299b-signed-shortcut-lost
format: 2
title: Curve gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec85299bc6d9b84bfdae5194c7a166054d929929'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xec85299bc6d9b84bfdae5194c7a166054d929929#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: A holder whose account takes real code approves with a direct call instead of a permit signature.
evidence_level: source
checks:
- id: permit-eq
  source: '0xec85299bc6d9b84bfdae5194c7a166054d929929'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose recovered signer equals the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-valid
  call: '0xec85299bc6d9b84bfdae5194c7a166054d929929'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe5162ecb296fad259c281dd900c978a12a6be199'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x3e92985652b7b05b627d7cc85a874f6d64a80e7ba9e083d1c1c87ea6c785273c'
  - '0x21d2237e5cb40e23d25d00a071cb5346331791eb33ffeb95fa00d36c27ad6a28'
  is: true
  says: a permit properly signed by the holder's own key is accepted
  for:
  - evidence-2
- id: permit-foreign
  call: '0xec85299bc6d9b84bfdae5194c7a166054d929929'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe5162ecb296fad259c281dd900c978a12a6be199'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xc2d325ba03dec1c0c3b328df7a3f57a97ed5c03512fd238359d8f4e344bc835e'
  - '0x20cfd76a42af06ee675ae85775f4cf4ada6b34ce468e4491e3270c915dbd826f'
  reverts: true
  says: a permit with a valid signature by another key, named against the first holder, is refused
  for:
  - evidence-2
- id: approve-call
  call: '0xec85299bc6d9b84bfdae5194c7a166054d929929'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0xe5162ecb296fad259c281dd900c978a12a6be199'
  is: true
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271-final
  bytecode: '0xec85299bc6d9b84bfdae5194c7a166054d929929'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature(bytes32,bytes) selector, so no function asks the holder's
    account
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xec85299bc6d9b84bfdae5194c7a166054d929929'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 isValidSignature(bytes,bytes) selector either
  for:
  - evidence-1
- id: no-1271-call
  call: '0xec85299bc6d9b84bfdae5194c7a166054d929929'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x000000000000000000000000000000000000dead'
  - '100'
  - '2000000000'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000011'
  - '0x0000000000000000000000000000000000000000000000000000000000000022'
  reverts: true
  override:
    '0x000000000000000000000000000000000000dead':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: even with the holder's account answering the ERC-1271 magic value, a permit not signed by the holder's key
    reverts
  for:
  - evidence-1
- id: zero-recovery
  call: '0x0000000000000000000000000000000000000001'
  data: '0xbf372683f0b4bf8c8290981584b35b721109ddf0c620ffe8b7b50cb89f77e010000000000000000000000000000000000000000000000000000000000000001c01000000000000000000000000000000000000000000000000000000000000000edfec06feb663a27b4574e31af62690cf44e7e6b75a6c2448efb289331a30b4'
  is: 0x
  says: a raw recovery the precompile cannot complete returns empty output, the answer permit's assert sees when
    nothing recovers
  for:
  - evidence-3
  - what
- id: zero-neighbor-up
  call: '0x0000000000000000000000000000000000000001'
  data: '0xbf372683f0b4bf8c8290981584b35b721109ddf0c620ffe8b7b50cb89f77e010000000000000000000000000000000000000000000000000000000000000001c01000000000000000000000000000000000000000000000000000000000000010edfec06feb663a27b4574e31af62690cf44e7e6b75a6c2448efb289331a30b4'
  is: '0x00000000000000000000000000ee21ae993b705ea9e69eea8990c5084ae9bd73'
  says: the same digest, v and s with r one higher (a bit flip) recover an address, a wrong signer, rather than
    nothing
  for:
  - evidence-3
- id: zero-neighbor-dn
  call: '0x0000000000000000000000000000000000000001'
  data: '0xbf372683f0b4bf8c8290981584b35b721109ddf0c620ffe8b7b50cb89f77e010000000000000000000000000000000000000000000000000000000000000001c00ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0edfec06feb663a27b4574e31af62690cf44e7e6b75a6c2448efb289331a30b4'
  is: '0x0000000000000000000000001707a5ab539118cc4a377c6eb0b32395e25e4bb5'
  says: with r one lower the recovery also returns an address rather than nothing, so the empty result above is
    a genuine zero
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - evidence-3
  - justification
  - what
- id: supply
  call: '0xec85299bc6d9b84bfdae5194c7a166054d929929'
  fn: totalSupply()(uint256)
  is: 0
  says: 'no gauge tokens exist at the block: the gauge held no deposits'
  for:
  - what
- id: killed
  call: '0xec85299bc6d9b84bfdae5194c7a166054d929929'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed; depositing is open
  for:
  - notes
- id: team
  source: '0xec85299bc6d9b84bfdae5194c7a166054d929929'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as its author
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ec85299b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve ''LlamaMaxi'' LiquidityGaugeV6 gauge: name() on chain proves
    it is a live gauge, not the factory''s never-initialized blueprint (the closest refutation attempt, ruled out);
    permit''s ecrecover == _owner (source line 573) stops for holders whose accounts take real code, direct approve
    stands, both ERC-1271 selectors (1626ba7e, 20c13b0b) absent from the 10,725-byte code whose keccak matches the
    dossier, and the raw precompile calls show the empty recovery with neighbor flips recovering wrong signers;
    at block 26438999 totalSupply 0 and ETH 0, so nothing is locked; confirmed INFORMATIONAL PQ-19 migration notice,
    project curve, value 0. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed PQ-19 migration notice: name() on chain proves a live gauge rather than the factory's never-initialized blueprint, permit's ecrecover == owner assert stops for coded accounts, both ERC-1271 selectors are absent, the raw precompile calls show the empty recovery with neighbor flips recovering wrong signers, and the gauge is empty at the block."
  claims: "d48ea211fb3cc658bfc6bfac0ec05e7397bf70ac77124d45cce6066c9217f7ea"
related: []
---

## What happens

This Curve gauge lets a holder approve a spender by a signature that must recover to the holder, or by a direct call. It held no deposits at the block. When a holder's account takes real code the recovery is empty and permit stops; approve still works, and an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0xec85299bc6d9b84bfdae5194c7a166054d929929#code) recovers the holder's signature and asks no wallet contract: a comment claims ERC-1271 support, but the code holds neither isValidSignature selector.
- [The gauge](https://etherscan.io/address/0xec85299bc6d9b84bfdae5194c7a166054d929929#code) at the block: a permit signed by the holder's own key returns true, one signed by another key reverts, and a direct approve returns true.
- Under the change ecrecover returns nothing for an account with real code ([the EIP](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md)); a raw precompile call shows a failing recovery returns empty while r one step either way recovers an address.

## Reviewer notes

### Mechanism

permit (lines 534-581) builds the EIP-712 digest from the domain separator cached at construction (name from the pool token's symbol, version v6.1.0, chain id 1, this address, salt read back as the deployment block's parent hash), reads nonces[_owner], then asserts ecrecover(digest, _v, _r, _s) == _owner before setting allowance[_owner][_spender] and bumping the nonce. approve (lines 513-537) sets allowance[msg.sender][_spender] directly and is the same act without a signature. No isValidSignature selector (final or legacy) exists in the runtime code, so the holder's account is never asked despite a docstring claiming ERC-1271 support. Under EIP-8151 the precompile returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so a migrated holder's permit reverts while approve does not touch ecrecover. At block 26,438,999 the gauge held no deposits (totalSupply 0), was not killed, and its functions answer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path beside the recovery: the runtime code holds neither the final nor the legacy isValidSignature selector, and permit's only signature check is the ecrecover equality (line 573).
- Ruled out: A dead or paused gauge: is_killed is false and permit and approve both answer at the block; totalSupply is 0, so no holder had an allowance to set today.
- Ruled out: An unenforced check: a permit with a valid signature by another key, named against the first holder, reverts, so the equality is live bytecode behavior.
- Ruled out: A fixed gas amount to the precompile (which would make this a different, rated root issue): a walk of the runtime code shows every staticcall is preceded by GAS, none by a gas constant, as the scan's empty gas-constant field says.
- Ruled out: A wrong-signer recovery passing: the precompile itself returns an address for the neighbor r values and empty for the failing one, and permit compares the result to the holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

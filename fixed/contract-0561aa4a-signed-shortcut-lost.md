---
id: contract-0561aa4a-signed-shortcut-lost
format: 2
title: mVAULT holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Permit checks the holder's ECDSA signature only; a holder with real code can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0561aa4a5bb98deb92eaa4bd0b774b9c05ee79f5'
  code: bytecode
  code_url: https://etherscan.io/address/0x0561aa4a5bb98deb92eaa4bd0b774b9c05ee79f5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe30809fb9e8f5ff817f7763fd31634ec5087a0a4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 29
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, once your account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0561aa4a5bb98deb92eaa4bd0b774b9c05ee79f5'
  fn: symbol()(string)
  is: mVAULT
  says: the token's symbol is mVAULT
  for:
  - what
- id: permit-sel
  selector: '0x0561aa4a5bb98deb92eaa4bd0b774b9c05ee79f5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x0561aa4a5bb98deb92eaa4bd0b774b9c05ee79f5'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  call: '0x0561aa4a5bb98deb92eaa4bd0b774b9c05ee79f5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'MorphoVault: invalid signature'
  says: permit refuses a signature that does not recover to the named holder
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  call: '0x0561aa4a5bb98deb92eaa4bd0b774b9c05ee79f5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x0561aa4a5bb98deb92eaa4bd0b774b9c05ee79f5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-oz
  bytecode: '0x0561aa4a5bb98deb92eaa4bd0b774b9c05ee79f5'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted ERC-1271 selector either
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x0561aa4a5bb98deb92eaa4bd0b774b9c05ee79f5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0561aa4a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token named Morpho Vault on chain (mVAULT; bytecode evidence, candidate; nothing ties
    it to Morpho, so no project is set). permit accepts only an ECDSA signature that recovers to the holder (''MorphoVault:
    invalid signature'' otherwise), with all gas forwarded, no ERC-1271 selector in any form, and no pause, beside
    a direct approve. A holder whose account takes real code loses only permit: a migration notice under PQ-19,
    INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit 0xd505accf present, ecrecover in bytecode, junk permit reverts 'MorphoVault: invalid signature', direct approve returns true; no ERC-1271 selector in any form"
  claims: "dae6721ff7235b8a7e2a4d2c60e2189a70830a19da80526dc5850114ea0d4608"
related: []
---

## What happens

This Morpho Vault (mVAULT) token lets a holder approve a spender by an ECDSA permit signature, which must recover to the holder. A holder whose account takes real code loses that path; an EIP-7702 delegation keeps working, and approve by direct call stays open.

## Evidence

- The [contract code](https://etherscan.io/address/0x0561aa4a5bb98deb92eaa4bd0b774b9c05ee79f5#code) is unverified; permit recovers the signer and reverts with "invalid signature" unless it is the holder.
- The [contract code](https://etherscan.io/address/0x0561aa4a5bb98deb92eaa4bd0b774b9c05ee79f5#code) has no ERC-1271 check for holders with code, and approve works by a direct call.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompiler's output. permit (0xd505accf) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (PUSH1 0x01 GAS STATICCALL at pc 0x35c), and compares the recovered address with the owner argument; on mismatch it reverts with "MorphoVault: invalid signature" (a call with a junk signature at the block reverts with that text). On a match it bumps the owner's nonce and writes the allowance. approve (0x095ea7b3) sets the allowance for msg.sender with no signature; a call from an arbitrary address returns true at the block. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner only; the gas is not fixed, so nothing breaks with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the bytecode holds neither 1626ba7e, nor its shifted form 0b135d3f, nor the legacy 20c13b0b.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, not a constant.
- Ruled out: upgradeability: the address is not a proxy; the admin (an account with no code and nonce 152) runs admin-only reward and rescue functions, none of which touch permit.
- Ruled out: project: the token's name says Morpho Vault, but no verified source, chain record or team page links it to Morpho, so no project is set.
- Ruled out: value: the address holds no ETH; nearly all of its own token's supply sits at the address itself, and that token is not priced.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

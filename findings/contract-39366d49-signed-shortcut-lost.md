---
id: contract-39366d49-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit path, and only by moving its account to real code; direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  code: bytecode
  code_url: https://etherscan.io/address/0x39366d49a18a563e1bcc2d989350eb88ac6f29d8#code
  copies: 2
  family: de4771477987042dd6be904bac6568e1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code
  code: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  is: contract
  bytes: 7388
  says: the address holds its own 7,388-byte runtime code at the block, so it is not a clone or an implementation
    behind a proxy
  for:
  - evidence-3
- id: name
  call: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  fn: name()(string)
  is: Experience Token
  says: the token calls itself Experience Token at the block
  for:
  - what
- id: symbol
  call: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  fn: symbol()(string)
  is: EXP
  says: the token's symbol is EXP at the block
  for:
  - what
- id: decimals
  call: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  fn: decimals()(uint8)
  is: 18
  says: the token uses 18 decimals, so its supply reads as 100,000,000 EXP
  for:
  - what
- id: supply
  call: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the token has issued 100,000,000 EXP at the block
  for:
  - what
- id: paused
  call: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: owner
  call: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address at the block, so ownership is renounced
  for:
  - notes
- id: domain
  call: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xe4789391339729bd8471d1865e15f6adb0ab1f8fd8c9c55ed43d86f3df1c4b58'
  says: the token reports its own EIP-712 domain separator, the one the test permit is signed under
  for:
  - notes
- id: nonce
  call: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  fn: nonces(address)(uint256)
  args:
  - '0xa01d04c406d855441f019317b72864bced63d070'
  is: 0
  says: the test holder's permit nonce is zero at the block
  for:
  - notes
- id: holder-code
  code: '0xa01d04c406d855441f019317b72864bced63d070'
  is: empty
  says: the test holder is an account with no code at the block, so it can sign today
  for:
  - notes
- id: permit-sel
  selector: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code carries the EIP-2612 permit entry
  for:
  - evidence-3
  - what
- id: approve-sel
  selector: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  fn: approve(address,uint256)
  says: the code carries a direct approve entry
  for:
  - evidence-2
  - evidence-3
  - what
- id: permit-typehash
  bytecode: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the EIP-2612 permit type hash is in the runtime code
  for:
  - evidence-1
  - justification
- id: permit-revert
  bytecode: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  has: '0x45524332305065726d69743a20696e76616c6964207369676e6174757265'
  says: the code holds the text permit reverts with when the recovered address is not the named holder
  for:
  - action
  - justification
  - what
- id: recover-gas
  bytecode: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  has: '0x6020604051602081039080840390855afa'
  says: the one call to the recovery precompile forwards all remaining gas (GAS before STATICCALL), so no gas amount
    is fixed
  for:
  - notes
- id: no-1271
  bytecode: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  has: '0x1626ba7e'
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  has: '0x20c13b0b'
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-3
  - what
- id: permit-ok
  call: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  data: '0xd505accf000000000000000000000000a01d04c406d855441f019317b72864bced63d070000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000070f2f087000000000000000000000000000000000000000000000000000000000000001c166afa1facb6db40eb53a4108dbce1d5afdb8bc21553ebeeebf7e62b585608f84d23f6b5280e9d0b5f3aeaf518b65f6a70834450f6ec2906f1f5fcb602411115'
  from: '0x00000000000000000000000000000000000000a1'
  is: 0x
  says: a permit signed by the holder passes at the block, sent by a caller that is not that holder
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000070f2f087000000000000000000000000000000000000000000000000000000000000001c166afa1facb6db40eb53a4108dbce1d5afdb8bc21553ebeeebf7e62b585608f84d23f6b5280e9d0b5f3aeaf518b65f6a70834450f6ec2906f1f5fcb602411115'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature naming another holder is refused as an invalid signature
  for:
  - evidence-1
- id: permit-sets
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000028000000000000000000000000039366d49a18a563e1bcc2d989350eb88ac6f29d8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e4d505accf000000000000000000000000a01d04c406d855441f019317b72864bced63d070000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000070f2f087000000000000000000000000000000000000000000000000000000000000001c166afa1facb6db40eb53a4108dbce1d5afdb8bc21553ebeeebf7e62b585608f84d23f6b5280e9d0b5f3aeaf518b65f6a70834450f6ec2906f1f5fcb6024111150000000000000000000000000000000000000000000000000000000000000000000000000000000039366d49a18a563e1bcc2d989350eb88ac6f29d800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e000000000000000000000000a01d04c406d855441f019317b72864bced63d070000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000039366d49a18a563e1bcc2d989350eb88ac6f29d8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000247ecebe00000000000000000000000000a01d04c406d855441f019317b72864bced63d07000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000a1'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d57000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001'
  says: a permit and reads of the allowance and the nonce in one call show the allowance set to 1,000,000 and the
    nonce going from 0 to 1
  for:
  - evidence-1
- id: approve-code
  call: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0x00000000000000000000000000000000000000a1'
  is: true
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x00'
  says: an account that holds code approves a spender by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl-slot
  storage: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is zero, so the address is not a proxy
  for:
  - notes
- id: admin-slot
  storage: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the EIP-1967 admin slot is zero, so no proxy admin sits behind it
  for:
  - notes
- id: no-upgrade
  selector: '0x39366d49a18a563e1bcc2d989350eb88ac6f29d8'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change drops a recovery for an account with real code and keeps it for an EIP-7702 delegation
  for:
  - action
  - justification
  - what
- id: approve-sets
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba42000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000039366d49a18a563e1bcc2d989350eb88ac6f29d800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000039366d49a18a563e1bcc2d989350eb88ac6f29d800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d5700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005'
  says: a direct approve sets the caller's allowance to 5 in the same block (approve returns true, allowance returns
    5)
  for:
  - action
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
- who: r3-39366d49, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Experience Token, EXP (7,388 bytes, unverified, 2 addresses share the code): the only signed path
    is EIP-2612 permit, which recovers with ECDSA and compares the recovered address with the owner argument, not
    the caller; approve is the direct path and a Multicall3 aggregate shows it sets the caller''s allowance (5 after
    approve(0xdead, 5)); neither ERC-1271 selector is present, and a recovery that returns nothing reverts with
    the ECDSA library''s own error before the comparison. Kept PQ-19, INFORMATIONAL. Fix: tell holders to call approve
    directly once their account has code. Corrections: the queue''s name IDO is wrong (it is the prefix of the revert
    strings); the card keeps the scaffold''s empty name because "Experience Token" is not an identifier and its
    activity as the scaffold read it; a live AccessControl DEFAULT_ADMIN_ROLE holder (0x8142...) can grant OPERATOR_ROLE
    and pause, which reaches neither permit nor approve and is recorded in the notes rather than as the header''s
    admin; a check now reads the allowance after a direct approve, and the mechanism names the ECDSA zero-recovery
    revert. Three refuters read it; the last two objections were resolved as above.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the 7,388-byte code, permit's selector and a passing permit for its owner, a refused permit under another holder, the ECDSA and ERC20Permit revert texts, a Multicall3 aggregate showing permit sets 1,000,000 and a direct approve sets 5, both ERC-1271 selectors absent, the EIP-1967 slots zero, and the token's name and supply. PQ-19 INFORMATIONAL follows: only the signed shortcut is lost, by the holder's own migration."
  claims: "ecbf4ea376238029d61a34c220e978c878845962377a5ba192fef32776013bef"
related: []
---

## What happens

The Experience Token (EXP) lets a holder approve a spender with an ECDSA signature (permit) or by calling approve itself. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working and approve stays open, so nothing is locked. The token has issued 100,000,000 EXP.

## Evidence

- [permit](https://etherscan.io/address/0x39366d49a18a563e1bcc2d989350eb88ac6f29d8#code) recovers the signer with ECDSA and requires it to equal the named holder; a signature naming another holder reverts.
- [approve](https://etherscan.io/address/0x39366d49a18a563e1bcc2d989350eb88ac6f29d8#code) sets the caller's own allowance with no signature; an account that holds code approves by a direct call.
- [The address](https://etherscan.io/address/0x39366d49a18a563e1bcc2d989350eb88ac6f29d8#code) runs 7,388 bytes of unverified code with permit and approve and no ERC-1271 selector, so a holder with real code cannot use permit.

## Reviewer notes

### Mechanism

The address runs 7,388 bytes of unverified runtime code and is not a proxy: the EIP-1967 implementation and admin slots are zero and the code has no upgradeTo. Its dispatcher carries permit (0xd505accf) and approve (0x095ea7b3). permit decodes (owner, spender, value, deadline, v, r, s), reverts "ERC20Permit: expired deadline" when the deadline is before the block time, reads and increments nonces[owner] (mapping slot 5) and builds the EIP-2612 struct hash with the type hash 0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9, in the code, under DOMAIN_SEPARATOR() (0xe4789391339729bd8471d1865e15f6adb0ab1f8fd8c9c55ed43d86f3df1c4b58). It reaches ecrecover with all remaining gas (GAS, STATICCALL at code offset 0x16a5) and requires the recovered address to equal the owner argument; the ECDSA library reverts before that comparison when the recovery returns zero, which is what EIP-8151 makes it do for an account with real code; on success it records allowance[owner][spender] through the same internal _approve that approve uses. approve passes msg.sender as the allowance owner. Neither ERC-1271 selector is in the code. The runtime code holds one ecrecover call and one STATICCALL, and permit is its only caller. owner() is zero at the block. A live AccessControl admin can grant itself OPERATOR_ROLE, which pause needs.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch for holders with real code: neither isValidSignature selector is in the code.
- Ruled out: a fixed or capped gas amount on the recovery: the one call to the precompile forwards all remaining gas.
- Ruled out: a signature another party holds and this contract checks later: permit sets the allowance in the call that checks the signature.
- Ruled out: a proxy or an upgrade path: the EIP-1967 slots are zero and the code has no upgradeTo.
- Ruled out: an unused implementation or a retired copy: it answers its own name, domain separator and supply.
- Ruled out: another signed entry point: the runtime code holds one ecrecover call and one STATICCALL, and permit is its only caller.
- Ruled out: a pause or a transfer restriction that blocks the direct call: paused() is false and approve returns true for a caller with code.
- Ruled out: a signature used twice: permit increments the holder's nonce before it builds the digest.
- Ruled out: a sender-gas-limits issue: the study's record holds no replay of a transaction of this token.
- Ruled out: the other address that runs this code: this card is about this address.
- Ruled out: no admin at all: an AccessControl DEFAULT_ADMIN_ROLE holder (0x8142...62d) can grant OPERATOR_ROLE and pause; that role reaches neither permit nor approve, and the header's admin stays as the scaffold read it (empty).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

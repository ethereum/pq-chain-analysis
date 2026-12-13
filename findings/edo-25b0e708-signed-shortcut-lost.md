---
id: edo-25b0e708-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit path, and only by moving its account to real code; a direct
  approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  name: $EDO
  code: bytecode
  code_url: https://etherscan.io/address/0x25b0e708ba637e701214289f70a3bd35fed9b241#code
  copies: 7
  family: e86f59ecb14df2a76449b0774e7063c3
  upgradeable: 'no'
  admin: none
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
  code: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  is: contract
  bytes: 8711
  says: the address runs 8,711 bytes of its own runtime code
  for:
  - evidence-3
- id: impl-slot
  storage: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is zero, so no admin points the address at other code
  for:
  - upgradeable
- id: admin-slot
  storage: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the EIP-1967 admin slot is zero, so no proxy admin can upgrade this address
  for:
  - admin
  - upgradeable
- id: no-owner
  selector: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  fn: owner()
  absent: 'true'
  says: the code has no owner() entry
  for:
  - admin
  - upgradeable
- id: no-admin
  selector: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  fn: admin()
  absent: 'true'
  says: the code has no admin() entry
  for:
  - admin
- id: permit-sel
  selector: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code carries the EIP-2612 permit entry
  for:
  - action
  - evidence-1
  - evidence-3
  - what
- id: approve-sel
  selector: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  fn: approve(address,uint256)
  says: the code carries a direct approve entry
  for:
  - evidence-2
  - evidence-3
  - what
- id: permit-sets
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba4200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000025b0e708ba637e701214289f70a3bd35fed9b241000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e4d505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000070f2f087000000000000000000000000000000000000000000000000000000000000001cdf298c2aa8900be068e23ed1b85816b0d8258cd106671fdf40b492cf682a9ceb1af16182d9057b32049c10c61e5dbaf79a5f1ebcc33016b0a1de39f48e854ac10000000000000000000000000000000000000000000000000000000000000000000000000000000025b0e708ba637e701214289f70a3bd35fed9b24100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000a1'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d5700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000f4240'
  says: a permit signed by the holder sets that holder's allowance in the same call, through another account
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 1894969479
  - 28
  - '0xdf298c2aa8900be068e23ed1b85816b0d8258cd106671fdf40b492cf682a9ceb'
  - '0x1af16182d9057b32049c10c61e5dbaf79a5f1ebcc33016b0a1de39f48e854ac1'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature under another holder is refused as an invalid signature
  for:
  - evidence-1
  - justification
- id: permit-zero-spender
  call: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000000'
  - 1000000
  - 1894969479
  - 28
  - '0x707a6f9455dfbf39a4167aa4a95409655480f75533c37eb5a2cb3e91539a806b'
  - '0x0ad25ee70bda22d2e6c33062b69ca73c0f120cdd8a25be8217c5f804a3c9889b'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: 'ERC20: approve to the zero address'
  says: permit goes through the same approval step as approve, which refuses a zero spender
  for:
  - evidence-1
  - justification
- id: permit-zero-sender
  call: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 1894969479
  - 28
  - '0xdf298c2aa8900be068e23ed1b85816b0d8258cd106671fdf40b492cf682a9ceb'
  - '0x1af16182d9057b32049c10c61e5dbaf79a5f1ebcc33016b0a1de39f48e854ac1'
  from: '0x0000000000000000000000000000000000000000'
  is: 0x
  says: a call from the zero address still sets the holder's allowance, so the caller is not the allowance owner
  for:
  - evidence-1
- id: approve-sets
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x252dba42000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000025b0e708ba637e701214289f70a3bd35fed9b24100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044095ea7b3000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000025b0e708ba637e701214289f70a3bd35fed9b24100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000044dd62ed3e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000a1'
  is: '0x0000000000000000000000000000000000000000000000000000000001936d5700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005'
  says: a contract calling approve sets its own allowance with no signature
  for:
  - action
  - evidence-2
  - what
- id: approve-code
  call: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0x00000000000000000000000000000000000000a1'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x00'
  is: 'true'
  says: an account that holds code approves a spender by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  bytecode: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  has: '0x6020604051602081039080840390855afa'
  says: the recovery reaches ecrecover with all remaining gas (GAS, STATICCALL), not a fixed amount
  for:
  - what
- id: no-1271
  bytecode: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  has: '0x1626ba7e'
  absent: 'true'
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  has: '0x20c13b0b'
  absent: 'true'
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-3
  - what
- id: permit-typehash
  bytecode: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the EIP-2612 permit type hash is in the runtime code
  for:
  - evidence-1
- id: name
  call: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  fn: name()(string)
  args: []
  is: $EDO
  says: the token's name at the block is $EDO
  for:
  - name
- id: supply
  call: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  fn: totalSupply()(uint256)
  args: []
  is: 1000000000000000000000000000000000000
  says: totalSupply answers a nonzero supply, so the token was initialized at this address
  for:
  - notes
- id: domain
  call: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  fn: DOMAIN_SEPARATOR()(bytes32)
  args: []
  is: '0xfa4dbff869dfe09a874debf16ec33cdcc6d62059cf5c8c07cee500297ecdd1e8'
  says: the domain separator the test permit signature is hashed under
  for:
  - notes
- id: nonce
  call: '0x25b0e708ba637e701214289f70a3bd35fed9b241'
  fn: nonces(address)(uint256)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0
  says: the test holder's permit nonce is zero at the block
  for:
  - notes
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change drops a recovery for an account with real code and keeps it for an EIP-7702 delegation
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: the study's families read, judged from bytecode or placed by measured rules
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-25b0e708, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: activity: the header''s 54 transactions in 90 days is the study''s row count for a row that stands
    for 7 addresses, not this address''s own 90-day read: the dossier''s use.calls_in_90_days is 0 (last_block null)
    and no Transfer event falls anywhere on 2026-11-09 (blocks 26,373,000-26,382,999), in the last 2,000 blocks,
    or in the sampled window at 26,100,000-26,101,999, so the card should say no call in the 90 days (or leave activity
    empty) instead of 54.'
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: $EDO (8,711 bytes, unverified, 7 addresses share the code): the only signed path is EIP-2612 permit,
    which recovers with ECDSA and compares the recovered address with the owner argument, not the caller; approve
    is the direct path for the same allowance and works from an account with code (state override), and neither
    ERC-1271 selector is present. Kept PQ-19, INFORMATIONAL: a holder that takes real code loses only the signed
    shortcut. Fix: call approve directly after migrating. Corrections: the queue''s name Nobi is wrong, the chain''s
    name is $EDO and the card uses it; the header activity is the tool''s own 90-day read, zero, while the study''s
    row count says 54, so the difference is raised as a question on the task rather than settled in the card. The
    refuter''s independent read agreed on the code and the pattern.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the 8,711-byte code, permit's selector, a permit accepted from another sender for its owner and refused under a different owner, a direct approve accepted from an account with code, both ERC-1271 selectors absent, the ECDSA recovery, the domain separator, the supply and the name. PQ-19 INFORMATIONAL follows: only the signed shortcut is lost, by the holder's own migration."
  claims: "02bebd67ad045f7e829cd449641a5d4ad084f4d7ebd62566ac990e469241f956"
related: []
---

## What happens

The $EDO token lets a holder set a spender's allowance with an off-chain ECDSA signature (permit) or by calling approve directly. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x25b0e708ba637e701214289f70a3bd35fed9b241#code) recovers the signer and requires it to equal the holder named in the call: a valid signature sets that holder's allowance, and another holder's reverts.
- [approve](https://etherscan.io/address/0x25b0e708ba637e701214289f70a3bd35fed9b241#code) sets the caller's own allowance with no signature, and a direct approve call from an account that holds code returns true.
- [The address](https://etherscan.io/address/0x25b0e708ba637e701214289f70a3bd35fed9b241#code) runs 8,711 bytes of unverified code with permit and approve and no ERC-1271 selector, so a holder with code is never asked another way.

## Reviewer notes

### Mechanism

The address runs 8,711 bytes of unverified runtime code and is not a proxy: the EIP-1967 implementation and admin slots are zero and the code has no owner() or admin() entry. Its dispatcher carries permit (0xd505accf), approve (0x095ea7b3), transfer, transferFrom, allowance, balanceOf, nonces, DOMAIN_SEPARATOR, name, symbol, decimals, totalSupply, burn, burnFrom, increaseAllowance and decreaseAllowance. permit decodes (owner, spender, value, deadline, v, r, s), rejects a deadline before the block time, hashes the EIP-2612 struct (type hash 0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9, in the code) under the domain separator DOMAIN_SEPARATOR() returns (0xfa4dbff869dfe09a874debf16ec33cdcc6d62059cf5c8c07cee500297ecdd1e8), and reaches ecrecover with all remaining gas (GAS, STATICCALL at code offset 0x11d5). It reverts "ERC20Permit: invalid signature" unless the recovered address equals the owner argument, then calls the internal _approve that approve also uses, with the owner argument: a zero spender reverts as it does in approve, and a call sent from the zero address still succeeds, so the allowance owner is the holder named in the signature and not the caller. approve passes msg.sender as the allowance owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for holders with real code: neither isValidSignature selector is in the code, and a permit signature for one holder is refused as invalid when the owner argument is another address.
- Ruled out: a fixed or capped gas amount on the recovery: the precompile is reached with all remaining gas, so the higher recovery price cannot make it fail; this is not a gas finding.
- Ruled out: a signature another party already holds and this contract checks later: permit checks the signature in the call that sets the allowance, and the token keeps no signature for a later check.
- Ruled out: an unused implementation or a retired copy: the address answers its own name and a supply and is not a proxy, so it was initialized as a token of its own.
- Ruled out: another signed path: the disassembly holds one ecrecover call, in permit's body; the other selectors are the ERC-20 set and none builds a digest.
- Ruled out: a transfer restriction that blocks the direct call: approve returns true from an account that holds code, and the allowance it writes is read back in the same call.
- Ruled out: a sender-gas-limits issue: the study's record holds no replay of a transaction of this token.
- Ruled out: another copy: 7 addresses run this code; this card is about this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

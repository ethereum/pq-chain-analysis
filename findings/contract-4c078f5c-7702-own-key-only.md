---
id: contract-4c078f5c-7702-own-key-only
format: 2
title: Account's ETH locks if it takes its ERC-4337 delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c078f5c6d8ae27109385dec542e21781d4f58d5'
  code: bytecode
  code_url: https://etherscan.io/address/0x4c078f5c6d8ae27109385dec542e21781d4f58d5#code
  copies: 3
  family: '0x4a539eb7ef141af1713e1a9d03db5d224809fbc20295a4b083031637356c4bb5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic that accepts another key, before giving this account real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x4c078f5c6d8ae27109385dec542e21781d4f58d5'
  is: delegation
  target: '0x595481d5e74cf6c8c6c7d1db8889f0cf0cc66b63'
  says: the account's code is an EIP-7702 delegation to the unverified logic 0x5954...6b63
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x4c078f5c6d8ae27109385dec542e21781d4f58d5'
  is: 4
  says: 'the account has a nonce of 4: a key-held account in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4c078f5c6d8ae27109385dec542e21781d4f58d5'
  is: '8183838771000'
  says: the account holds 0.0000082 ETH
  for:
  - evidence-3
- id: ep
  call: '0x4c078f5c6d8ae27109385dec542e21781d4f58d5'
  fn: ENTRY_POINT()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the logic's ERC-4337 EntryPoint is 0x4337...f108
  for:
  - what
- id: own
  bytecode: '0x595481d5e74cf6c8c6c7d1db8889f0cf0cc66b63'
  has: 5b3061013f8461013a610100880188610616565b610313565b73ffffffffffffffffffffffffffffffffffffffff1614610161576001
  says: validateUserOp compares the recovered address with ADDRESS, the account itself, and returns 1 (invalid)
    when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x595481d5e74cf6c8c6c7d1db8889f0cf0cc66b63'
  has: 855afa158015610412573d5f803e3d5ffd
  says: the recovery is a STATICCALL with all remaining gas
  for:
  - evidence-1
- id: ruop
  call: '0x4c078f5c6d8ae27109385dec542e21781d4f58d5'
  data: '0x19822f7c0000000000000000000000000000000000000000000000000000000000000060222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000000000000000000000000000004c078f5c6d8ae27109385dec542e21781d4f58d5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a user operation signed by another key fails validation (returns 1) when the EntryPoint asks
  for:
  - evidence-1
  - what
- id: epgate
  bytecode: '0x595481d5e74cf6c8c6c7d1db8889f0cf0cc66b63'
  has: 5f33734337084d9e255ff0702461cf8895ce9e3b5ff108146101275760405163bd07c551
  says: validateUserOp reverts OnlyEntryPoint unless the EntryPoint calls it
  for:
  - notes
- id: execgate
  bytecode: '0x595481d5e74cf6c8c6c7d1db8889f0cf0cc66b63'
  has: 33734337084d9e255ff0702461cf8895ce9e3b5ff108148015906101f65750333014155b1561021457
  says: executeBatch runs only when CALLER is the EntryPoint or the account itself (ADDRESS)
  for:
  - evidence-2
  - what
- id: execstr
  call: '0x4c078f5c6d8ae27109385dec542e21781d4f58d5'
  data: '0xb61d27f600000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  reverts_with: '0xbd07c551'
  says: execute called by any other address reverts OnlyEntryPoint
  for:
  - evidence-2
- id: no1271
  selector: '0x595481d5e74cf6c8c6c7d1db8889f0cf0cc66b63'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - what
- id: no1271oz
  bytecode: '0x595481d5e74cf6c8c6c7d1db8889f0cf0cc66b63'
  has: 0b135d3f
  absent: true
  says: the shifted form of the ERC-1271 selector is not in the logic either
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4c078f5c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (nonce 4) with an EIP-7702 delegation to unverified ERC-4337 logic 0x5954...6b63 (bytecode
    evidence, candidate). validateUserOp accepts a user operation only when the signature recovers to the account''s
    own address, execute and executeBatch run only for the EntryPoint or the account itself, and there is no ERC-1271
    selector in either form. If the account took this logic as real code, its ETH would lock: a migration notice
    under PQ-20, INFORMATIONAL with impact funds-locked (re-rated from the study''s LOW). The handleOps replay is
    not in replays.tsv and is not cited. The refuter agreed on every part; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegation to 0x5954...6b63 read; validateUserOp compares recovery with ADDRESS and returns 1 for another key; execute gated to EntryPoint/self; no ERC-1271 in any form; nonce 4, balance read"
  claims: "48e93218b2d9ad814c01b34efa3d7c08baeb805151e55d216449fbed4c537182"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's checks re-ran ok at the block: live EOA (nonce 4) delegating to ERC-4337 logic that recovers only the account's own address, no ERC-1271 path, no other finding filed."
  claims: "a69103946dee61309d8e9c124251fdf97e4fb2860ba2333ca776d18ed8c2318c"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (12 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "c6f7e79549da23a694430737ce277d40a399f85ff1410d9a33486b37dd0abe09"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "be0d13e58707cd5b7a184e3e8535615efb9248aba845efe36297be3ea628bc80"
related: []
---

## What happens

This account runs unverified ERC-4337 wallet logic through an EIP-7702 delegation, which keeps working. A user operation counts only when its signature recovers to the account itself; the logic has no ERC-1271 answer. As real code it could neither sign nor send, so what it holds locks.

## Evidence

- The [account logic](https://etherscan.io/address/0x595481d5e74cf6c8c6c7d1db8889f0cf0cc66b63#code) accepts a user operation only when ECDSA recovers the account's own address.
- Its [execute and executeBatch](https://etherscan.io/address/0x595481d5e74cf6c8c6c7d1db8889f0cf0cc66b63#code) run only when the EntryPoint or the account itself calls them.
- The [account](https://etherscan.io/address/0x4c078f5c6d8ae27109385dec542e21781d4f58d5) delegates to this logic, has nonce 4 and holds 0.0000082 ETH.

## Reviewer notes

### Mechanism

EOA (nonce 4) delegated by EIP-7702 to unverified logic 0x5954...6b63 (1,882 bytes; selectors validateUserOp 0x19822f7c, executeBatch 0x34fcd5be, ENTRY_POINT 0x94430fa5, execute 0xb61d27f6; anything else reverts, empty calldata is accepted). validateUserOp answers only EntryPoint 0x4337...f108 (OnlyEntryPoint 0xbd07c551 otherwise), recovers userOp.signature with one STATICCALL to the precompile with all gas, and returns 0 when the result equals ADDRESS, else 1; it then pays the prefund to the EntryPoint. execute and executeBatch require CALLER to be the EntryPoint or the account itself. No ERC-1271 function, no owner or stored key. Under EIP-8151 a delegation still recovers, so nothing changes while the account keeps it. If the account took this logic as real code, ecrecover would return nothing, every user operation would fail validation, and EIP-3607 would stop it sending its own transactions, so it could not call execute on itself: its ETH (and anything sent to it) locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: erc1271: neither 0x1626ba7e nor its shifted form 0x0b135d3f nor legacy 0x20c13b0b appears in the logic; a foreign signature validates to 1.
- Ruled out: direct-path: execute and executeBatch refuse any caller but the EntryPoint and the account itself (a stranger gets OnlyEntryPoint); as real code the account cannot send (EIP-3607).
- Ruled out: breaks-by-itself: the recovery forwards all gas, no fixed gas amount; the dossier's replay of handleOps 0x5e64...56e0 (this account's single user operation) passes under EIP-8151 alone and reverts only with the logic as real code at the account, but that replay is not in the study's published record, so it is not cited.
- Ruled out: unused-implementation: this row is a live EOA delegating to the logic, not the logic itself; the other addresses of the family are their own rows.
- Ruled out: old rating LOW: a loss that needs the account to take real code is a migration notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 4 -> 3, every account on the delegate at block 26,438,999 (#3670).

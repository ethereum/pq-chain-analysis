---
id: openusdt-0290b749-signed-shortcut-lost
format: 2
title: OpenUSDT permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0290b74980c051eb46b84b1236645444e77da0e9'
  name: OpenUSDT
  code: verified
  code_url: https://etherscan.io/address/0x475d2cc0b2a1c8d8d4a44130db1e7db751895f02#code
  proxy_of: '0x475d2cc0b2a1c8d8d4a44130db1e7db751895f02'
  copies: 8
  family: e423cdec7136825bd981ea9721328a35
  upgradeable: 'yes'
  admin: '0xa2ad3108aafd0a8eeccd279a386f5dcc24892593'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that approve or an EIP-7702 delegation
  still works.
evidence_level: bytecode
checks:
- id: proxy-slot
  storage: '0x0290b74980c051eb46b84b1236645444e77da0e9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x475d2cc0b2a1c8d8d4a44130db1e7db751895f02'
  says: the proxy's EIP-1967 slot names the implementation this card reads
  for:
  - notes
- id: impl-code
  code: '0x475d2cc0b2a1c8d8d4a44130db1e7db751895f02'
  is: contract
  bytes: 11465
  says: the implementation holds 11,465 bytes of code
  for:
  - notes
- id: permit-sel
  selector: '0x475d2cc0b2a1c8d8d4a44130db1e7db751895f02'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  says: the implementation has the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x475d2cc0b2a1c8d8d4a44130db1e7db751895f02'
  fn: approve(address,uint256)
  says: the implementation has a direct approve function
  for:
  - what
- id: no-1271
  bytecode: '0x475d2cc0b2a1c8d8d4a44130db1e7db751895f02'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x475d2cc0b2a1c8d8d4a44130db1e7db751895f02'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-3
  - what
- id: no-pause
  selector: '0x475d2cc0b2a1c8d8d4a44130db1e7db751895f02'
  fn: pause()
  absent: true
  says: the code has no pause function that could shut permit
  for:
  - what
- id: no-paused
  selector: '0x475d2cc0b2a1c8d8d4a44130db1e7db751895f02'
  fn: paused()
  absent: true
  says: the code has no paused flag to read on the permit path
  for:
  - notes
- id: permit-ok
  call: '0x0290b74980c051eb46b84b1236645444e77da0e9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x611619a8879B962058a5C900A3C28794c7BE07aa'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 2000000000
  - 28
  - '0x57c1a1ebcfd8f685945da0085c9ab577d4e309a4d58dde432694aebccc026227'
  - '0x1710b990af0a0114594b03902d84d1dba475fd4e04969ebfb6e49a5333b20239'
  from: '0x2222222222222222222222222222222222222222'
  is: 0x
  says: a permit signed by a fresh account is accepted at the block
  for:
  - evidence-1
  - what
- id: permit-other
  call: '0x0290b74980c051eb46b84b1236645444e77da0e9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 2000000000
  - 28
  - '0x57c1a1ebcfd8f685945da0085c9ab577d4e309a4d58dde432694aebccc026227'
  - '0x1710b990af0a0114594b03902d84d1dba475fd4e04969ebfb6e49a5333b20239'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x4b800e46'
  says: a permit for another holder is refused with ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: permit-sets
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000290b74980c051eb46b84b1236645444e77da0e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e4d505accf000000000000000000000000611619a8879b962058a5c900a3c28794c7be07aa000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c57c1a1ebcfd8f685945da0085c9ab577d4e309a4d58dde432694aebccc0262271710b990af0a0114594b03902d84d1dba475fd4e04969ebfb6e49a5333b20239000000000000000000000000000000000000000000000000000000000000000000000000000000000290b74980c051eb46b84b1236645444e77da0e9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044dd62ed3e000000000000000000000000611619a8879b962058a5c900a3c28794c7be07aa000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001'
  says: permit sets the holder's allowance to the signed value
  for:
  - evidence-2
  - what
- id: approve-sets
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000290b74980c051eb46b84b1236645444e77da0e9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044095ea7b300000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000000000000000000000000290b74980c051eb46b84b1236645444e77da0e9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044dd62ed3e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000007'
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0290b74980c051eb46b84b1236645444e77da0e9'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has issued no supply at the block
  for:
  - what
- id: name
  call: '0x0290b74980c051eb46b84b1236645444e77da0e9'
  fn: name()(string)
  is: OpenUSDT
  says: the token's name at the block is OpenUSDT
  for:
  - name
- id: nonces
  call: '0x0290b74980c051eb46b84b1236645444e77da0e9'
  fn: nonces(address)(uint256)
  args:
  - '0x611619a8879B962058a5C900A3C28794c7BE07aa'
  is: 0
  says: the fresh account's permit nonce is 0, the one the signature used
  for:
  - evidence-1
- id: gas
  bytecode: '0x475d2cc0b2a1c8d8d4a44130db1e7db751895f02'
  has: 5afa
  says: the recovery call is GAS then STATICCALL, forwarding all remaining gas
  for:
  - notes
- id: admin-slot
  storage: '0x0290b74980c051eb46b84b1236645444e77da0e9'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xa2ad3108aafd0a8eeccd279a386f5dcc24892593'
  says: the proxy's EIP-1967 admin slot holds the admin contract
  for:
  - notes
- id: admin-upgrade
  selector: '0xa2ad3108aafd0a8eeccd279a386f5dcc24892593'
  fn: upgradeAndCall(address,address,bytes)
  says: the admin contract can replace the implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0290b749, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpenUSDT (a proxy; its implementation is unverified at Sourcify/Blockscout, bytecode evidence)
    has an EIP-2612 permit that recovers with ecrecover and reverts ERC2612InvalidSigner unless the result is the
    owner named in the call, with no ERC-1271 selector, beside a direct approve. A holder loses only the signed
    way, and only by moving its own account to real code: re-rated LOW to INFORMATIONAL (migration notice, PQ-19),
    a candidate on bytecode. Live at the block (a fresh signature sets the allowance), though supply is 0 so nothing
    is at stake today. Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts a fresh signature and refuses another holder with ERC2612InvalidSigner; no ERC-1271 selector or pause in the 11,465-byte implementation; approve works; supply 0"
  claims: "1041868062e3b4d80c2316715cb4f2e9eabcd5f17458c533d076c04ab8b2fd92"
related: []
---

## What happens

OpenUSDT's permit is live: a holder's signature sets an allowance, and the signer must be the holder named. Under EIP-8151 a holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. The token has no supply, so no holder loses anything today.

## Evidence

- [OpenUSDT](https://etherscan.io/address/0x0290b74980c051eb46b84b1236645444e77da0e9#code) accepts a permit signed by a fresh account in a call at the block, and refuses the same signature for another holder.
- [approve](https://etherscan.io/address/0x0290b74980c051eb46b84b1236645444e77da0e9#code) sets the caller's own allowance with no signature, the same allowance a permit sets for its holder.
- [The token's code](https://etherscan.io/address/0x0290b74980c051eb46b84b1236645444e77da0e9#code) has no ERC-1271 check: the permit path never asks the holder's account.

## Reviewer notes

### Mechanism

The address is a transparent proxy: its EIP-1967 implementation slot holds 0x475d2cc0b2a1c8d8d4a44130db1e7db751895f02, an implementation of 11,465 bytes whose dispatcher has 39 selectors: ERC-20, EIP-2612 permit, Ownable, an initializer, the Superchain bridge mint and burn, and the rate limits. permit (0xd505accf) checks block.timestamp against the deadline, builds the EIP-712 digest from PERMIT_TYPEHASH 0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9 and the holder's nonce, recovers the signer in one static call to address 0x01 that forwards all gas, and reverts ERC2612InvalidSigner (0x4b800e46) unless the recovered address equals the holder argument; it then stores the allowance. approve (0x095ea7b3) stores the caller's own allowance. The permit path has no caller check, no pause and no ERC-1271 branch: its only guards are the caller's deadline, the holder's nonce, the recovered signer against the holder, and the zero-address checks of the allowance write, so it is live at the block. The proxy's admin (0xa2ad3108aafd0a8eeccd279a386f5dcc24892593) can replace the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: a fixed amount of gas on the way to the recovery: the code pushes GAS and then STATICCALL (5afa, once), so the recovery gets all remaining gas; a valid permit is accepted at the block.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the code, and the refused permit reverts with ERC2612InvalidSigner, an ECDSA error.
- Ruled out: another signed function left out: the code has one STATICCALL, and none of the 39 dispatcher selectors is delegateBySig, permit2 or any other signature entry point.
- Ruled out: a direct path that also needs the holder's signature: approve takes msg.sender only, and the permit's allowance is set for the holder named.
- Ruled out: a paused or access-controlled permit: no caller check on the path, and no pause, unpause or paused selector in the code; a valid permit signed by a fresh key is accepted in a call at the block.
- Ruled out: a dormant or unused copy: this address is the proxy in use, not an implementation; it was called once in the 90 days before the block and its permit accepts a signature at the block.
- Ruled out: the other 7 addresses that run this code: they are their own rows; this card reads this address's state only.
- Ruled out: a breaks-at-activation issue: the family has no replay in the study's record and the code fixes no gas amount, so nothing fails on activation day unless a holder moves its account to real code.
- Ruled out: a decompiler's reading: it was a lead only; every sentence rests on the disassembly and the calls above.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

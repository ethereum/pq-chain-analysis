---
id: contract-560d4dcf-7702-own-key-only
format: 2
title: Signed-transfer account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x560d4dcf38276f6af3592e43e5ab152df29db6e1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x560d4dcf38276f6af3592e43e5ab152df29db6e1#code
  proxy_of:
  copies: 9
  family: '0xac02a3f49fd77d7b884da31740e2446ed50df0e51962c27ab9f232a99f7d15bf'
  upgradeable:
  admin:
value:
  usd: 803
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x560d4dcf38276f6af3592e43e5ab152df29db6e1'
  is: delegation
  target: '0x9ca17ae960e31cb4441e01acc49c91c04f42b0cc'
  says: 'the account''s code is an EIP-7702 delegation to this logic'
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x560d4dcf38276f6af3592e43e5ab152df29db6e1'
  is: 14
  says: 'the account''s transaction nonce is 14: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x560d4dcf38276f6af3592e43e5ab152df29db6e1'
  is: '9972358805123716'
  says: 'the account holds 0.00997 ETH'
  for:
  - evidence-3
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x560d4dcf38276f6af3592e43e5ab152df29db6e1'
  is: '300842595'
  says: 'the account holds 300.84 USDT'
  for:
  - what
  - whose
- id: bal-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x560d4dcf38276f6af3592e43e5ab152df29db6e1'
  is: '32551006'
  says: 'the account holds 32.55 USDC'
  for:
  - what
  - whose
- id: entry
  bytecode: '0x9ca17ae960e31cb4441e01acc49c91c04f42b0cc'
  has: '63ec35a604'
  says: 'the code dispatches selector 0xec35a604'
  for:
  - what
- id: addr
  bytecode: '0x9ca17ae960e31cb4441e01acc49c91c04f42b0cc'
  has: '5b3061139561135a'
  says: 'a signature helper pushes ADDRESS and the return point 0x1395 before recovering'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own
  bytecode: '0x9ca17ae960e31cb4441e01acc49c91c04f42b0cc'
  has: '5b6001600160a01b0316146113e457'
  says: 'at 0x1395 the recovered address, masked to 160 bits, is compared for equality and the code goes on only if equal'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: xfer
  bytecode: '0x9ca17ae960e31cb4441e01acc49c91c04f42b0cc'
  has: '86015f885af1'
  says: 'the token-transfer CALL at 0x16a2 sends value 0 (PUSH0 at 0x169f)'
  for:
  - notes
- id: erc1271
  selector: '0x9ca17ae960e31cb4441e01acc49c91c04f42b0cc'
  fn: isValidSignature(bytes32,bytes)
  says: 'the code dispatches isValidSignature'
  for:
  - evidence-2
- id: own1271
  bytecode: '0x9ca17ae960e31cb4441e01acc49c91c04f42b0cc'
  has: '6001600160a01b03821630145b6104d857'
  says: 'a recovered address is masked and compared with ADDRESS'
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
- id: bal-eurc
  call: '0x1abaea1f7c830bd89acc67ec4af516284b1bc33c'
  fn: balanceOf(address)(uint256)
  args: ['0x560d4dcf38276f6af3592e43e5ab152df29db6e1']
  is: 426080235
  says: the account holds 426.08 EURC
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks addr/own show the signed transfer needs recovery == ADDRESS, erc1271/own1271 the same for ERC-1271; deleg, nonce, bal, bal-usdt, bal-usdc back the holdings."
  claims: "521b481ab1b8dd91732701fadd904be10dcfb7bbe5ce9445b1399263421b8999"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-20 own-key checks hold in the delegate's bytecode (addr, own, own1271); value text $803 = 0.00997 ETH + USDT + USDC + 426.08 EURC at the block's Chainlink feeds ($802.55)"
  claims: "6fe9b840f20e1474f29b995049e23262a067af0aee0a12e8f51bada8d590ba2f"
related: []
---

## What happens

This account runs unverified signed-transfer logic through an EIP-7702 delegation, which keeps working. A worker runs a signed transfer, and ERC-1271 says yes, only for a signature recovering the account. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [logic's code](https://etherscan.io/address/0x9ca17ae960e31cb4441e01acc49c91c04f42b0cc#code) compares the recovered signer with the account's own address before a signed transfer runs.
- Its [ERC-1271 answer](https://etherscan.io/address/0x9ca17ae960e31cb4441e01acc49c91c04f42b0cc#code) also compares the recovered signer with the account's own address.
- The [account](https://etherscan.io/address/0x560d4dcf38276f6af3592e43e5ab152df29db6e1) delegates to this logic, has nonce 14 and holds 0.00997 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x9ca17ae960e31cb4441e01acc49c91c04f42b0cc (unverified). The signed transfer batch (0xec35a604, submitted by a worker of the immutable registry 0xa2fb29cd...) and the signed nonce cancel (0xd049e055) call helpers at pc 0x1340 and 0x1594 that push ADDRESS and compare it with the recovered signer at pc 0x1395-0x13a3, else revert "TRF: Invalid signature". isValidSignature compares the recovered signer with ADDRESS at pc 0x4c3-0x4c5. The delegate has no SSTORE. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 9 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x9ca17ae960e31cb4441e01acc49c91c04f42b0cc)
- the delegate 0x9ca17ae960e31cb4441e01acc49c91c04f42b0cc is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- Sourcify/Blockscout/Routescan for 0x560d4dcf38276f6af3592e43e5ab152df29db6e1: not verified
- Sourcify/Blockscout/Routescan for 0x9ca17ae960e31cb4441e01acc49c91c04f42b0cc: not verified
- value at block 26,650,000: the priced tokens and 0.01 ETH = $803; balanceOf reads 300.84 USDT and 32.55 USDC, and 426.08 EURC (check bal-eurc). Tokens outside that list were not read.
- Bytecode read: ADDRESS pushed at pc 0x134c and 0x15a0, compared at 0x139f; ERC-1271 compares with ADDRESS at 0x4c4-0x4c5; no SSTORE.
- Exits: the code's only CALLs are at 0x920 and 0xaf4 (the registry) and 0x16a2 (the token transfer, value 0); it has no DELEGATECALL, CREATE or SELFDESTRUCT and no owner or admin entry, so no other key moves what it holds.
- Ruled out: another key: the registry only decides who may submit and keeps nonces and deadlines; the delegate takes only booleans and a nonce-consume call from it, and no answer from it replaces the signature. The registry's own code was not read.
- Copies: 9 accounts delegate to 0x9ca17ae960e31cb4441e01acc49c91c04f42b0cc at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: drafted at block 26650000 from the #3423 delegate scan.
- 2026-12-18: #3550: second reading (bytecode): every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: balance checks for the two priced tokens it holds (USDT, USDC), which back what locks, and the exits read from the code (no owner, admin or other value-moving call); `copies` (9) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies 9 -> 9 (#3670).
- 2026-12-26: value recounted with the prices of #5500.

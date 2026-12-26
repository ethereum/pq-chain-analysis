---
id: contract-111f686f-7702-own-key-only
format: 2
title: Account's own-key signatures stop if it takes this unverified logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x111f686ff7e5361e87d632376a82d894a33fdcd4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x111f686ff7e5361e87d632376a82d894a33fdcd4#code
  proxy_of:
  copies: 1
  family: '0x0dffff26ff368133a686519fa5d01415462d4ca33c96cd2c09b5ac43366f5293'
  upgradeable:
  admin:
value:
  usd: 45424
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0x111f686ff7e5361e87d632376a82d894a33fdcd4'
  is: delegation
  target: '0x8616ed1a686bdb577814db0377a102e82f5097d6'
  says: the account's code is an EIP-7702 delegation to 0x8616ed1a
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x111f686ff7e5361e87d632376a82d894a33fdcd4'
  is: 71
  says: the account's nonce is 71
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x111f686ff7e5361e87d632376a82d894a33fdcd4'
  is: '248644965675468835'
  says: the account holds 0.2486 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x111f686ff7e5361e87d632376a82d894a33fdcd4'
  data: '0x1626ba7e0c0073a6605aa677f6d5c44c206b2e768c1ab2ecb57899b4071ef329db68131600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e8b2d3a66a679baa9405fafe9959f752cff6f80155c930b54bfc8cd0e36b5e1f1becaf1c5480451bfb606882dd580fac6c8792e175a4060d11ba95fb580789011b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x111f686ff7e5361e87d632376a82d894a33fdcd4'
  data: '0x1626ba7e0c0073a6605aa677f6d5c44c206b2e768c1ab2ecb57899b4071ef329db681316000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000415025b74786cd9fbd5373bd694a70de9f05b8ddfff093683e52b2a4eeb9c5e42747e20735434804d8aa2815d97015354d00c5ce69e711bb4623156c6af72b709e1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0xf6e6a20c7fac6212616adef2a3ada049868fd62a57da49fbc1453df5eec97e4e'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: opgate
  bytecode: '0x8616ed1a686bdb577814db0377a102e82f5097d6'
  has: '335f528060205250600160405f205414'
  says: unlisted calls run only when the caller is marked 1 in the operator mapping at slot 0
  for:
  - evidence-2
  - notes
- id: swap
  bytecode: '0x8616ed1a686bdb577814db0377a102e82f5097d6'
  has: '63128acb08'
  says: the code calls Uniswap V3 swap (0x128acb08)
  for:
  - evidence-2
  - notes

- id: opadded
  logs: '0x111f686ff7e5361e87d632376a82d894a33fdcd4'
  topic: '0xac6fa858e9350a46cec16539926e0fde25b7629f84b5a72bffaae4df888ae86d'
  from: 25337776
  to: 26407824
  count: 9
  says: nine OperatorAdded events name the account's operators, the last at block 26,407,824
  for:
  - notes
- id: op1
  call: '0x111f686ff7e5361e87d632376a82d894a33fdcd4'
  data: '0x13e7c9d8000000000000000000000000b886537563935290f182a042715e64ba15b511dc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: operator 0xb886537563935290f182a042715e64ba15b511dc is set
  for:
  - notes
- id: op2
  call: '0x111f686ff7e5361e87d632376a82d894a33fdcd4'
  data: '0x13e7c9d80000000000000000000000003331d49c3bb3dda001acabd09e5cdb0eb80f7e09'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: operator 0x3331d49c3bb3dda001acabd09e5cdb0eb80f7e09 is set
  for:
  - notes
- id: op3
  call: '0x111f686ff7e5361e87d632376a82d894a33fdcd4'
  data: '0x13e7c9d80000000000000000000000001a72712145ff77b663835b687e83ac4a10c684ae'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: operator 0x1a72712145ff77b663835b687e83ac4a10c684ae is set
  for:
  - notes
- id: op4
  call: '0x111f686ff7e5361e87d632376a82d894a33fdcd4'
  data: '0x13e7c9d8000000000000000000000000da5bdbe4d105d959b97ade7a4dee2339a8c84bbb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: operator 0xda5bdbe4d105d959b97ade7a4dee2339a8c84bbb is set
  for:
  - notes
- id: op5
  call: '0x111f686ff7e5361e87d632376a82d894a33fdcd4'
  data: '0x13e7c9d8000000000000000000000000b2e3978ddf13dc7210f8467baa5336509e5c26ca'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: operator 0xb2e3978ddf13dc7210f8467baa5336509e5c26ca is set
  for:
  - notes
- id: op6
  call: '0x111f686ff7e5361e87d632376a82d894a33fdcd4'
  data: '0x13e7c9d800000000000000000000000033abedb42f5237396a2fdc99a10968e0cb15275e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: operator 0x33abedb42f5237396a2fdc99a10968e0cb15275e is set
  for:
  - notes
- id: op7
  call: '0x111f686ff7e5361e87d632376a82d894a33fdcd4'
  data: '0x13e7c9d80000000000000000000000004720b371581077a481beece907276df9d0302f2b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: operator 0x4720b371581077a481beece907276df9d0302f2b is set
  for:
  - notes
- id: op8
  call: '0x111f686ff7e5361e87d632376a82d894a33fdcd4'
  data: '0x13e7c9d8000000000000000000000000548088f4df4c3307b0dbca669bd6c113d707e0e9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: operator 0x548088f4df4c3307b0dbca669bd6c113d707e0e9 is set
  for:
  - notes
- id: op9
  call: '0x111f686ff7e5361e87d632376a82d894a33fdcd4'
  data: '0x13e7c9d8000000000000000000000000e1f2526a37b4e13c262437fa0a6885929d04da74'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: operator 0xe1f2526a37b4e13c262437fa0a6885929d04da74 is set
  for:
  - notes
- id: poolmanager
  bytecode: '0x8616ed1a686bdb577814db0377a102e82f5097d6'
  has: '04444c5dc75cb358380d2e3de08a905af1'
  says: the gated paths call the v4 pool manager 0x000000000004444c5dc75cb358380d2e3de08a90 (constant, then GAS CALL)
  for:
  - notes
- id: take
  bytecode: '0x8616ed1a686bdb577814db0377a102e82f5097d6'
  has: '0b0d9c0960e01b5f528460045230602452'
  says: the take path stores the account's own address (ADDRESS) as the call's second argument, so a take always pays the account
  for:
  - notes
- id: feebound
  bytecode: '0x8616ed1a686bdb577814db0377a102e82f5097d6'
  has: '5208013a02'
  says: the fee a caller may charge is the gas spent with the 21,000 intrinsic gas, times the gas price
  for:
  - notes

- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; own1271 and other1271 show the ERC-1271 check accepts the account own key only; the bytecode checks name the other caller the card describes"
  claims: "9f570f6d75096cae889a37a358614d34beb8d0c32c48b80c36a840171527ddc9"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: the delegation, the own-key ERC-1271 accept and other-key refuse, nine operators set (events and getters), and the gated paths bounded to the pool manager, take-to-the-account and the gas-times-price fee."
  claims: "bb22fe406883de99948a9c17bbb860b74af2838324ec66718237b988f0389794"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: the delegation, the own-key ERC-1271 accept and other-key refuse, nine operators set (events and getters), and the gated paths bounded to the pool manager, take-to-the-account and the gas-times-price fee."
  claims: "393e04e72e456d83d2ed60d0dc9580ab08cc5e05e8aca82a076932bba37d0288"
- who: "skylenet:T-01a2b168-a48b-774a-a381-82dbcd0fb5b5, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block: the account's delegation, own-key ERC-1271 accept and other-key refusal, nonce and balance, and the nine operators and gated bytecode match the card."
  claims: "393e04e72e456d83d2ed60d0dc9580ab08cc5e05e8aca82a076932bba37d0288"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x111f686ff7e5361e87d632376a82d894a33fdcd4)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0xf6e6a20c7fac6212616adef2a3ada049868fd62a57da49fbc1453df5eec97e4e) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x8616ed1a686bdb577814db0377a102e82f5097d6#code) is unverified bytecode with an operator list only the account itself can change; operators run its unlisted swap functions without a signature.
- The [account](https://etherscan.io/address/0x111f686ff7e5361e87d632376a82d894a33fdcd4) delegates to this code, has nonce 71 and holds 0.2486 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x8616ed1a686bdb577814db0377a102e82f5097d6. From the decompiled code: isValidSignature recovers a 65-byte signature and requires the account's address; addOperator and removeOperator run only for the account itself and write the operator mapping; operators reads it. Every other selector goes to a table whose entries require the caller to be marked 1 in the operator mapping at slot 0; they call Uniswap V3 pools' swap, token transfer, transferFrom and WETH withdraw without any signature: an operator acts for the account by its own key. With the hash and signature of the account's own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with another key's it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. As real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

At the block nine operators are set (OperatorAdded, blocks 25,337,776–26,407,824) and operators() is 1 for each. Their gated paths talk only to the v4 pool manager: take always pays the account itself (ADDRESS is the second call argument), the caller-chosen fee is bounded by gas times price, and no path moves assets to an operator.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x8616ed1a…). EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone. owner() and admin(): no answer. Sourcify/Blockscout for both addresses: not verified.
- Delegated accounts: 1 delegates to 0x8616ed1a at the block (XATU code diffs); this one holds the most ETH. Value: 0.25 ETH + 8 priced tokens = $45,424.
- The own-key call uses the authorization in transaction 0xf6e6a20c…: keccak256(0x05 || rlp([1, delegate, nonce])) with its (r, s, 27 + y_parity), which ecrecover returns as the account at the block.
- Ruled out: the delegate's own address as the row's subject (a contract nothing uses as an account). The account has a settled-removed row of the EIP-8151 review (sender gas limits), a different issue.
- OperatorAdded/OperatorRemoved logs over the account's full history to the block (Blockscout): 9 added, 0 removed; operators() called on the account for each of the nine: 1.
- The gated set was read from the decompiled bytecode: every gated entry ends in a call to the pool-manager constant; the only caller-chosen payout is the fee, bounded by gas times price. An operator's swap replay (0xd8321505…) shows a plain USDC/WETH pool swap and fee.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read for #1426: nothing consults the operator list is wrong (operator-gated swaps behind the fallback); kept a candidate.
- 2026-12-14: answered the open question (parithosh:01a25f3a-cd7a, Zhipu GLM): nine operators are set at the block; their gated paths only swap through the v4 pool manager, take to the account itself and charge a gas-bounded fee, so PQ-20 and funds-locked hold. Confirmed.

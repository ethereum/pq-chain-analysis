---
id: contract-111f686f-7702-own-key-only
format: 2
title: Account's own-key signatures stop if it takes this unverified logic as real code
status: candidate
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

The address is an EOA delegating to unverified 0x8616ed1a686bdb577814db0377a102e82f5097d6. From the decompiled code: the delegate has four functions. isValidSignature recovers a 65-byte signature and requires the account's address; addOperator and removeOperator run only for the account itself and write a mapping; operators reads it. Beyond those four, the dispatcher sends every other selector to a second table (offset 0x0a21) whose entries first require the caller to be marked 1 in the operator mapping at slot 0 (offset 0x0349); they call Uniswap V3 pools' swap, token transfer and transferFrom and WETH withdraw, without any signature. An operator therefore acts for the account by its own key, not the account's. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x8616ed1a686bdb577814db0377a102e82f5097d6)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x111f686ff7e5361e87d632376a82d894a33fdcd4: not verified
- Sourcify/Blockscout for 0x8616ed1a686bdb577814db0377a102e82f5097d6: not verified
- value at block 26,590,000: 0.25 ETH + 8 priced tokens = $45,424
- Delegated accounts: 1 accounts delegate to 0x8616ed1a at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.25 ETH + 8 priced tokens = $45,424.
- The own-key call uses the authorization in transaction 0xf6e6a20c7fac6212616adef2a3ada049868fd62a57da49fbc1453df5eec97e4e: the hash keccak256(0x05 || rlp([1, delegate, nonce])) and its (r, s, 27 + y_parity), which the ecrecover precompile returns as the account at the block.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.
- The account also has a settled-removed row of the EIP-8151 review (sender gas limits), a different issue.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read for #1426: the claim that nothing consults the operator list is wrong (operator-gated swap functions behind the fallback); kept a candidate.

### Questions

- Which operators this account has set at the block is not read. If one is set, can it move the account's assets out after a migration (to itself or only into swaps), so that PQ-20 and funds-locked still hold?

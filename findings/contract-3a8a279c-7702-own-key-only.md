---
id: contract-3a8a279c-7702-own-key-only
format: 2
title: Swap-signing account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x3a8a279c9347fefe4a66120dbe7ab5c48ccb024a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3a8a279c9347fefe4a66120dbe7ab5c48ccb024a#code
  proxy_of:
  copies: 68
  family: '0x98321453c3cd60bc9302f3932892d32a55a917acf4fb10e10a07b276e052d673'
  upgradeable:
  admin:
value:
  usd: 3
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
  code: '0x3a8a279c9347fefe4a66120dbe7ab5c48ccb024a'
  is: delegation
  target: '0xdb82899600303e49ea80576bdd1c936aea1db83e'
  says: the account's code is an EIP-7702 delegation to an unverified signed swap helper
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x3a8a279c9347fefe4a66120dbe7ab5c48ccb024a'
  is: 72
  says: 'the account''s transaction nonce is 72: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a8a279c9347fefe4a66120dbe7ab5c48ccb024a'
  is: '2421076553708313'
  says: the account holds 0.00242 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0xdb82899600303e49ea80576bdd1c936aea1db83e'
  has: '8073ffffffffffffffffffffffffffffffffffffffff163073ffffffffffffffffffffffffffffffffffffffff1614610838576040517f08c379a0'
  says: 'the code compares an address with ADDRESS (the account) and otherwise prepares a revert with a reason'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xdb82899600303e49ea80576bdd1c936aea1db83e'
  has: '6020604051602081039080840390855afa'
  says: 'the code has a STATICCALL in the shape solc emits for ecrecover'
  for:
  - evidence-1
- id: swap
  selector: '0xdb82899600303e49ea80576bdd1c936aea1db83e'
  fn: swapExactTokensForETHSupportingFeeOnTransferTokens(uint256,uint256,address[],address,uint256)
  says: 'the code has the selector of the Uniswap V2 router''s token-to-ETH swap'
  for:
  - evidence-2
- id: approve
  selector: '0xdb82899600303e49ea80576bdd1c936aea1db83e'
  fn: approve(address,uint256)
  says: 'the code has the selector of approve'
  for:
  - evidence-2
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
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-ef70-759a-9b5e-e504d578ee1a, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the bytecode recovers the signer and compares it with ADDRESS (pc 0x7e2-0x7f9), then swaps through the Uniswap V2 router; no storage or other key is read"
  claims: "fc72dcecbe36a367e5b4815529e0ca83c12c4acc2ab56d407a2e618f02ff60c9"
related: []
---

## What happens

This account runs an unverified swap helper through an EIP-7702 delegation, which keeps working. Its one entry swaps the account's tokens for ETH only on a signature recovering the account itself. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0xdb82899600303e49ea80576bdd1c936aea1db83e#code) compares the recovered signer with the account's own address and reverts when they differ.
- The [same code](https://etherscan.io/address/0xdb82899600303e49ea80576bdd1c936aea1db83e#code) then approves the token to a Uniswap V2 router and calls its token-to-ETH swap.
- The [account](https://etherscan.io/address/0x3a8a279c9347fefe4a66120dbe7ab5c48ccb024a) delegates to this logic, has nonce 72 and holds 0.00242 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xdb82899600303e49ea80576bdd1c936aea1db83e (bytecode only, 5,775 bytes). Read from a disassembly: the dispatcher knows one selector, 0x9aebfad6, and plain ETH transfers. 0x9aebfad6 recovers a signer (STATICCALL at pc 0x7af) and requires it to EQ ADDRESS (pc 0x7e2-0x7f9), else it reverts with a reason; then it approves the token to the Uniswap V2 router 0x7a250d56 and calls swapExactTokensForETHSupportingFeeOnTransferTokens. The code has no SLOAD or SSTORE: no stored key, owner or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so what it holds locks. 68 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xdb82899600303e49ea80576bdd1c936aea1db83e)
- the delegate 0xdb82899600303e49ea80576bdd1c936aea1db83e is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x3a8a279c9347fefe4a66120dbe7ab5c48ccb024a: not verified
- Sourcify/Blockscout/Routescan for 0xdb82899600303e49ea80576bdd1c936aea1db83e: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $3
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key, owner or module: the only recovered address is compared with ADDRESS, and the code reads no storage.
- Copies: 68 accounts delegate to 0xdb82899600303e49ea80576bdd1c936aea1db83e at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; `copies` (68) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 68, every account on the delegate at block 26,650,000 (#3670).

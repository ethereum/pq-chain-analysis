---
id: contract-424af753-7702-own-key-only
format: 2
title: Token-moving account can no longer act if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x424af7536bed1201d67ec27b6849419bae68070b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x424af7536bed1201d67ec27b6849419bae68070b#code
  proxy_of:
  copies: 3
  family: '0xf80fb6c5c8bfc8fb40508c2c5addebc8db924cfc289871d26d2d3a8ca5565307'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x424af7536bed1201d67ec27b6849419bae68070b'
  is: delegation
  target: '0xb3c773d806513cd081895d1557415416864c503a'
  says: the account's code is an EIP-7702 delegation to an unverified signed ERC-20 mover
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x424af7536bed1201d67ec27b6849419bae68070b'
  is: 19
  says: 'the account''s transaction nonce is 19: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x424af7536bed1201d67ec27b6849419bae68070b'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: from
  bytecode: '0xb3c773d806513cd081895d1557415416864c503a'
  has: '6001600160a01b03881630036101955781421161041d'
  says: 'the code subtracts an argument from ADDRESS (the account), jumps away when they differ, then compares a deadline with TIMESTAMP'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own
  bytecode: '0xb3c773d806513cd081895d1557415416864c503a'
  has: '60015afa15610b68575f516001600160a01b03918216911603610b5957565b635cd5d233'
  says: 'the code calls the ecrecover precompile 0x01, compares the result with an address and otherwise prepares the error 0x5cd5d233'
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: sel
  selector: '0xb3c773d806513cd081895d1557415416864c503a'
  fn: moveERC20(address,address,address[],uint256,bytes)
  says: 'the code has the selector of moveERC20'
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
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs an unverified ERC-20 mover through an EIP-7702 delegation, which keeps working. A relayer may submit a move of its tokens, but it runs only on a signature recovering the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0xb3c773d806513cd081895d1557415416864c503a#code) requires the from argument of moveERC20 to be the account itself.
- The [same code](https://etherscan.io/address/0xb3c773d806513cd081895d1557415416864c503a#code) then requires the recovered signer to equal that from argument, else reverts.
- The [account](https://etherscan.io/address/0x424af7536bed1201d67ec27b6849419bae68070b) delegates to this logic, has nonce 19 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xb3c773d806513cd081895d1557415416864c503a (bytecode only, 3,007 bytes). Read from a disassembly: moveERC20(address,address,address[],uint256,bytes) (0x325ac9d4) requires its from argument to equal ADDRESS (pc 0x2b8-0x2bf), checks the deadline, recovers the EIP-712 signer (STATICCALL to 0x01 at pc 0xb3e) and requires it to equal from (pc 0xb4e-0xb57, else 0x5cd5d233), then bumps the per-caller nonce (SSTORE at pc 0x3e8). The other entries (executeMoveERC20 0x14c0f80c, 0x5b230bca) require CALLER == the immutable delegate address. The domain includes chain id and the verifying contract. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act through this logic. 3 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xb3c773d806513cd081895d1557415416864c503a)
- the delegate 0xb3c773d806513cd081895d1557415416864c503a is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x424af7536bed1201d67ec27b6849419bae68070b: not verified
- Sourcify/Blockscout/Routescan for 0xb3c773d806513cd081895d1557415416864c503a: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key at the account: the signed path compares the recovered signer with from, which must equal ADDRESS.
- Copies: 3 accounts delegate to 0xb3c773d806513cd081895d1557415416864c503a at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.

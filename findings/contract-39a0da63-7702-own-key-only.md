---
id: contract-39a0da63-7702-own-key-only
format: 2
title: Permit2-helper account can no longer act if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x39a0da639eb228d7039381114923caec04508d46"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x39a0da639eb228d7039381114923caec04508d46#code
  proxy_of:
  copies: 26
  family: '0x22f0dd3af782e411c8c7cdd93233b6db2f0f1e67ebee99f6006796242330aad8'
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
  code: '0x39a0da639eb228d7039381114923caec04508d46'
  is: delegation
  target: '0x5ddc2b7e1a5a1a7813b82a6e5a5d15d7be88ffc2'
  says: the account's code is an EIP-7702 delegation to an unverified Permit2 and WETH helper
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x39a0da639eb228d7039381114923caec04508d46'
  is: 10
  says: 'the account''s transaction nonce is 10: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x39a0da639eb228d7039381114923caec04508d46'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x5ddc2b7e1a5a1a7813b82a6e5a5d15d7be88ffc2'
  has: '306001600160a01b038216036106455750630b135d3f60e11b'
  says: 'the code subtracts an address from ADDRESS (the account) and, when they are equal, builds the ERC-1271 magic value 0x1626ba7e'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  selector: '0x5ddc2b7e1a5a1a7813b82a6e5a5d15d7be88ffc2'
  fn: isValidSignature(bytes32,bytes)
  says: 'the code has the selector of isValidSignature(bytes32,bytes)'
  for:
  - what
- id: permit2
  bytecode: '0x5ddc2b7e1a5a1a7813b82a6e5a5d15d7be88ffc2'
  has: '6e22d473030f116ddee9f6b43ac78ba39063edd9444b90833061056160'
  says: 'the code pushes the Permit2 address and the selector 0xedd9444b and passes ADDRESS as an argument'
  for:
  - evidence-2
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
reviews:
- who: "skylenet:T-01a28ba2-ef70-759a-9b5e-e504d578ee1a, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the bytecode returns the ERC-1271 magic value only when the recovery equals ADDRESS (pc 0x62d), and Permit2 is called with the account as owner; it holds nothing"
  claims: "671d30eaee608665c2d2d074dd803388d9849ebca5bb4ccc1f2af980a20b0585"
related: []
---

## What happens

This account runs an unverified Permit2 helper through an EIP-7702 delegation, which keeps working. Its ERC-1271 check, which Permit2 relies on for its transfers, accepts only the account's own key. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0x5ddc2b7e1a5a1a7813b82a6e5a5d15d7be88ffc2#code) returns the ERC-1271 magic value only when the recovered signer equals the account's own address.
- The [same code](https://etherscan.io/address/0x5ddc2b7e1a5a1a7813b82a6e5a5d15d7be88ffc2#code) calls Permit2's permitTransferFrom with the account itself as owner, so Permit2 asks that check.
- The [account](https://etherscan.io/address/0x39a0da639eb228d7039381114923caec04508d46) delegates to this logic, has nonce 10 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x5ddc2b7e1a5a1a7813b82a6e5a5d15d7be88ffc2 (bytecode only, 2,453 bytes). Read from a disassembly: isValidSignature recovers (STATICCALL at pc 0x605) and returns 0x1626ba7e only when the result equals ADDRESS (SUB at pc 0x62d). Entry 0x0488df3b wraps ETH into WETH, approves Permit2 and calls Permit2.permitTransferFrom (0xedd9444b) with owner = address(this) (pc 0x554), so Permit2 checks the signature through this account's isValidSignature, which is the own key. No stored key or owner was found. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act through this logic. 26 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x5ddc2b7e1a5a1a7813b82a6e5a5d15d7be88ffc2)
- the delegate 0x5ddc2b7e1a5a1a7813b82a6e5a5d15d7be88ffc2 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x39a0da639eb228d7039381114923caec04508d46: not verified
- Sourcify/Blockscout/Routescan for 0x5ddc2b7e1a5a1a7813b82a6e5a5d15d7be88ffc2: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key, owner or module: the only recovered address is compared with ADDRESS.
- Copies: 26 accounts delegate to 0x5ddc2b7e1a5a1a7813b82a6e5a5d15d7be88ffc2 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; `copies` (26) is the finder's scan count and stays unconfirmed until its list is published.
- 2026-12-24: copies stay 26, every account on the delegate at block 26,650,000 (#3670).

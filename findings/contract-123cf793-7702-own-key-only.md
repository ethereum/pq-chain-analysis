---
id: contract-123cf793-7702-own-key-only
format: 2
title: 'Account''s own-key signatures stop if it takes this unverified logic as real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.'
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x123cf79338fbecf83615bc16660a0fc22e401456"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x27d1f59350e70d041507fb781f5b7e44f6787482#code
  proxy_of:
  copies: 1
  family: '0xe35fcbe117aa84df2644ae21813b590ca1ba964f571aa842dec7cdd8b27508cb'
  upgradeable:
  admin:
value:
  usd: 44
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: onchain
checks:
- id: 'deleg'
  code: '0x123cf79338fbecf83615bc16660a0fc22e401456'
  is: 'delegation'
  target: '0x27d1f59350e70d041507fb781f5b7e44f6787482'
  says: 'the account''s code is an EIP-7702 delegation to 0x27d1f59350e70d041507fb781f5b7e44f6787482'
  for:
  - what
  - justification
  - evidence-3
- id: 'nonce'
  nonce: '0x123cf79338fbecf83615bc16660a0fc22e401456'
  is: 34
  says: 'the account''s nonce is 34'
  for:
  - evidence-3
- id: 'bal'
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0x123cf79338fbecf83615bc16660a0fc22e401456']
  is: '31024653302289775'
  says: 'the account holds 0.031 ETH'
  for:
  - evidence-3
- id: 'signed'
  tx: '0x3ccf176620a8fe46c045474ece444b3619238771039e635584ee60e54a6893b5'
  to: '0x123cf79338fbecf83615bc16660a0fc22e401456'
  ok: true
  says: 'a relayer''s call of the signed path 0xa4044e9d on the account succeeded'
  for:
  - what
  - evidence-1
  - justification
- id: 'sel'
  bytecode: '0x27d1f59350e70d041507fb781f5b7e44f6787482'
  has: 'a4044e9d'
  says: 'the delegate dispatches the signed path 0xa4044e9d'
  for:
  - evidence-2
- id: 'guard'
  bytecode: '0x27d1f59350e70d041507fb781f5b7e44f6787482'
  has: '566dcfbf'
  says: 'the signed path reverts NotTheAccount(address) when the recovered signer is not the account itself'
  for:
  - what
  - notes
- id: 'no1271'
  selector: '0x27d1f59350e70d041507fb781f5b7e44f6787482'
  fn: 'isValidSignature(bytes32,bytes)'
  absent: true
  says: 'the delegate has no ERC-1271 function'
  for:
  - evidence-2
  - notes
- id: 'eip'
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - what
  - justification
  - action
- id: 'eip3607'
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
  - notes
sources:
  - who: "skylenet:01a26141-617a-72c1-8f0c-f924eb7e9138"
    date: 2026-12-10
    by: ai-assisted
    verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Replay and disassembly agree: the only ecrecover sits on 0xa4044e9d and must return the account itself; no storage, no ERC-1271, path live at the block."
  claims: "dd07b4e712734ca5802b5bea824d44fe997913ff8d9e868a8f029482cd77d986"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. A relayer may run its signed order only with a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- A relayer's [call](https://etherscan.io/tx/0x3ccf176620a8fe46c045474ece444b3619238771039e635584ee60e54a6893b5) of the signed order succeeded; its 0xa4044e9d requires ecrecover to return the address the code runs at.
- The [delegate](https://etherscan.io/address/0x27d1f59350e70d041507fb781f5b7e44f6787482#code) is unverified bytecode with no ERC-1271 function.
- The [account](https://etherscan.io/address/0x123cf79338fbecf83615bc16660a0fc22e401456) delegates to this code, has nonce 34 and holds 0.031 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x27d1f593. 0xa4044e9d takes an order and a 65-byte EIP-712 signature over a digest bound to the chain, the account's own address (the domain's verifying contract) and the order's fields; the signature's s-value must be in the low half of the curve, ecrecover must return a nonzero address, and it must equal ADDRESS, else the path reverts NotTheAccount(address). A pre-check compares an order amount with the account's balance (InsufficientBalance). 0x4c5b54cb and 0x59383405 are sibling order entry points, and the remaining entries are getters and ERC-1155-like hooks. No ERC-1271 selector, no stored signer, no per-signature nonce or counter, and no deadline compared with the block time were found; the code reads no storage. Under EIP-8151 a delegation keeps recovering; as real code ecrecover returns nothing for it, and EIP-3607 stops it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x27d1f59350e70d041507fb781f5b7e44f6787482)
- Sourcify/Blockscout for the account and the delegate: not verified
- value at block 26,590,000: 0.031 ETH + 0 priced tokens = $44
- Accounts delegated to this code at block 26,590,000: 1 (XATU code diffs from block 26,438,999, each account's latest delegation)
- Replayed 0x3ccf176620a8fe46c045474ece444b3619238771039e635584ee60e54a6893b5 with cast run -t --quick: its ecrecover returned 0x123cf79338fbecf83615bc16660a0fc22e401456, then the call executed
- Disassembled the delegate's runtime at block 26,590,000: 0xa4044e9d builds the EIP-712 digest from a constant typehash, CHAINID and ADDRESS, then requires a 65-byte signature, an s-value at most the curve's half-order, a nonzero ecrecover result, and recovered == ADDRESS; the one ecrecover in the code sits on this path and its mismatch revert is NotTheAccount(address). No SLOAD, no TIMESTAMP, no ERC-1271 selector
- State of the signed path at block 26,590,000: live. A real transaction ran it; its guards (the own-key check and the signature's shape checks) can reject a signature but none closes the path, and no flag, cap, counter or setter in the code can open or close it (the code stores nothing)
- Ruled out: an ERC-1271 function (selector absent) and a stored signer in the delegate's dispatch (no SLOAD anywhere)

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed by parithosh:01a25fd0-9680 (Zhipu GLM): the guard read verified from the replay trace and the runtime disassembly (65-byte signature, half-order s, recovered must equal the account, no storage), and the path's state added.

---
id: contract-e75b6e48-7702-own-key-only
format: 2
title: Rescue-logic account stops working if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xe75b6e48b365397d23043b07b22166b33e30e5fe"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe75b6e48b365397d23043b07b22166b33e30e5fe#code
  proxy_of:
  copies: 11
  family: '0xa90a36ef739a6fe7392b7daa9344cb2ef62ecf744eadc2f933b538d88b54ae70'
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
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xe75b6e48b365397d23043b07b22166b33e30e5fe'
  is: delegation
  target: '0x0d51a448891cb68cc94942c295fe89d40d97aab1'
  says: the account's code is an EIP-7702 delegation to the logic at 0x0d51a448
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xe75b6e48b365397d23043b07b22166b33e30e5fe'
  is: 141
  says: 'the account''s transaction nonce is 141: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe75b6e48b365397d23043b07b22166b33e30e5fe'
  is: '7250678048743'
  says: the account holds 0.00000725 ETH
  for:
  - evidence-3
- id: rescue
  bytecode: '0x0d51a448891cb68cc94942c295fe89d40d97aab1'
  has: 63443bf3fe1461034d57
  says: the dispatch of the coordinator entry 0x443bf3fe (rescue)
  for:
  - evidence-1
  - what
- id: cosig
  bytecode: '0x0d51a448891cb68cc94942c295fe89d40d97aab1'
  has: 8c6001600160a01b0316610a158288886121d5565b6001600160a01b031614610a3c57604051638baa579f60e01b81
  says: an address argument compared by EQ with the recovery routine's result, else revert with error 0x8baa579f
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  bytecode: '0x0d51a448891cb68cc94942c295fe89d40d97aab1'
  has: 336001600160a01b037f0000000000000000000000000d51a448891cb68cc94942c295fe89d40d97aab11614610c6a57
  says: CALLER compared by EQ with the logic's own deployed address, the gate of the account-side entries
  for:
  - evidence-1
  - what
- id: sel1271
  selector: '0x0d51a448891cb68cc94942c295fe89d40d97aab1'
  fn: isValidSignature(bytes32,bytes)
  says: the logic has the ERC-1271 isValidSignature function
  for:
  - evidence-2
- id: own
  bytecode: '0x0d51a448891cb68cc94942c295fe89d40d97aab1'
  has: 5f6001600160a01b037f0000000000000000000000000d51a448891cb68cc94942c295fe89d40d97aab1163003610be8576040516282b42960e81b815260040160405180910390fd5b30610bf48585856121d5565b6001600160a01b031603610c1057
  says: a check that ADDRESS is not the logic's own address, then ADDRESS subtracted from the recovery routine's result
  for:
  - action
  - evidence-2
  - justification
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

This account runs unverified rescue logic through an EIP-7702 delegation, which keeps working. A rescue runs only through the logic's coordinator, after a signature recovering the account itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x0d51a448891cb68cc94942c295fe89d40d97aab1#code) moves the account's tokens only on its coordinator's call, after a signature that recovers the account.
- Its [ERC-1271 check](https://etherscan.io/address/0x0d51a448891cb68cc94942c295fe89d40d97aab1#code) passes only when the signature recovers the account itself.
- The [account](https://etherscan.io/address/0xe75b6e48b365397d23043b07b22166b33e30e5fe) delegates to this logic, has nonce 141 and holds 0.00000725 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x0d51a448891cb68cc94942c295fe89d40d97aab1, which is both a coordinator (at its own address) and the account logic. On the coordinator, rescue (0x443bf3fe) and moveERC20 (0x325ac9d4) recover the signer of an EIP-712 digest (routine 0x21d5) and require it to equal the account argument (pc 0xa01-0xa2f, 0x10ea-0x1108, error 0x8baa579f), with nonces keyed by account and caller. On the account, executeRescue (0x6299cbbf) and executeMoveERC20 (0x3170437f) require CALLER to equal the coordinator, the logic's immutable own address (pc 0xc23-0xc52). isValidSignature runs only away from the coordinator and requires the recovered signer to equal ADDRESS (pc 0xb9f-0xc02). The coordinator's owner can pause, block accounts and set the fee wallet; the fee rate is a constant (FEE_BPS). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 11 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x0d51a448891cb68cc94942c295fe89d40d97aab1)
- the delegate 0x0d51a448891cb68cc94942c295fe89d40d97aab1 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xe75b6e48b365397d23043b07b22166b33e30e5fe: not verified
- Sourcify/Blockscout/Routescan for 0x0d51a448891cb68cc94942c295fe89d40d97aab1: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $0
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Bytecode read (disassembly of the runtime code at the block): the dispatcher (rescue, moveERC20, executeRescue, executeMoveERC20, isValidSignature, pause, blockAccount, setFeeWallet, transferOwnership and views), the recovery comparisons and the coordinator gate. Each checked byte sequence occurs once in the code.
- Ruled out: the coordinator's owner authorising a rescue: its setters (pause, blockAccount, setFeeWallet) change no signer, as far as traced.
- Copies: 11 accounts delegate to 0x0d51a448891cb68cc94942c295fe89d40d97aab1 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The coordinator path was traced only in part from bytecode; that the compared argument is the account the coordinator then calls is taken from the classification record.

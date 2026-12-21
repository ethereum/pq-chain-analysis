---
id: contract-e75b6e48-7702-own-key-only
format: 2
title: Rescue-logic account stops working if it moves to real code
status: confirmed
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
- id: coord-move
  bytecode: '0x0d51a448891cb68cc94942c295fe89d40d97aab1'
  has: '8a6001600160a01b03166110fe8288886121d5565b6001600160a01b03161461112557604051638baa579f60e01b815260040160405180910390fd5b61113082600161336a565b6001600160a01b038c165f90815260208181526040808320338452909152808220929092559051909250633170437f60e01b9150611178908b908b908b90879060240161340a565b604051602081830303815290604052906001600160e01b0319166020820180516001600160e01b03838183161783525050505090505f5f8b6001600160a01b0316836040516111c791906133c0565b5f604051808303815f865af1'
  says: 'moveERC20''s compare at 0x10ea (DUP11) and call at 0x11b0 (DUP12) take the same account argument: the recovery equals the account it calls'
  for:
  - notes
  - what
  - evidence-1
- id: coord-rescue-cmp
  bytecode: '0x0d51a448891cb68cc94942c295fe89d40d97aab1'
  has: '8c6001600160a01b031661271b8287876121d5'
  says: rescue's signature helper compares the recovery with the account argument (DUP13 at 0x2707)
  for:
  - notes
- id: coord-rescue-call
  bytecode: '0x0d51a448891cb68cc94942c295fe89d40d97aab1'
  has: '5b5f61151f8c8c8c8c8c8c8c8c8c8c612530565b90505f636299cbbf60e01b8c8c8c8c8c8c886040516024016115479796959493929190613447565b604051602081830303815290604052906001600160e01b0319166020820180516001600160e01b03838183161783525050505090505f5f8e6001600160a01b0316348460405161159791906133c0565b5f6040518083038185875af1'
  says: rescue passes the account argument to the signature helper and calls that same argument (DUP15) with executeRescue at 0x15a3
  for:
  - notes
- id: bal-steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe75b6e48b365397d23043b07b22166b33e30e5fe'
  is: '1'
  says: the account holds 1 wei of stETH
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: the coordinator compares the recovery with the account it then calls with executeMoveERC20/executeRescue (pc 0x10ea, 0x11b0, 0x2707, 0x157f); its owner only pauses and sets fees"
  claims: "97927e398b6f2c80ceed0f6f3cdda4f3848cc07487919328301170aecf0c2614"
related: []
---

## What happens

This account runs unverified rescue logic through an EIP-7702 delegation, which keeps working. A rescue runs only through the logic's coordinator, after a signature recovering the account itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x0d51a448891cb68cc94942c295fe89d40d97aab1#code) moves the account's tokens only on its coordinator's call, after a signature that recovers the account.
- Its [ERC-1271 check](https://etherscan.io/address/0x0d51a448891cb68cc94942c295fe89d40d97aab1#code) passes only when the signature recovers the account itself.
- The [account](https://etherscan.io/address/0xe75b6e48b365397d23043b07b22166b33e30e5fe) delegates to this logic, has nonce 141 and holds 0.00000725 ETH and 1 wei of stETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x0d51a448891cb68cc94942c295fe89d40d97aab1, both coordinator and account logic. On the coordinator, rescue (0x443bf3fe), moveERC20 (0x325ac9d4) and 0x0cac494d recover the signer of an EIP-712 digest (routine 0x21d5) and require it to equal the account argument (pc 0x2707, 0x10ea, 0xa01; error 0x8baa579f); moveERC20 and rescue then call that same argument with executeMoveERC20 (0x3170437f) or executeRescue (0x6299cbbf) (pc 0x11b0, 0x157f), and 0x0cac494d calls it with 0x6f04f35d (pc 0xaec), which only logs. On the account, executeRescue and executeMoveERC20 require CALLER to equal the coordinator (pc 0xc23-0xc52, 0x1723-0x176a), and 0x6f04f35d requires the same (pc 0x195e-0x1989). isValidSignature runs only away from the coordinator and requires the recovered signer to equal ADDRESS (pc 0xb9f-0xc02). The coordinator's owner can pause, block accounts and set the fee wallet; the fee rate is constant (FEE_BPS). As a delegation it keeps recovering under EIP-8151; as real code ecrecover returns nothing for it and EIP-3607 stops it sending: it could no longer act. 11 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (delegation to 0x0d51a448891cb68cc94942c295fe89d40d97aab1)
- the delegate 0x0d51a448891cb68cc94942c295fe89d40d97aab1 is not a proxy running the EIP-1967 slot: the code that runs is the delegate's
- Sourcify/Blockscout/Routescan for 0xe75b6e48b365397d23043b07b22166b33e30e5fe and 0x0d51a448891cb68cc94942c295fe89d40d97aab1: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $0
- Etherscan's getsourcecode returned no source at 2026-12-18.
- Bytecode read: the dispatcher, the comparisons and the coordinator gate; each checked byte sequence occurs once.
- Coordinator path: in moveERC20 the value compared with the recovery (DUP11 at 0x10ea) and the call target (DUP12 at 0x11b0) are the same argument; in rescue the compare (0x2707) and the call at 0x15a3 use it; 0x0cac494d compares it (0xa01) and calls it with 0x6f04f35d (0xaec).
- Ruled out: the coordinator's owner: its setters change no signer and move no funds.
- Copies: 11 accounts delegate to 0x0d51a448891cb68cc94942c295fe89d40d97aab1 at block 26,650,000 (XATU code diffs); this card holds the most.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; the coordinator path read: the account compared with the recovery is the one called with executeMoveERC20/executeRescue, and 0x0cac494d only emits events; `copies` (11) is the finder's scan count and stays unconfirmed until its list is published.

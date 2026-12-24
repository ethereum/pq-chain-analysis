---
id: contract-04e98290-7702-own-key-only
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
  address: "0x04e98290c8bb91d2705c0b3040cb1ed755c2d2ff"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x04e98290c8bb91d2705c0b3040cb1ed755c2d2ff#code
  proxy_of:
  copies: 3
  family: '0x9f5674d82542fa9e50beb5f4e20652609952c3cecd4a674ddb83a99e2d0f78e7'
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
  code: '0x04e98290c8bb91d2705c0b3040cb1ed755c2d2ff'
  is: delegation
  target: '0x89f0312a97f9e243b56a25bc344f74878548acf0'
  says: the account's code is an EIP-7702 delegation to the logic at 0x89f0312a
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x04e98290c8bb91d2705c0b3040cb1ed755c2d2ff'
  is: 136
  says: 'the account''s transaction nonce is 136: an EOA key holder has signed for it'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x04e98290c8bb91d2705c0b3040cb1ed755c2d2ff'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: rescue
  bytecode: '0x89f0312a97f9e243b56a25bc344f74878548acf0'
  has: 8063443bf3fe146105b95780
  says: the dispatch of the router entry 0x443bf3fe (rescue)
  for:
  - evidence-1
  - what
- id: sig
  bytecode: '0x89f0312a97f9e243b56a25bc344f74878548acf0'
  has: 5b90611572565b909291926115ae565b160361132557565b604051638baa579f60e01b
  says: the result of the recovery routines 0x1572 and 0x15ae masked and subtracted from an address, else error 0x8baa579f
  for:
  - action
  - evidence-1
  - justification
  - what
- id: entry
  bytecode: '0x89f0312a97f9e243b56a25bc344f74878548acf0'
  has: 80630bcc238f14610c115780
  says: the dispatch of the account-side entry 0x0bcc238f
  for:
  - evidence-1
  - what
- id: gate
  bytecode: '0x89f0312a97f9e243b56a25bc344f74878548acf0'
  has: 7f00000000000000000000000089f0312a97f9e243b56a25bc344f74878548acf0168033149081159161023057
  says: CALLER compared by EQ with the logic's own deployed address, the gate of the account-side entry
  for:
  - evidence-1
  - what
- id: paused
  call: '0x89f0312a97f9e243b56a25bc344f74878548acf0'
  fn: paused()(bool)
  is: 'false'
  says: the logic's signed path is not paused
  for:
  - what
- id: blocked
  storage: '0x89f0312a97f9e243b56a25bc344f74878548acf0'
  slot: '0xd59168401378bc97d2c3070ac76f235ffac85eec41f40dd6cefbf3df61e69410'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the router's block flag for this account (mapping at slot 4) is not set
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
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs the router path: the account answers only the logic's own address, which calls it only after the recovered signer equals it; checks ok at 26650000"
  claims: "a6449ee3593217f4f4acbef1e406e6654f5e5fd523157c145f5a97889f62fe1d"
related: []
---

## What happens

This account runs unverified rescue logic through an EIP-7702 delegation, which keeps working. A rescue runs only through the logic's router, after a signature recovering the account itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x89f0312a97f9e243b56a25bc344f74878548acf0#code) acts for the account only on its router's call, after a signature that recovers the account.
- The [account](https://etherscan.io/address/0x04e98290c8bb91d2705c0b3040cb1ed755c2d2ff) delegates to this logic, has nonce 136 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x89f0312a97f9e243b56a25bc344f74878548acf0, which is both a router (at its own address) and the account logic. On the router, rescue (0x443bf3fe) and moveERC20 (0x325ac9d4) build an EIP-712 digest with the account as verifying contract (pc 0x12a6-0x12c4), recover the signer (routines 0x1572, 0x15ae) and require it to equal the account (pc 0x131e-0x1323, else error 0x8baa579f), then call the account's entry 0x0bcc238f (built at pc 0xb98). At the account, that entry runs only when CALLER is the router, the logic's immutable own address (pc 0x185-0x1b1), and then makes the call. The router's owner (Ownable2Step) can pause, block accounts, set the fee wallet and the fee rate; it changes no signer. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 3 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x89f0312a97f9e243b56a25bc344f74878548acf0)
- the delegate 0x89f0312a97f9e243b56a25bc344f74878548acf0 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x04e98290c8bb91d2705c0b3040cb1ed755c2d2ff: not verified
- Sourcify/Blockscout/Routescan for 0x89f0312a97f9e243b56a25bc344f74878548acf0: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Bytecode read (disassembly of the runtime code at the block): the dispatcher (rescue, moveERC20, 0x0bcc238f, pause, setFeeBps, setFeeWallet, Ownable2Step and views), the router's signer comparison and the account-side gate. Each checked byte sequence occurs once in the code.
- Ruled out: the router's owner authorising a rescue: its setters change the fee, the pause flag and the blocked list only, as far as traced.
- Copies: 3 accounts delegate to 0x89f0312a97f9e243b56a25bc344f74878548acf0 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path that moves value or changes the account's state, listed per selector with its comparisons, follows the router path above. Owner functions write only router storage. As real code the account fails the 0xef0100 check, recovers nothing and cannot send; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies 3 -> 3 (#3670).

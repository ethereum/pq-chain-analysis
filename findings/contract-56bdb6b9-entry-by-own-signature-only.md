---
id: contract-56bdb6b9-entry-by-own-signature-only
format: 2
title: Traders whose accounts take real code can no longer trade on this exchange
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a trader moves its own account to real code; its balance still leaves by its own withdrawal
  call.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  code: bytecode
  code_url: https://etherscan.io/address/0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfeedfacefcbd690a994985e0f542a7b228163b6a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell traders that orders signed by accounts with real code stop settling; withdrawals by their own call
  keep working.
evidence_level: bytecode
checks:
- id: gate
  bytecode: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  has: 5b6001546000908190819081908190600160a060020a031633146112c357600080fd5b
  says: the batch trade function first requires the caller to be the maintainer stored in slot 1
  for:
  - evidence-2
  - what
- id: prefix
  bytecode: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signed order hashes are wrapped in the Ethereum signed-message prefix before recovery
  for:
  - what
- id: maker
  bytecode: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  has: 5b8560026020020151600160a060020a0316600130
  says: the first recovery loads order address 2 (the maker) beside precompile address 1 and this contract's address
  for:
  - evidence-1
  - what
- id: maker-cmp
  bytecode: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  has: 5b50505060206040510351600160a060020a03161415156119575760059250611bee56
  says: the recovered address must equal the maker, else the trade fails with error code 5
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker
  bytecode: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  has: 5b8560036020020151600160a060020a03166001308882
  says: the second recovery loads order address 3 (the taker) beside precompile address 1
  for:
  - evidence-1
  - what
- id: taker-cmp
  bytecode: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  has: 5b50505060206040510351600160a060020a0316141515611ad45760059250611bee56
  says: the recovered address must equal the taker, else the trade fails with error code 5
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allgas
  bytecode: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  has: 865af115801561193457
  says: the maker's recovery passes all remaining gas to the precompile
  for:
  - evidence-1
- id: no1271
  bytecode: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  bytecode: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: reqw-flag
  bytecode: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  has: 5b3360009081526008602052604090205460ff1615610e5f57600080fd
  says: a withdrawal request is refused only while the caller already has one pending
  for:
  - what
- id: reqw-store
  bytecode: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  has: 5b6000848152600660209081526040808320805460ff199081166001908117909255600784528285208054600160a060020a031990811633908117835543600384
  says: the withdrawal request records the caller as its owner and the current block number
  for:
  - action
  - what
- id: wd-user
  bytecode: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  has: 5b600084815260076020526040902054600160a060020a03848116911614610ffb57600080fd
  says: withdraw requires the caller to be the pending withdrawal's owner; no signature is asked
  for:
  - action
  - justification
  - what
- id: wd-wait
  bytecode: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  has: 5b60008481526007602052604081206003015411801561107757506000848152600760205260409020600301546018439190910310155b151561108257600080fd
  says: withdraw goes through once 24 blocks have passed since the request
  for:
  - action
  - what
- id: wd-eth
  bytecode: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  has: 519081900360a00190a1600160a060020a03891615156111f657604051600160a060020a038b169089156108fc02908a906000818181858888f1935050
  says: withdraw pays ETH with a 2,300-gas transfer and a token by a transfer call
  for:
  - notes
- id: maint
  call: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  fn: maintainer()(address)
  is: '0xcafe7c12371b699d6c58dfcb035ab09deea94411'
  says: the maintainer that submits trades at the block
  for:
  - what
- id: maint-nonce
  nonce: '0xcafe7c12371b699d6c58dfcb035ab09deea94411'
  is: 76
  says: the maintainer's transaction count at the block
  for:
  - what
- id: maint-nonce-90d
  nonce: '0xcafe7c12371b699d6c58dfcb035ab09deea94411'
  at: 25790999
  is: 76
  says: the maintainer's transaction count 90 days before the block, the same as at the block
  for:
  - what
- id: trade-tx
  tx: '0x37c23bc2a4c785e7ffe110f446a6ca1dedb90da6cad0a6e3795df0e6657a6729'
  to: '0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18'
  ok: true
  says: a transaction sent to this exchange succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-56bdb6b9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from PQ-19 to PQ-21 INFORMATIONAL entry-by-own-signature-only: an unverified exchange settles
    trades only its maintainer submits, each needing the maker''s and taker''s ECDSA signatures with no ERC-1271
    path; a trader whose account takes real code can no longer trade but withdraws by its own call. Two refuters
    agreed. Reader narrowed evidence-2 to what its check shows; Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show maker and taker ecrecover with no ERC-1271 and a maintainer-only trade gate; withdrawals are the owner's own call after 24 blocks; trade-tx backs evidence-2"
  claims: "5a7325466c486c18409aa07ccefb4c3964fb1e92cf0fad9a76c0d295d6228d0f"
related: []
---

## What happens

This exchange settles trades its maintainer submits, each needing the maker's and taker's ECDSA signatures. A trader whose account takes real code can no longer trade, yet still withdraws by its own call; EIP-7702 delegations keep working. Its maintainer sent nothing in the 90 days to the block.

## Evidence

- [The code](https://etherscan.io/address/0x56bdb6b91df6f31d952f418431a2fe5c32b1ab18#code) recovers both traders' signatures with ecrecover and asks no signer contract.
- [A transaction](https://etherscan.io/tx/0x37c23bc2a4c785e7ffe110f446a6ca1dedb90da6cad0a6e3795df0e6657a6729) to this exchange succeeded; only its maintainer can call the trade function.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode (code hash 0x7998...258a, matching the scan). The batch trade function (selector 0xa575d417, five dynamic arrays) first requires the caller to equal the maintainer stored in slot 1. For each trade it builds keccak256 of this contract's address and the order fields, wraps it in the Ethereum signed-message prefix, and calls the ecrecover precompile with all remaining gas twice: the result must equal order address [2] (maker) and order address [3] (taker), else the trade returns error code 5 and is skipped. Those two addresses are the accounts whose internal balances the trade then moves. No function places or fills an order without these signatures. Deposits (deposit, depositToken) and withdrawals are direct calls: 0x95d77c9b(id, token, amount) records a pending withdrawal for the caller with the block number, if the caller holds the balance; withdraw(id, to, token, amount) requires the caller to be that withdrawal's owner and 24 blocks to have passed, debits the caller and pays the address named in the call (ETH by a 2,300-gas transfer, a token by a transfer call). cancelWithdrawal is also the owner's own call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor the legacy 0x20c13b0b is in the code, and the only other calls are the token and ETH transfers of deposit and withdraw.
- Ruled out: a fixed gas amount: both recoveries pass all remaining gas (GAS before CALL).
- Ruled out: funds-locked: withdraw pays the address named in the call, so an account with real code can withdraw ETH to an account that accepts a 2,300-gas transfer.
- Ruled out: a direct path for the same act: the state-changing functions are deposit, depositToken, the withdrawal request, cancelWithdrawal, withdraw, the maintainer's batch trade, registerToken and setFeeAccount-like 0xe4ea8e83 (maintainer only), setOwner and setMaintainer (owner only); none places or fills an order.
- Ruled out: the row's earlier placement as a Wyvern validateOrder copy: the code is an operator-matched exchange, not Wyvern; the root issue is entry by own signature, not a signed shortcut beside a direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

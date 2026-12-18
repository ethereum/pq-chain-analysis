---
id: feeboxeth-2a3544a5-rotate-signer-before-migrating
format: 2
title: FeeBoxETH stops deposits and withdrawals if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the timelock can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  name: FeeBoxETH
  code: bytecode
  code_url: https://etherscan.io/address/0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8da3200bfb3fa563de89011a963f05467f7192e7'
value:
  usd: 221
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the balance controller through the timelock's initialize, keeping the fee receiver, before that
  key's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  fn: ADAPTER_NAME()(string)
  is: FeeBoxETH
  says: the contract names itself FeeBoxETH on chain
  for:
  - name
- id: signer
  call: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  fn: balanceController()(address)
  is: '0xaeca832a0c2a97cdb9abd58c5fc7255e53f0c2e4'
  says: the stored balance controller (slot 6), the key the signatures must recover to
  for:
  - evidence-1
- id: signer-code
  code: '0xaeca832a0c2a97cdb9abd58c5fc7255e53f0c2e4'
  is: empty
  says: the balance controller is an account without code at the block, so it can sign today
  for:
  - evidence-1
- id: precomp
  bytecode: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 0x01 that forwards all remaining gas (GAS)
  for:
  - evidence-1
- id: sigcmp
  bytecode: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  has: 886001600160a01b03166116388286610ee1565b6001600160a01b031614
  says: the internal check recovers the signer (recoverSigner at 0x0ee1) and compares it by equality with the signer
    address it was given
  for:
  - evidence-1
  - justification
  - what
- id: wd-sig
  bytecode: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  has: 5b6006546107cd906001600160a01b03168a868686866114cb56
  says: withdrawWithPermit passes slot 6, the balance controller, to the signature check at 0x14cb
  for:
  - what
- id: dep-sig
  bytecode: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  has: 5b600654610ae7906001600160a01b031689868686866114cb56
  says: depositWithPermit does the same with slot 6
  for:
  - what
- id: wd-am
  call: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  data: '0x58e56c9d00000000000000000000000079195fa6d386f69ceaf658d0c2629f40ddf9f38c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3365185316971fbc216c328ae3fa135a4efd7679'
  reverts_with: Caller is not the adapterManager
  says: withdrawWithPermit is open only to the adapter manager
  for:
  - what
- id: adapter
  call: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  fn: ADAPTER_MANAGER()(address)
  is: '0x8610f734cb2001a3ab7ed7a8a0da898776d99da9'
  says: the adapter manager is set at the block
  for:
  - notes
- id: userbal
  call: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  fn: wethBlance(address)(uint256)
  args:
  - '0x79195fa6d386f69ceaf658d0c2629f40ddf9f38c'
  is: 25402600000000000
  says: a user account that deposited holds a balance of 0.0254 ETH here at the block
  for:
  - what
  - whose
- id: init-gate
  bytecode: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  has: 5b600680546001600160a01b039384167fffffffffffffffffffffffff00000000000000000000000000000000000000009182161790915560078054929093169116179055
  says: initialize writes its first argument to slot 6 (balance controller) and its second to slot 7 (fee receiver),
    with no once-only guard
  for:
  - action
  - evidence-2
  - what
- id: init-tl
  call: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  data: '0x485cc9550000000000000000000000001111111111111111111111111111111111111111000000000000000000000000223c45d42883627072fe323ca1b78cf81be7e165'
  from: '0x8da3200bfb3fa563de89011a963f05467f7192e7'
  is: 0x
  says: a call of initialize from the timelock with a new signer succeeds at the block
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: init-other
  call: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  data: '0x485cc9550000000000000000000000001111111111111111111111111111111111111111000000000000000000000000223c45d42883627072fe323ca1b78cf81be7e165'
  from: '0x3365185316971fbc216c328ae3fa135a4efd7679'
  reverts_with: Caller is not the timelock.
  says: 'the same call from the owner reverts: only the timelock can replace the key'
  for:
  - admin
  - evidence-2
  - what
- id: owner-only
  bytecode: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  has: 6002546001600160a01b0316331461068057
  says: initialize checks the caller against slot 2, the timelock, not the owner in slot 1
  for:
  - admin
- id: timelock
  call: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  fn: TIMELOCK_ADDRESS()(address)
  is: '0x8da3200bfb3fa563de89011a963f05467f7192e7'
  says: the timelock that configures the contract
  for:
  - admin
- id: feerecv
  call: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  fn: feeReceiver()(address)
  is: '0x223c45d42883627072fe323ca1b78cf81be7e165'
  says: the current fee receiver, which initialize also overwrites
  for:
  - action
- id: tl-admin
  call: '0x8da3200bfb3fa563de89011a963f05467f7192e7'
  fn: admin()(address)
  is: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  says: the timelock's admin
  for:
  - evidence-2
- id: admin-code
  code: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  is: empty
  says: the timelock's admin is an account without code
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  min: 1815
  says: 'the timelock''s admin has sent 1,815 transactions: a live key'
  for:
  - notes
- id: tl-delay
  call: '0x8da3200bfb3fa563de89011a963f05467f7192e7'
  fn: delay()(uint256)
  is: 86400
  says: the timelock's delay is 86,400 seconds, one day
  for:
  - evidence-2
- id: tl-queue
  call: '0x8da3200bfb3fa563de89011a963f05467f7192e7'
  data: '0x3a66f9010000000000000000000000002a3544a5abe09a7fc9d330ad5f884a753025fd4c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006afe6f1700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044485cc9550000000000000000000000001111111111111111111111111111111111111111000000000000000000000000223c45d42883627072fe323ca1b78cf81be7e16500000000000000000000000000000000000000000000000000000000'
  from: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  is: '0xf569518d47fec9555df91f212d19606d59feca0a1f77c24dbd00ff60f33bddd6'
  says: the timelock's admin can queue a call of initialize with a new signer, executable 25 hours after the block
  for:
  - action
  - evidence-2
  - justification
- id: tl-early
  call: '0x8da3200bfb3fa563de89011a963f05467f7192e7'
  data: '0x3a66f9010000000000000000000000002a3544a5abe09a7fc9d330ad5f884a753025fd4c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006afd0feb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044485cc9550000000000000000000000001111111111111111111111111111111111111111000000000000000000000000223c45d42883627072fe323ca1b78cf81be7e16500000000000000000000000000000000000000000000000000000000'
  from: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  reverts_with: Estimated execution block must satisfy delay
  says: 'queuing the same call for 100 seconds after the block reverts: the delay applies'
  for:
  - evidence-2
- id: sweep-tl
  call: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  data: '0xd20c88bd000000000000000000000000000000000000000000000000000000000000004000000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8da3200bfb3fa563de89011a963f05467f7192e7'
  is: 0x
  says: the timelock can sweep the contract's ETH to any address
  for:
  - notes
- id: setbal
  call: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  data: '0xff22506d0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3365185316971fbc216c328ae3fa135a4efd7679'
  reverts_with: '!Signer'
  says: setBalance is open only to the balance controller, by a direct call
  for:
  - notes
- id: no-1271
  bytecode: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) selector in the code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a3544a5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FeeBoxETH takes deposits and withdrawals only on an ECDSA match with the stored balance-controller
    key; only the timelock (live admin, one-day delay) can replace it through initialize, which must repass the
    fee receiver. INFORMATIONAL PQ-17 migration notice; candidate because judged from bytecode alone.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run checks hold: wd-sig/dep-sig/sigcmp compare the recovery with stored slot 6 (signer, no code); init-tl/init-other/tl-queue show only the timelock replaces it, one-day delay"
  claims: "966731c0bf28d688ff4ab8be6c719ceaf318a76023e137aebbdae1a28fb01c5b"
related: []
---

## What happens

FeeBoxETH keeps users' ETH balances; deposits and withdrawals through its adapter manager need an ECDSA signature from one stored signer key. If that key's account moves to real code, both stop until the timelock replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x2a3544a5abe09a7fc9d330ad5f884a753025fd4c#code) recovers the signer with all gas and compares it with the stored balance controller, an account without code.
- Only its [timelock](https://etherscan.io/address/0x8da3200bfb3fa563de89011a963f05467f7192e7) can replace that key; the timelock's admin, an account, queues the change with a one-day delay.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. withdrawWithPermit and depositWithPermit (selectors 0x58e56c9d, 0x6292c33d) accept calls only from the adapter manager (slot 3), decode the user's amount, fee, method flag, deadline and signature, and pass the balance controller (slot 6) to an internal check. That check requires the deadline not to have passed, increments nonces[user], hashes the user, amount, flag, fee and nonce, applies the Ethereum signed-message prefix, recovers through a STATICCALL to the precompile with all gas, and requires the result to equal slot 6. On success withdraw debits the user's balance (slot 8 mapping) and pays ETH or WETH and the fee; deposit credits msg.value. initialize(address,address), gated to the timelock (slot 2), writes slot 6 (balance controller) and slot 7 (fee receiver) and can be called again. The timelock is a Compound-style timelock: its admin queues a call, executable after delay() seconds. setBalance and paymentCheck can be called directly by the balance controller; sweep lets the timelock move all ETH and listed tokens out.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for a signer with code: the bytecode holds neither 0x1626ba7e nor 0x20c13b0b, and the recovered address is compared with slot 6 by plain equality.
- Ruled out: A fixed gas amount on the recovery: the STATICCALL to the precompile forwards GAS, so nothing breaks at activation by itself; the dossier lists no replays.
- Ruled out: The tool's admin, the owner 0x3365…7679: slot 1 is read only by owner(), renounceOwnership and transferOwnership, so the owner configures nothing; the timelock does.
- Ruled out: A direct path for withdrawals: the balance controller can call setBalance and paymentCheck directly, but neither pays a user; withdrawals need the signed path through the adapter manager. The timelock can sweep all ETH to any address (simulated call from the timelock succeeds; from its admin it reverts).
- Ruled out: A signature others relied on and that is checked later: the signature carries a deadline and is checked in the same call that uses it.
- Ruled out: Unused implementation or closed path: the address is not a proxy and holds its own state (signer, adapter manager, timelock set) and a user balance of 0.0254 ETH; the timelock's admin is a live account (1,815 transactions). The dossier reports no calls in the 90 days before the block and recoveries of this signer in August 2022 only: dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

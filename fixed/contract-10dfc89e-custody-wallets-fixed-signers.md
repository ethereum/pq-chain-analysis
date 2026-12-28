---
id: contract-10dfc89e-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its funds if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; two owners can first move the funds to a wallet with changeable
  owners.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  code: bytecode
  code_url: https://etherscan.io/address/0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e#code
  copies: 139
  family: 9ede059a8a2cfbc9e4772a1267c1fdc6
  upgradeable: 'no'
value:
  usd: 464639
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have two owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: sender-tx
  tx: '0xc6abefdb3eeb78bdac2ab87ccae54c086fa812b167257e6fd41b2354e79d3fda'
  to: '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  ok: true
  says: "the latest payment; 0x0d4165f7 sent it"
  for: [notes]
- id: sender-tx-first
  tx: '0x5a2a4e63b3edae2a8696198f4303cc83499bd178b1bff198ceb0c47d76212da6'
  to: '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  ok: true
  says: "the first payment; 0x0d4165f7 sent it"
  for: [notes]
- id: recover
  bytecode: '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  has: 8281526020019450505050506020604051602081039080840390855afa1580156111ed573d6000803e3d6000fd5b505050602060405103518282815181106112
  says: each signature goes to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ownerstr
  bytecode: '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  has: 5369676e6572206d75737420626520746865206f776e65722e
  says: a recovered address that is not an owner reverts with 'Signer must be the owner.'
  for:
  - evidence-1
  - what
- id: sigcountstr
  bytecode: '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  has: 4d65737361676520776173206e6f74207369676e656420627920656e6f756768206e756d626572206f66207369676e6572732e
  says: the spend function requires the number of signatures to equal signerNum
  for:
  - what
- id: initstr
  bytecode: '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  has: 5468697320636f6e74726163742068617320616c7265616479206265656e20696e697469616c697a65642e
  says: initialize reverts once the wallet is initialized
  for:
  - what
- id: initwrite
  bytecode: '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  has: 0020805460ff191691151591909117905560
  says: initialize writes the owner flags; it is the only write to the owner mapping
  for:
  - action
  - justification
  - what
- id: initialized
  call: '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  data: '0x158ef93e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet is initialized, so initialize can no longer run
  for:
  - action
  - what
- id: signernum
  call: '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  fn: signerNum()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: no1271a
  selector: '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  is: 465099733313
  says: the wallet holds 465,099.733313 USDT
  for:
  - evidence-2
  - what
- id: nonce-now
  call: '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  fn: spendNonce()(uint256)
  is: 493
  says: the payout counter is 493 at the block
  for:
  - evidence-2
  - what
- id: nonce-before
  call: '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  fn: spendNonce()(uint256)
  is: 472
  at: 25800000
  says: it was 472 at block 25,800,000, about 89 days earlier, so payouts happened since
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show owner flags written only by initialize (already run), 2 ECDSA owner signatures required, no ERC-1271, no admin or timed exit; fits PQ-17 migration notice."
  claims: "c087a235873fbe2e1546534633c569dacbf27c4833ca1bb9dfa04056f20aa424"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet pays out only when two owners sign with ECDSA. No function changes the owners after initialization. An owner whose account takes real code stops counting; an EIP-7702 delegation still works. It holds about 465,000 USDT and paid out in the last 89 days.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e#code) recovers each signature with ECDSA and requires it to come from an owner.
- [Its USDT balance](https://etherscan.io/token/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e) is 465,099 USDT at the block; its payout counter rose from 472 to 493 since block 25,800,000.

## Reviewer notes

### Mechanism

Unverified code (decompiled and disassembled), the same code hash as the card for 0x14a6…6fdba. The spend functions (0x0adcf464 for ETH and tokens, 0x98ad68a7 for NFTs) require as many signatures as signerNum (2 here), recover each with the ecrecover precompile and all remaining gas, require each recovered address to be flagged as owner ('Signer must be the owner.') and not repeated, then increment spendNonce and pay. The owner flags are written only by initialize, which reverts once initialized.

Who sends: the code takes a payment from any account, but one account, 0x0d4165f7, sent all 495 payments this wallet had made by 2026-12-28. Customers never receive or send the signatures, so the keys' owners can vouch in their own transaction: covered (the census on #6156).

### Checks

- Header facts: this address alone, at block 26,438,999; 139 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace owners or upgrade: initialize is locked; no delegatecall.
- Ruled out: breaks by itself: the recovery gets all remaining gas.
- Ruled out: copies: 138 more addresses run this code; this card covers this address alone.

### Questions

- Who are this wallet's owners, how many are there, and do they have code? The owner mapping (slot 1) can only be listed from the transaction that called initialize, which logs cannot give within the gateway's window.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: who sends the payments is checked; stays covered (the census on #6156).

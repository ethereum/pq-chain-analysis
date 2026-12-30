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
- id: any-sender
  call: '0x10dfc89e374750c9916bb777e8fbc7f8f9fcc36e'
  data: '0x0adcf464000000000000000000000000b92b4a201f4320a6db6d1fb2d3bac834bdaa95c900000000000000000000000000000000000000000000000000000011d2b5a1d2000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000002137ee2cb0f7e3dd2a3b40148cf151b15c1c8b0cc0b7751ea94917fb3d4c8956f5fb86e909ad1ab64e0b1c4659d80dfe3f8811c9c155a52cb28055294a5c90f0800000000000000000000000000000000000000000000000000000000000000020348921ce523496c3588084521e008d23ffa533c60c3319a4aed23c0f8fc57482f9231322d22848a48267c185db257d07833fcbc0802d9535dec052b8324d626'
  from: '0x2222222222222222222222222222222222222222'
  at: 26677297
  is: '0x'
  says: "the wallet's latest payment also passes when another account sends it, one block before it was made"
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

Who can send: the code does not limit it to the signers or the service. The wallet's latest payment by 2026-12-29 also passes when another account sends it (check `any-sender`). One account has sent all its payments since block 14,000,000, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 139 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace owners or upgrade: initialize is locked; no delegatecall.
- Ruled out: breaks by itself: the recovery gets all remaining gas.
- Ruled out: copies: 138 more addresses run this code; this card covers this address alone.

### Questions

- Who are this wallet's owners, how many are there, and do they have code? The owner mapping (slot 1) can only be listed from the transaction that called initialize, which logs cannot give within the gateway's window.
- Whose money does this wallet hold, the custodian's own or its customers'? Nothing on chain checked so far shows it.
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts any sender.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).

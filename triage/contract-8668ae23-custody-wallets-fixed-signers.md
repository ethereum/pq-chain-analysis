---
id: contract-8668ae23-custody-wallets-fixed-signers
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
  address: '0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
  code: bytecode
  code_url: https://etherscan.io/address/0x8668ae237a1ce6ec475a1ca19b1415e56912f025#code
  copies: 139
  family: 9ede059a8a2cfbc9e4772a1267c1fdc6
  upgradeable: 'no'
value:
  usd: 17702
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have two owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: any-sender
  call: '0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
  data: '0x0adcf464000000000000000000000000a3e589b4178b66aabd553caa40b9c10e1e148cc700000000000000000000000000000000000000000000001c30731cec03200000000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000002945b2a2396d36d5350778ae2a3697127aef8c215878189426519f73f191ba7906851bf8f3afda5148af5010114336037225b06cf6e50568fae332b6c618ab53e000000000000000000000000000000000000000000000000000000000000000208ad46b1185ca7dc70c0ff773f00baa0b1c72f1e9c03a5ed3c4f4c083dde99340d582a0765eebe88c01237c66c8a1750700e21d65185e2c23da00d1919514ea0'
  from: '0x2222222222222222222222222222222222222222'
  at: 26640426
  is: '0x'
  says: "the wallet's latest payment also passes when another account sends it, one block before it was made"
  for: [notes]
- id: recover
  bytecode: '0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
  has: 8281526020019450505050506020604051602081039080840390855afa1580156111ed573d6000803e3d6000fd5b505050602060405103518282815181106112
  says: each signature goes to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ownerstr
  bytecode: '0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
  has: 5369676e6572206d75737420626520746865206f776e65722e
  says: a recovered address that is not an owner reverts with 'Signer must be the owner.'
  for:
  - evidence-1
  - justification
  - what
- id: sigcountstr
  bytecode: '0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
  has: 4d65737361676520776173206e6f74207369676e65642062792065
  says: the spend function requires as many signatures as signerNum
  for:
  - what
- id: initstr
  bytecode: '0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
  has: 5468697320636f6e74726163742068617320616c7265616479206265656e20696e697469616c697a65642e
  says: initialize reverts once the wallet is initialized
  for:
  - action
  - what
- id: initwrite
  bytecode: '0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
  has: 0020805460ff191691151591909117905560
  says: initialize writes the owner flags
  for:
  - what
- id: initialized
  call: '0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
  data: '0x158ef93e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet is initialized, so initialize can no longer run
  for:
  - action
  - what
- id: signernum
  call: '0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
  fn: signerNum()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: no1271a
  selector: '0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: nonce-early
  call: '0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
  fn: spendNonce()(uint256)
  at: 26000000
  is: 152
  says: the payout counter was 152 at block 26,000,000
  for:
  - what
- id: nonce-now
  call: '0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
  fn: spendNonce()(uint256)
  is: 155
  says: 'the payout counter is 155 at the block: the wallet has paid out since'
  for:
  - evidence-2
  - what
- id: spendtx
  tx: '0x61976e02de187595b53f45cdcda6c02087b81512c4745041c91b0e858e0d586a'
  to: '0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
  ok: true
  says: a signed payout on this wallet succeeded (block 26,182,147)
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8668ae237a1ce6ec475a1ca19b1415e56912f025'
  is: 9809623886782989227
  says: the wallet holds about 9.81 ETH
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover against an owner mapping, locked initialize, no ERC-1271, 2-of-N; fits PQ-17 wallet owners (migration notice)."
  claims: "ee46326b3d364bce3a14e3cb46452082b8afe9439bfaabd4ae07a7389237749e"
related: []
---

## What happens

This wallet pays out only when two of its owners sign with ECDSA. Owners are fixed at initialization; no function changes them. An owner whose account takes real code stops counting; an EIP-7702 delegation still works. It paid out recently and holds about 9.8 ETH.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x8668ae237a1ce6ec475a1ca19b1415e56912f025#code) recovers each signature with ECDSA and requires it to come from an owner.
- [A payout](https://etherscan.io/tx/0x61976e02de187595b53f45cdcda6c02087b81512c4745041c91b0e858e0d586a) succeeded; the wallet's payout counter is 155.

## Reviewer notes

### Mechanism

Unverified code, same code hash as contract-14a63554. The spend function (0x0adcf464; 0x98ad68a7 for NFTs) requires the signature count to equal signerNum (slot 4), calls the ecrecover precompile with all remaining gas, and for each recovered address requires it to be an owner in the mapping at slot 1. The owner mapping is written only by initialize, which reverts once slot 0 holds the initialized flag. No ERC-1271 selector, no delegatecall.

Who can send: the code does not limit it to the signers or the service. The wallet's latest payment by 2026-12-29 also passes when another account sends it (check `any-sender`). One account has sent all its payments since block 14,000,000, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 139 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither selector is in the code.
- Ruled out: a way to replace owners: initialize is locked (slot 0 is 1); the code has no other owner write.
- Ruled out: breaks by itself: recovery gets all remaining gas.
- Ruled out: copies: 138 more addresses run this code; this card covers this address only.

### Questions

- Who are the owners, and do they have code? The owner mapping can only be listed from the initialize call, which is not read here; two signatures of the last payout recovered to accounts that are not marked owners under the message hash tried, so the owners are not established.
- Whose money does this wallet hold, the custodian's own or its customers'? Nothing on chain checked so far shows it.
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts any sender.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).

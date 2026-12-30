---
id: contract-798b79e7-custody-wallets-fixed-signers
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
  address: '0x798b79e78ff776ef98247880042a545866d0a5ca'
  code: bytecode
  code_url: https://etherscan.io/address/0x798b79e78ff776ef98247880042a545866d0a5ca#code
  copies: 139
  family: 9ede059a8a2cfbc9e4772a1267c1fdc6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have two owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: any-sender
  call: '0x798b79e78ff776ef98247880042a545866d0a5ca'
  data: '0x0adcf46400000000000000000000000003c1dcfbf5aaa334c3a270a5a2b782bcbf1be5fa0000000000000000000000000000000000000000000000008ac7230489e800000000000000000000000000006781d5631bfe47432b089e64e3eab3b6edd2617700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000024304d3b41e8db885e300f84b10b73c2254119643caeaccdea30246da7f77129945a11c82bb20ffb49459d67284ff5a5a93ff49a45d06ffc430f2d9ab668171e100000000000000000000000000000000000000000000000000000000000000023fb7152d48517aa654ebc2ec12ffcf75f883e9aebba0354cc706cb3d67c736c24b08698a2546f34a3d6cfe7d015316d94b8a8ae7f11b052e4d74c3cc95af57a0'
  from: '0x2222222222222222222222222222222222222222'
  at: 26704629
  is: '0x'
  says: "the wallet's latest payment also passes when another account sends it, one block before it was made"
  for: [notes]
- id: recover
  bytecode: '0x798b79e78ff776ef98247880042a545866d0a5ca'
  has: 8281526020019450505050506020604051602081039080840390855afa1580156111ed573d6000803e3d6000fd5b505050602060405103518282815181106112
  says: each signature goes to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ownerstr
  bytecode: '0x798b79e78ff776ef98247880042a545866d0a5ca'
  has: 5369676e6572206d75737420626520746865206f776e65722e
  says: a recovered address that is not an owner reverts with 'Signer must be the owner.'
  for:
  - evidence-1
  - justification
  - what
- id: sigcountstr
  bytecode: '0x798b79e78ff776ef98247880042a545866d0a5ca'
  has: 4d65737361676520776173206e6f74207369676e656420627920656e6f756768206e756d626572206f66207369676e6572732e
  says: the spend function requires the number of signatures to equal signerNum, reverting 'Message was not signed
    by enough number of signers.'
  for:
  - what
- id: initstr
  bytecode: '0x798b79e78ff776ef98247880042a545866d0a5ca'
  has: 5468697320636f6e74726163742068617320616c7265616479206265656e20696e697469616c697a65642e
  says: initialize reverts once the wallet is initialized
  for:
  - action
  - what
- id: initwrite
  bytecode: '0x798b79e78ff776ef98247880042a545866d0a5ca'
  has: 0020805460ff191691151591909117905560
  says: initialize writes the owner flags; it is the only write to the owner mapping
  for:
  - what
- id: initialized
  call: '0x798b79e78ff776ef98247880042a545866d0a5ca'
  data: '0x158ef93e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet is initialized, so initialize can no longer run
  for:
  - action
  - what
- id: signernum
  call: '0x798b79e78ff776ef98247880042a545866d0a5ca'
  fn: signerNum()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: no1271a
  selector: '0x798b79e78ff776ef98247880042a545866d0a5ca'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x798b79e78ff776ef98247880042a545866d0a5ca'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: nonce-now
  storage: '0x798b79e78ff776ef98247880042a545866d0a5ca'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000025'
  says: the payout counter reads 37
  for:
  - what
- id: nonce-before
  storage: '0x798b79e78ff776ef98247880042a545866d0a5ca'
  slot: '0x3'
  at: 26000000
  is: '0x0000000000000000000000000000000000000000000000000000000000000017'
  says: it read 23 at block 26,000,000, so payouts went out since
  for:
  - what
- id: nonce-zero
  storage: '0x798b79e78ff776ef98247880042a545866d0a5ca'
  slot: '0x3'
  at: 25000000
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: it read 0 at block 25,000,000
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x798b79e78ff776ef98247880042a545866d0a5ca'
  is: 0
  says: the wallet holds no ETH at the block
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
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show ecrecover against an owner mapping set only by initialize (already run), no ERC-1271, 2 signatures needed; fits PQ-17 migration notice."
  claims: "2bfb5c66b787041f8c8bf3e30d9f4103b880ee6bb34683d484fc777f41e9f751"
related: []
---

## What happens

This wallet pays out only when two owners sign with ECDSA. Its payout counter reads 37 and it holds no ETH. Owners are fixed at initialization; no function changes them. An owner whose account takes real code stops counting, so the funds lock; an EIP-7702 delegation still works.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x798b79e78ff776ef98247880042a545866d0a5ca#code) recovers each signature with ECDSA and requires it to come from an owner.

## Reviewer notes

### Mechanism

Unverified code, same hash as the parent card's wallet. The spend function (selector 0x0adcf464, and 0x98ad68a7 for NFTs) needs as many signatures as signerNum (slot 4, 2), hashes the payout with the counter (slot 3), calls ecrecover with all remaining gas and requires each recovered address to be an owner ('Signer must be the owner.'). The owner mapping is written only by initialize, which reverts once the flag in slot 0 is set.

Who can send: the code does not limit it to the signers or the service. The wallet's latest payment by 2026-12-29 also passes when another account sends it (check `any-sender`). One account has sent all its payments since block 14,000,000, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 139 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither selector is in the code.
- Ruled out: a way to replace owners: initialize is locked by the set flag.
- Ruled out: breaks by itself: the recovery gets all remaining gas.
- Ruled out: copies: 138 more addresses run this code; this card covers this address only; its counter, holdings and owners are its own.

### Questions

- Who are this wallet's owners, and do they have code? The owner mapping can only be listed from the transaction that called initialize.
- Does it hold tokens? Only its ETH balance is read.
- Whose money does this wallet hold, the custodian's own or its customers'? Nothing on chain checked so far shows it.
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts any sender.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).

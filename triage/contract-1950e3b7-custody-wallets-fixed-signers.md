---
id: contract-1950e3b7-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed owners locks its funds if they move accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; two owners can first move funds to a wallet with changeable
  owners.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  code: bytecode
  code_url: https://etherscan.io/address/0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8#code
  copies: 139
  family: 9ede059a8a2cfbc9e4772a1267c1fdc6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have two owners sign a transfer of any funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: any-sender
  call: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  data: '0x0adcf464000000000000000000000000dcc2687cfc1a4975e0ead0a0ddcca4067d8d4c3400000000000000000000000000000000000000000003a89a0ac7c5166a5b78000000000000000000000000001a3496c18d558bd9c6c8f609e1b129f67ab0816300000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000243adfa0e5cd0634eba8ccbc52ce190698aff7ad23b3f5f1ae48df0275d25436d1b64a0a7e51b1ccad07a25f3bbc4de1106ea7426067f22acdd9880dcaeabd443000000000000000000000000000000000000000000000000000000000000000246f840ed6b3e6e9a044748d3ba1b7cd5ff2a9714c29b4234e635e7c12c4bda5a110061023402b3727ac4373357fa1a9db51c664a66f820934db56f58769d3645'
  from: '0x2222222222222222222222222222222222222222'
  at: 26677059
  is: '0x'
  says: "the wallet's latest payment also passes when another account sends it, one block before it was made"
  for: [notes]
- id: recover
  bytecode: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  has: 8281526020019450505050506020604051602081039080840390855afa1580156111ed573d6000803e3d6000fd5b505050602060405103518282815181106112
  says: each signature goes to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ownerstr
  bytecode: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  has: 5369676e6572206d75737420626520746865206f776e65722e
  says: a recovered address that is not an owner reverts with 'Signer must be the owner.'
  for:
  - evidence-1
  - justification
  - what
- id: sigcountstr
  bytecode: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  has: 4d65737361676520776173206e6f74207369676e656420627920656e6f756768206e756d626572206f66207369676e6572732e
  says: the spend function requires the number of signatures to equal signerNum, reverting 'Message was not signed
    by enough number of signers.'
  for:
  - what
- id: initstr
  bytecode: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  has: 5468697320636f6e74726163742068617320616c7265616479206265656e20696e697469616c697a65642e
  says: initialize reverts once the wallet is initialized
  for:
  - what
- id: initwrite
  bytecode: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  has: 0020805460ff191691151591909117905560
  says: initialize writes the owner flags; it is the only write to the owner mapping
  for:
  - action
  - what
- id: initialized
  call: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  data: '0x158ef93e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet is initialized, so initialize can no longer run
  for:
  - action
  - what
- id: signernum
  call: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  fn: signerNum()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: no1271a
  selector: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: own1
  storage: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  slot: '0xe5204f35e04726346b8f30088b4c96ca3e393a78ac7ecf456d0c3543f3355aa1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xcbf0…0431 is an owner
  for:
  - evidence-2
- id: o1
  code: '0xcbf0d58ad9b6fa89fa1cc0d23cbf98de26f30431'
  is: empty
  says: owner 0xcbf0…0431 has no code
  for:
  - evidence-2
- id: own2
  storage: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  slot: '0xe29121f6215d1eb4ebbda04c5405cb506501294956c4b193ddc2ac1c54e10a0e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xb774…3406 is an owner
  for:
  - evidence-2
- id: o2
  code: '0xb7749fcc5c6b3dffa1bb746a1f5d8e6ebe8a3406'
  is: empty
  says: owner 0xb774…3406 has no code
  for:
  - evidence-2
- id: nonceold
  call: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  fn: spendNonce()(uint256)
  is: 2560
  at: 26000000
  says: the payout counter was 2,560 at block 26,000,000
  for:
  - what
- id: nonceidle1
  call: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  fn: spendNonce()(uint256)
  is: 2609
  at: 26400000
  says: the payout counter was 2,609 at block 26,400,000
  for:
  - what
- id: nonceidle2
  call: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  fn: spendNonce()(uint256)
  is: 2609
  says: 'and still 2,609 at the pinned block: no payout since'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  is: 0
  says: the wallet holds no ETH at the block
  for:
  - what
- id: spendtx
  tx: '0x67436390574ff2f67a2d1875dd104c72a7d5aece25671fcab8452dbcd3b38393'
  to: '0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8'
  ok: true
  says: the last signed token payout (block 26,396,036) succeeded
  for:
  - action
  - evidence-2
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ECDSA-only owner signatures, an owner mapping written only by the locked initialize, no ERC-1271, and codeless owners; fits PQ-17 notice."
  claims: "75bb27985d82c4e78d8f70a453e45e425ad7bdd65b56f7e52c094c99d21b4d1a"
related: []
---

## What happens

This wallet pays out only when two owners sign with ECDSA; owners were fixed at setup. An owner whose account takes real code stops counting, so funds lock; an EIP-7702 delegation keeps working. It is idle: no payout since block 26,400,000, and it holds no ETH.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x1950e3b73e8e1a7eacbc1e25c6767a79c7eb1fc8#code) recovers each signature with ECDSA and requires an owner.
- [The last payout](https://etherscan.io/tx/0x67436390574ff2f67a2d1875dd104c72a7d5aece25671fcab8452dbcd3b38393) was signed by two owners with no code.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler. The spend functions (0x0adcf464 for ETH/tokens, 0x98ad68a7 for NFTs) need signerNum signatures, recover each with the ecrecover precompile, require the address to be an owner in the mapping at slot 1, and send. That mapping is written only by initialize, which reverts once the flag in slot 0 is set. Same code hash as the parent card's wallet; this address has its own owners and counter.

Who can send: the code does not limit it to the signers or the service. The wallet's latest payment by 2026-12-29 also passes when another account sends it (check `any-sender`). One account has sent all its payments since block 14,000,000, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 139 addresses run this code.
- Ruled out: ERC-1271 path for owners with code: neither selector is in the code.
- Ruled out: a way to replace owners or upgrade: initialize is locked; no delegatecall.
- Ruled out: breaks by itself: the recovery gets all remaining gas.
- Ruled out: copies: this card covers this address only.

### Questions

- How many owners does this wallet have? The owner mapping can only be listed from the initialize transaction's logs or calldata.
- Whose money does this wallet hold, the custodian's own or its customers'? Nothing on chain checked so far shows it.
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts any sender.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).

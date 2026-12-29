---
id: contract-8c0846c1-custody-wallets-fixed-signers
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
  address: '0x8c0846c19d02e04727ba077d6257243f9d90da2a'
  code: bytecode
  code_url: https://etherscan.io/address/0x8c0846c19d02e04727ba077d6257243f9d90da2a#code
  copies: 139
  family: 9ede059a8a2cfbc9e4772a1267c1fdc6
  upgradeable: 'no'
value:
  usd: 4148
  basis: held
activity: {}
impact: funds-locked
action: Before any owner moves its account to real code, have two owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: any-sender
  call: '0x8c0846c19d02e04727ba077d6257243f9d90da2a'
  data: '0x0adcf4640000000000000000000000005fecbfb2c998e6f1223216fd2fbeb13d95515b13000000000000000000000000000000000000000000000000000000005958ecc0000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000002573336585b2d144dce8edd0dc03b16399d0cdfdc45717478e5fac223554c75e41349e02850c6f1775c8589b15f2f5760ce62143000054fbc0a3f31239a4279040000000000000000000000000000000000000000000000000000000000000002110c838b95855067e4d40929e11624dae629811a924c892aec9bef4afa1a9b580941a3e46ad20ff1ec107284792ce5547caf74734b7f344e2bde4277bca4a0f1'
  from: '0x2222222222222222222222222222222222222222'
  at: 26588905
  is: '0x'
  says: "the wallet's latest payment also passes when another account sends it, one block before it was made"
  for: [notes]
- id: recover
  bytecode: '0x8c0846c19d02e04727ba077d6257243f9d90da2a'
  has: 8281526020019450505050506020604051602081039080840390855afa1580156111ed573d6000803e3d6000fd5b505050602060405103518282815181106112
  says: each signature goes to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ownerstr
  bytecode: '0x8c0846c19d02e04727ba077d6257243f9d90da2a'
  has: 5369676e6572206d75737420626520746865206f776e65722e
  says: a recovered address that is not an owner reverts with 'Signer must be the owner.'
  for:
  - evidence-1
  - justification
  - what
- id: sigcountstr
  bytecode: '0x8c0846c19d02e04727ba077d6257243f9d90da2a'
  has: 4d65737361676520776173206e6f74207369676e6564206279
  says: the spend function reverts 'Message was not signed by enough number of signers.'
  for:
  - what
- id: initstr
  bytecode: '0x8c0846c19d02e04727ba077d6257243f9d90da2a'
  has: 5468697320636f6e74726163742068617320616c7265616479206265656e20696e697469616c697a65642e
  says: initialize reverts once the wallet is initialized
  for:
  - action
  - what
- id: initwrite
  bytecode: '0x8c0846c19d02e04727ba077d6257243f9d90da2a'
  has: 0020805460ff191691151591909117905560
  says: initialize writes the owner flags
  for:
  - what
- id: initialized
  call: '0x8c0846c19d02e04727ba077d6257243f9d90da2a'
  data: '0x158ef93e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet is initialized, so initialize can no longer run
  for:
  - action
  - what
- id: signernum
  call: '0x8c0846c19d02e04727ba077d6257243f9d90da2a'
  fn: signerNum()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: no1271a
  selector: '0x8c0846c19d02e04727ba077d6257243f9d90da2a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x8c0846c19d02e04727ba077d6257243f9d90da2a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8c0846c19d02e04727ba077d6257243f9d90da2a'
  is: 4152020445
  says: the wallet holds about 4,152 USDT
  for:
  - evidence-2
- id: nonce-old
  storage: '0x8c0846c19d02e04727ba077d6257243f9d90da2a'
  slot: '0x3'
  at: 25790000
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: payout counter is 3 at block 25,790,000
  for:
  - evidence-2
- id: nonce-mid
  storage: '0x8c0846c19d02e04727ba077d6257243f9d90da2a'
  slot: '0x3'
  at: 26200000
  is: '0x000000000000000000000000000000000000000000000000000000000000000b'
  says: payout counter is 11 at block 26,200,000
  for:
  - evidence-2
- id: nonce-now
  storage: '0x8c0846c19d02e04727ba077d6257243f9d90da2a'
  slot: '0x3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000b'
  says: payout counter is still 11 at the pinned block
  for:
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover with all gas, an owner-only require, signerNum 2, initialized flag set and no ERC-1271 selector: a fixed owner set, matching PQ-17."
  claims: "9d48a0d6b0d6353cc5c7943dd241b59dce2e418265e2b1852bbbe50a8679837e"
related: []
---

## What happens

This wallet pays out only when two of its owners sign with ECDSA. Owners are set once at initialization; no function changes them. An owner whose account takes real code stops counting, which can lock the funds; an EIP-7702 delegation still works.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x8c0846c19d02e04727ba077d6257243f9d90da2a#code) recovers each signature with ECDSA and requires it to come from an owner.
- [The wallet](https://etherscan.io/address/0x8c0846c19d02e04727ba077d6257243f9d90da2a) holds USDT, and its payout counter rose from 3 to 11 between blocks 25,790,000 and 26,200,000.

## Reviewer notes

### Mechanism

Unverified code, copy of the card for 0x14a6…fdba (same 6,505-byte runtime, same byte sequences). The spend functions require as many signatures as signerNum (2), hash the payout with the counter (slot 3), call ecrecover with all remaining gas, and require each recovered address to be an owner and not repeated. Owners are written only by initialize, locked once the initialized flag is set. No ERC-1271 selector.

Who can send: the code does not limit it to the signers or the service. The wallet's latest payment by 2026-12-29 also passes when another account sends it (check `any-sender`). One account has sent all its payments since block 14,000,000, but what past payments did does not decide (the census on #6196).

### Checks

- Header facts: this address alone, at block 26,438,999; 139 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither selector is in the code.
- Ruled out: a way to replace owners: initialize is locked (flag 1) and the only other writes are the counter and a temporary duplicate flag.
- Ruled out: breaks by itself: the recovery gets all remaining gas.
- Ruled out: other copies: 138 more addresses run this code; this card covers this address only.

### Questions

- Who are the owners and how many are there? The owner mapping (slot 1) can only be listed from the transaction that called initialize; owner codes are therefore not checked.
- Whose money does this wallet hold, the custodian's own or its customers'? Nothing on chain checked so far shows it.
- Does anything other than the signers' choice limit who may send a payment? The code itself accepts any sender.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: moved from fixed/ to triage/ as a candidate: no gate in the code limits a payment to the signers or the custodian, and whose money it is isn't shown. The `fixed:` review note, which rested on the signers vouching in their own transaction, is dropped (the census and the lead on #6196).

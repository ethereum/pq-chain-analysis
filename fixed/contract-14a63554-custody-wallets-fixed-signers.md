---
id: contract-14a63554-custody-wallets-fixed-signers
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
  address: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  code: decompiled
  code_url: code/0x523d6772caa412f3549457cb2ab68d0959565cb1a130c39631077a87d99e7693.sol
  copies: 139
  family: 9ede059a8a2cfbc9e4772a1267c1fdc6
  upgradeable: 'no'
value:
  usd: 1728278
  basis: held
activity:
  txs_90d: 120
impact: funds-locked
action: Before any owner moves its account to real code, have two owners sign a transfer of the funds to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: sender-tx
  tx: '0x000dc9b902b19f847856c5cde560a6fdafdc93e1323b072aaf3da55ff9c285d6'
  to: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  ok: true
  says: "the latest payment; 0xbd690d11 sent it"
  for: [notes]
- id: sender-tx-first
  tx: '0xce9f0bbb8e81e1dc55d2cd1e5cb0cb1ce83e0b45fa2a72442da57cfa36f009db'
  to: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  ok: true
  says: "the first payment; 0xbd690d11 sent it"
  for: [notes]
- id: recover
  bytecode: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  has: 8281526020019450505050506020604051602081039080840390855afa1580156111ed573d6000803e3d6000fd5b505050602060405103518282815181106112
  says: each signature goes to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ownerstr
  bytecode: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  has: 5369676e6572206d75737420626520746865206f776e65722e
  says: a recovered address that is not an owner reverts with 'Signer must be the owner.'
  for:
  - evidence-1
  - justification
  - what
- id: sigcountstr
  bytecode: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  has: 4d65737361676520776173206e6f74207369676e656420627920656e6f756768206e756d626572206f66207369676e6572732e
  says: the spend function requires the number of signatures to equal signerNum, reverting 'Message was not signed
    by enough number of signers.'
  for:
  - evidence-1
  - what
- id: initstr
  bytecode: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  has: 5468697320636f6e74726163742068617320616c7265616479206265656e20696e697469616c697a65642e
  says: initialize reverts once the wallet is initialized
  for:
  - action
  - what
- id: initwrite
  bytecode: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  has: 0020805460ff191691151591909117905560
  says: initialize writes the owner flags; it is the only write to the owner mapping
  for:
  - what
- id: initialized
  call: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  data: '0x158ef93e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet is initialized, so initialize can no longer run
  for:
  - action
  - what
- id: signernum
  call: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  fn: signerNum()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: no1271a
  selector: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: spendtx
  tx: '0x90e3e098564c5302f7dcd58f10e686fab22a640d749dd357fd619122667132bf'
  to: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  ok: true
  says: a signed payout on this wallet succeeded in November 2026
  for:
  - action
  - evidence-2
  - justification
- id: own1
  storage: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  slot: '0x83d46f4a1d92d7b61c1e55cc899e56ef89232ec96135462311e3af477c6d1b87'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x7f57…c4a7 is an owner
  for:
  - evidence-2
- id: own2
  storage: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  slot: '0x6defe5aa08b895eff4467beed5b42f05b2f6d5eb826b191c3affff6a01fd7c70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x5c17…31a1 is an owner
  for:
  - evidence-2
- id: own3
  storage: '0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
  slot: '0x5e3fee5f3eaada7e9e83f4ee3383070d38d654ee5ea4dc1530b3ca8e233055e7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x94f9…7f72 is an owner
  for:
  - evidence-2
- id: o1
  code: '0x7f5705b73407e2413dd672ffc9be20c8464bc4a7'
  is: empty
  says: owner 0x7f57…c4a7 has no code
  for:
  - evidence-2
- id: o2
  code: '0x5c173f993b20d37b5a88178c6ae32f72039d31a1'
  is: empty
  says: owner 0x5c17…31a1 has no code
  for:
  - evidence-2
- id: o3
  code: '0x94f91ec5be7a2a99ff0fbe0b605f381b96f19f72'
  is: empty
  says: owner 0x94f9…7f72 has no code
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
- who: RefuterCustodyB, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified 2-of-N owner wallet (139 copies): owners fixed by a one-shot initialize, every payout
    needs two owners'' ECDSA signatures (no CALLER opcode in the runtime, payouts sent by a relayer), recovery forwards
    all gas. Re-rated HIGH to INFORMATIONAL, PQ-17: owners must rotate funds out before migrating. Candidate (bytecode);
    the total owner count is a question on the card. Refuter agreed with no objection.'
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: A payout submitter can have two distinct owners' wallets vouch for their signatures before the spend in the same transaction. The check counts those owners, not the submitter."
related: []
---

## What happens

This wallet pays out only when two of its owners sign with ECDSA. Owners are fixed at initialization; no function changes them. An owner whose account takes real code stops counting, so with too few owners left, the funds lock; an EIP-7702 delegation still works.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x14a635549fc5d087d39a0cd1339345b8b8c6fdba#code) recovers each signature with ECDSA and requires it to come from an owner.
- [A payout in November 2026](https://etherscan.io/tx/0x90e3e098564c5302f7dcd58f10e686fab22a640d749dd357fd619122667132bf) succeeded; the three owners it has used have no code at the block.

## Reviewer notes

### Mechanism

Unverified code (decompiled and disassembled). The spend function (selector 0x0adcf464, and 0x98ad68a7 for NFTs) requires the number of signatures to equal signerNum (slot 4, 2 at the block), hashes the payout with the nonce (slot 3), calls the ecrecover precompile with all remaining gas (STATICCALL at 0x11dd), and for each recovered address requires it to be non-zero, marked as owner in the mapping at slot 1 ('Signer must be the owner.') and not repeated (a temporary flag in the mapping at slot 2, set and then cleared). It then increments the nonce and sends the ETH or calls the token. The owner mapping at slot 1 is written only by initialize (SSTORE at 0xd1b), which reverts once the initialized flag in slot 0 is set ('This contract has already been initialized.'); the flag is set at the block. The other functions are getters, message builders and token-receiver hooks. No delegatecall.

Who sends: the code takes a payment from any account, but one account, 0xbd690d11, sent all 867 payments this wallet had made by 2026-12-28. Customers never receive or send the signatures, so the keys' owners can vouch in their own transaction: covered (the census on #6156).

### Checks

- Header facts: this address alone, at block 26,438,999; 139 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither ERC-1271 selector is in the code; the only static calls are the two recoveries.
- Ruled out: a way to replace owners or upgrade: initialize is locked by the set flag; the other storage writes are the nonce and the temporary duplicate flag; no delegatecall.
- Ruled out: breaks by itself: the recovery gets all remaining gas.
- Ruled out: owners already with code: the three recovered owners have no code and nonce 0 at the block.
- Ruled out: copies: 138 more addresses run this code; this card covers this address only.

### Questions

- How many owners does this wallet have? The owner mapping (slot 1) can only be listed from the transaction that called initialize.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: who sends the payments is checked; stays covered (the census on #6156).

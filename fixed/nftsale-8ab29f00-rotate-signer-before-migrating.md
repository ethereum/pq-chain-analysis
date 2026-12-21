---
id: nftsale-8ab29f00-rotate-signer-before-migrating
format: 2
title: 'NftSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Every sale round has ended. If the owner opens one, a signer with real code breaks purchases; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ab29f00f7010332802d5efc01deee1c8abe001f'
  name: NftSale
  code: verified
  code_url: https://etherscan.io/address/0x8ab29f00f7010332802d5efc01deee1c8abe001f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5502121c88b667f1de13b37ac52bab114123e604'
value:
  usd: 56
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setOperatorSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8ab29f00f7010332802d5efc01deee1c8abe001f'
  file: contracts/sale/NftSale.sol
  line: 109
  has: require(hash.recover(signature) == operatorSigner, "Bad signature");
  says: purchase recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8ab29f00f7010332802d5efc01deee1c8abe001f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8ab29f00f7010332802d5efc01deee1c8abe001f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8ab29f00f7010332802d5efc01deee1c8abe001f'
  file: contracts/sale/NftSale.sol
  line: 51
  has: function setOperatorSigner
  says: setOperatorSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8ab29f00f7010332802d5efc01deee1c8abe001f'
  fn: operatorSigner()(address)
  is: '0x5502121c88b667f1de13b37ac52bab114123e604'
  says: The signer it keeps in storage is 0x5502121c88b667f1de13b37ac52bab114123e604 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x5502121c88b667f1de13b37ac52bab114123e604'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-condition
  source: '0x8ab29f00f7010332802d5efc01deee1c8abe001f'
  file: contracts/sale/NftSale.sol
  line: 88
  has: 'require(block.timestamp < roundEnd[_roundId], "Round has ended");'
  says: purchase runs only before its round's end time
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: round-0
  call: '0x8ab29f00f7010332802d5efc01deee1c8abe001f'
  fn: roundEnd(uint8)(uint32)
  args:
  - '0'
  is: '1715770800'
  says: Round 0 ended on 2024-05-15, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: round-1
  call: '0x8ab29f00f7010332802d5efc01deee1c8abe001f'
  fn: roundEnd(uint8)(uint32)
  args:
  - '1'
  is: '1717027200'
  says: Round 1 ended on 2024-05-30, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: round-2
  call: '0x8ab29f00f7010332802d5efc01deee1c8abe001f'
  fn: roundEnd(uint8)(uint32)
  args:
  - '2'
  is: '1718478000'
  says: Round 2 ended on 2024-06-15, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: round-3
  call: '0x8ab29f00f7010332802d5efc01deee1c8abe001f'
  fn: roundEnd(uint8)(uint32)
  args:
  - '3'
  is: '0'
  says: Round 3 has no end time
  for:
  - notes
- id: window-setter
  source: '0x8ab29f00f7010332802d5efc01deee1c8abe001f'
  file: contracts/sale/NftSale.sol
  lines:
  - 63
  - 65
  has: 'function updateRound(uint8 _roundId, uint32 _eventStart, uint32 _eventEnd) external onlyOwner {'
  says: The owner can set a round's start and end
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x8ab29f00f7010332802d5efc01deee1c8abe001f'
  fn: owner()(address)
  is: '0x5502121c88b667f1de13b37ac52bab114123e604'
  says: The owner can open a round and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x5502121c88b667f1de13b37ac52bab114123e604'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x5502121c88b667f1de13b37ac52bab114123e604'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase (NftSale.sol:109) is the only recover; rounds 0-2 ended 2024, round 3 unset; live EOA owner can updateRound and setOperatorSigner"
  claims: "16dcf34802e0a0c2f79348bdc4075465f9a61666554d6ae38c56bb09c9a64eb2"
related: []
---

## What happens

NftSale's purchase, its only signed function, is dormant: rounds 0 to 2 ended in 2024. The owner can open a round; then purchases need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [purchase](https://etherscan.io/address/0x8ab29f00f7010332802d5efc01deee1c8abe001f#code) runs only before its round's end time, then checks an ECDSA signature against the stored signer.
- [updateRound and setOperatorSigner](https://etherscan.io/address/0x8ab29f00f7010332802d5efc01deee1c8abe001f#code) set round times and replace the signer; only the owner can call them.
- Rounds 0 to 2 ended by 2024-06-15; the owner is [0x5502…e604](https://etherscan.io/address/0x5502121c88b667f1de13b37ac52bab114123e604), an account without code.

## Reviewer notes

### Mechanism

purchase (contracts/sale/NftSale.sol, line 79) recovers a signer on line 109 and tests it on line 109 against the signer it keeps in storage (operatorSigner() returns 0x5502121c88b667f1de13b37ac52bab114123e604). Neither isValidSignature selector is in the code, so that account is never asked. setOperatorSigner (contracts/sale/NftSale.sol, line 51) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: purchase (line 88) needs block.timestamp < roundEnd[roundId]. Rounds 0, 1 and 2 ended in 2024; every other round id (3 to 255) reads 0. The owner (no code, has sent transactions) can set a round with updateRound (lines 63 to 65).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that every sale round has ended and how one reopens; migration notice and rating stand.

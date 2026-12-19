---
id: contract-01535d60-rotate-signer-before-migrating
format: 2
title: Mint signer should rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A signer whose account takes real code stops counting; the owner can replace the key. The rounds
  checked are ended.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  code: bytecode
  code_url: https://etherscan.io/address/0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c#code
  copies: 2
  family: 95822c79e21f37bb2a35bc7edba8976e
  upgradeable: 'no'
  admin: '0xd4c00a9f83cf4c749d06ac9b1de0640758f9910d'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner replace the signer with setSigner before the signer's account takes real code; an EIP-7702
  delegation needs no change.
evidence_level: bytecode
checks:
- id: ended1
  call: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  fn: mintForPrivate1(uint256,uint256,bytes)()
  args:
  - 1
  - 0
  - '0x934e479ea1fe82bccab0fccdf6c6c0e55d00a52e4ec87496a2d2ef219ec646ef73a59af280d370f1856a8467b3dbc460a634a8f86553a83e6d7a7fa16f9d743f1c'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: The requested sales round has ended
  says: mintForPrivate1 refuses with the message that the sales round has ended
  for:
  - justification
  - what
- id: ended2
  call: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  fn: mintForPrivate2(uint256,uint256,bytes)()
  args:
  - 1
  - 0
  - '0x934e479ea1fe82bccab0fccdf6c6c0e55d00a52e4ec87496a2d2ef219ec646ef73a59af280d370f1856a8467b3dbc460a634a8f86553a83e6d7a7fa16f9d743f1c'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: The requested sales round has ended
  says: mintForPrivate2 refuses with the message that the sales round has ended
  for:
  - what
- id: ended3
  call: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  fn: mintForPublic1(uint256,uint256,bytes)()
  args:
  - 1
  - 0
  - '0x934e479ea1fe82bccab0fccdf6c6c0e55d00a52e4ec87496a2d2ef219ec646ef73a59af280d370f1856a8467b3dbc460a634a8f86553a83e6d7a7fa16f9d743f1c'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: The requested sales round has ended
  says: mintForPublic1 refuses with the message that the sales round has ended
  for:
  - what
- id: ended4
  call: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  fn: mintForPublic2(uint256,uint256,bytes)()
  args:
  - 1
  - 0
  - '0x934e479ea1fe82bccab0fccdf6c6c0e55d00a52e4ec87496a2d2ef219ec646ef73a59af280d370f1856a8467b3dbc460a634a8f86553a83e6d7a7fa16f9d743f1c'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: The requested sales round has ended
  says: mintForPublic2 refuses with the message that the sales round has ended
  for:
  - what
- id: ecdsa
  bytecode: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  has: '0x45434453413a20696e76616c6964207369676e6174757265206c656e677468'
  says: the code carries the OpenZeppelin ECDSA signature-length error, so signatures are recovered with ECDSA
  for:
  - evidence-2
  - what
- id: signer
  storage: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  slot: 2
  is: '0x2ded74483a067d8040e6c08a013007a929312e82'
  says: storage slot 2, the key mint signatures are compared with, holds this address
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x2ded74483a067d8040e6c08a013007a929312e82'
  is: empty
  says: the stored signer is an account with no code
  for:
  - evidence-1
  - justification
  - what
- id: mint-tx
  tx: '0xef51c34a15f498483896acefb4b1e5287146999b0fc099e427ad02fdbfbb188c'
  to: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  ok: true
  says: a mint with a 65-byte signature succeeded at this contract
  for:
  - evidence-1
  - what
- id: setsigner-sel
  selector: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  fn: setSigner(address)()
  says: the contract has setSigner(address)
  for:
  - action
- id: setsigner-rand
  call: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  fn: setSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSigner refuses a caller that is not the owner
  for:
  - action
  - evidence-2
  - justification
- id: setsigner-owner
  call: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  fn: setSigner(address)()
  args:
  - '0x2ded74483a067d8040e6c08a013007a929312e82'
  from: '0xd4c00a9f83cf4c749d06ac9b1de0640758f9910d'
  is: 0x
  says: setSigner succeeds when the owner calls it
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  fn: owner()(address)
  is: '0xd4c00a9f83cf4c749d06ac9b1de0640758f9910d'
  says: the owner is this address
  for:
  - action
  - what
- id: owner-eoa
  code: '0xd4c00a9f83cf4c749d06ac9b1de0640758f9910d'
  is: empty
  says: the owner is an account with no code, so it can send transactions
  for:
  - action
- id: setend-sel
  selector: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  fn: setEndTimestamp(uint256,uint256)()
  says: the contract has setEndTimestamp
  for:
  - what
- id: setstart-sel
  selector: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  fn: setStartTimestamp(uint256)()
  says: the contract has setStartTimestamp
  for:
  - what
- id: setend-rand
  call: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  fn: setEndTimestamp(uint256,uint256)()
  args:
  - 1
  - 9999999999
  from: '0xd4c00a9f83cf4c749d06ac9b1de0640758f9910d'
  is: 0x
  says: the owner can call setEndTimestamp
  for:
  - what
- id: no1271
  selector: '0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c'
  fn: isValidSignature(bytes32,bytes)()
  absent: true
  says: the contract has no ERC-1271 isValidSignature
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
- who: r-01535d60, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mint signer should rotate its key before its account takes real code. Its four mint functions take
    an ECDSA signature from one stored signer. A signer whose account takes real code stops counting; an EIP-7702
    delegation keeps working. All four mint functions now refuse because the sales round has ended; the owner can
    replace the signer and set round times. Have the owner replace the signer with setSigner before the signer''s
    account takes real code; an EIP-7702 INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Its four mint functions take an ECDSA signature from one stored signer. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. All four mint functions now refuse because the sales round has ended; the owner can replace the signer and set round times.

## Evidence

- [A successful mint](https://etherscan.io/tx/0xef51c34a15f498483896acefb4b1e5287146999b0fc099e427ad02fdbfbb188c) sent a 65-byte ECDSA signature to mintForPrivate1; the stored signer is an account without code.
- [The contract](https://etherscan.io/address/0x01535d60ae2f82ea32eb00b9350e6e752ccaca5c#code) is unverified; its bytecode has the OpenZeppelin ECDSA errors, and setSigner reverts for a caller that is not the owner.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. mintForPrivate1/2 and mintForPublic1/2 (selectors f4596b4b, fbad21da, f0dacfb8, b57456c0) take (amount, round, bytes signature). Each first checks the round window, then recovers the signature with OpenZeppelin ECDSA (65-byte length check, ecrecover through the precompile with all gas forwarded) and compares the result with the address in storage slot 2, which setSigner(address) (6c19e783) writes after an onlyOwner check against slot 0. The owner is an account without code and also the hub address. A signer whose account takes real code is not recovered, so its signatures stop counting; the owner replaces the key with setSigner. The one stored key is read at block 26,438,999 as 0x2ded7448...2e82, an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the bytecode has no isValidSignature selector (1626ba7e or 20c13b0b); a signer with code is not asked.
- Ruled out: A mint without a signature: the four mint selectors all take a signature, and no other mint selector is in the dispatch.
- Ruled out: Gas: ecrecover is called with GAS (all gas forwarded), so no fixed-gas fault.
- Ruled out: The signer cannot call setSigner itself (owner-only revert from the signer's address).
- Ruled out: Dormant: the four mint functions refuse now (round ended, tested with amount 1, round 0); round times are owner-settable, so the card states dormancy and not closure. Rounds 3, 4, 5 and 9 refuse the same way in all four functions; later round numbers were not tried.
- Ruled out: One more address runs the same code; it is not examined here.
- Ruled out: Who holds the signer key is not known; the contract holds 0.0004 ETH and no USDT.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.

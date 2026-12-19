---
id: contract-de95e3a8-rotate-signer-before-migrating
format: 2
title: Rotate the payment signer before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the key before
  that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde95e3a89637895cb11742734646bd9a109d9f82'
  code: bytecode
  code_url: https://etherscan.io/address/0xde95e3a89637895cb11742734646bd9a109d9f82#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6f9fb2ff28573c39619a3f8633a703178fff6768'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the payment signer with a new key before the current signer's account takes real code.
evidence_level: executed
checks:
- id: signer
  call: '0xde95e3a89637895cb11742734646bd9a109d9f82'
  data: '0x94d2f652'
  is: '0x00000000000000000000000016a72179d18ffea78e4b48bf3c464a995959d273'
  says: the contract returns 0x16a72179d18ffea78e4b48bf3c464a995959d273 as the signer it stores
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0x16a72179d18ffea78e4b48bf3c464a995959d273'
  is: empty
  bytes: 0
  says: the signer's account holds no code at the block
  for:
  - what
- id: slot5
  storage: '0xde95e3a89637895cb11742734646bd9a109d9f82'
  slot: '0x5'
  is: '0x00000000000000000000000016a72179d18ffea78e4b48bf3c464a995959d27300'
  says: the signer sits in storage slot 5, shifted eight bits, with the paused flag in its low byte
  for:
  - evidence-2
- id: compare
  bytecode: '0xde95e3a89637895cb11742734646bd9a109d9f82'
  has: 6005546001600160a01b03838116610100909204161415
  says: the payment code compares the recovered address with the signer read from slot 5 and shifted eight bits
  for:
  - evidence-1
  - evidence-2
  - what
- id: paused
  call: '0xde95e3a89637895cb11742734646bd9a109d9f82'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: owner
  call: '0xde95e3a89637895cb11742734646bd9a109d9f82'
  fn: owner()(address)
  is: '0x6F9FB2fF28573c39619a3F8633A703178FFf6768'
  says: the owner account that can replace the signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter
  call: '0xde95e3a89637895cb11742734646bd9a109d9f82'
  data: '0x3d6eb9af00000000000000000000000016a72179d18ffea78e4b48bf3c464a995959d273'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: the function that writes the signer reverts for a caller that is not the owner, with the owner check's error
  for:
  - action
  - evidence-3
  - justification
  - what
- id: tx-pay
  tx: '0x9a9d6936104f5bdf96d5028abd1f5bb8d03a0c55572b668f8b9466a933930e67'
  to: '0xde95e3a89637895cb11742734646bd9a109d9f82'
  ok: true
  says: a real payment sent to this contract succeeds
  for:
  - evidence-1
  - what
- id: transfer
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000007defca363dc0b60d2eb9eb77074f322f5ed97bdc'
  - '0x0000000000000000000000006f9fb2ff28573c39619a3f8633a703178fff6768'
  from: 26364647
  to: 26364647
  min: 1
  has: '0x000000000000000000000000000000000000000000000000000000000000271d'
  says: USDT moved the order's amount (0x271d) from the payer's address to the receiver in the payment's block
  for:
  - evidence-1
  - what
- id: replay-code
  replay: '0x013ea050b6fdefec327ac73dcc5ba590392a8049cedb0a7a6609930d5a26bcb3'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer, the same payment reverts
  for:
  - justification
  - what
- id: replay-deleg
  replay: '0x013ea050b6fdefec327ac73dcc5ba590392a8049cedb0a7a6609930d5a26bcb3'
  run: eip8151_signer_delegated
  ok: true
  says: an EIP-7702 delegation at the signer still recovers
  for:
  - what
- id: no1271
  selector: '0xde95e3a89637895cb11742734646bd9a109d9f82'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 signature check
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-de95e3a8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The payment contract at 0xde95e3a8 takes an order signed by one stored signer key (slot 5), moves
    the payer''s token to the receiver the order names, and lets the owner replace that key through an owner-only
    setter (selector 0x3d6eb9af) that also bumps a signer version. A real payment this contract accepted (tx 0x9a9d6936)
    carries a signature from the stored signer, and the study''s replay of it fails with real code at the signer
    and passes with an EIP-7702 delegation. The signer 0x16a72179 and the owner 0x6f9fb2ff are accounts with no
    code; the owner is also the receiver the order must name, so the card''s "the receiver named in the order" is
    true but narrower than it sounds. A signer whose account takes real code stops authorising until the owner rotates:
    PQ-17 migration notice, INFORMATIONAL. The card''s executed evidence is the study''s replay; the rest is bytecode
    and calls.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds. A real payment this contract accepted (tx 0x9a9d6936) carries a signature from the stored signer, and the code compares the recovered address with the signer in slot 5 and reverts otherwise; the owner 0x6f9fb2ff, a live EOA, can replace the key through the setter whose selector the card checks. The dossier's replay of that transaction fails with real code at the signer and passes with an EIP-7702 delegation, which is the card's executed evidence. A payment signer whose account takes real code stops authorising until the owner rotates, so the PQ-17 migration notice at INFORMATIONAL is right."
  claims: "0709c03c7420f9f02506c93a42d6b9834b2df891d2ae19a1df32ff78432cfd5c"
related: []
---

## What happens

This contract takes an order signed by one stored signer key, moves the payer's token to the receiver named in the order, and lets the owner replace that key. Once the signer's account takes real code, payments revert until the key is replaced; an EIP-7702 delegation at the signer still works.

## Evidence

- A [real payment](https://etherscan.io/tx/0x9a9d6936104f5bdf96d5028abd1f5bb8d03a0c55572b668f8b9466a933930e67) this contract accepted, carrying a signature from the signer it stores.
- The [code](https://etherscan.io/address/0xde95e3a89637895cb11742734646bd9a109d9f82#code) compares the recovered address with the signer in storage and reverts otherwise.
- The [owner](https://etherscan.io/address/0x6F9FB2fF28573c39619a3F8633A703178FFf6768) can replace the signer at any time.

## Reviewer notes

### Mechanism

The only payable function, selector 0xf7e32e70, checks in order: not paused (slot 5, low byte), four non-zero id words, a non-zero amount, the receiver equal to the constant 0x6f9fb2ff...6768, the payer zero or the caller, the token allowed (mapping at slot 7), the deadline in the future, the order's signer version equal to slot 6, and its nonce unused (mappings 8 and 9). It rebuilds the EIP-712 digest (domain VideoPlatformPayments, version 1, chain id, this address) and recovers the signer with OpenZeppelin ECDSA, forwarding all gas and never asking the signer's account. It reverts with ECDSAInvalidSignature (0x8baa579f) unless the recovered address equals (sload(5) >> 8) & 0xffff...ff. It then marks the nonce and the order used and sends the token to the receiver with transferFrom, or ETH when the token word is 0xffff...ff. The setter at 0x3d6eb9af runs the owner check, requires a non-zero new signer with no code, writes it into slot 5 beside the paused flag, increments slot 6 and emits 0x68e652dc...

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not a fixed gas amount: the ecrecover STATICCALL forwards all remaining gas, so the recovery does not depend on a fixed budget.
- Ruled out: No ERC-1271 path: the selector is absent from the runtime code and the code never calls the signer's account.
- Ruled out: Not a signature another party re-checks later: the payer uses the signature in the same call that pays.
- Ruled out: The owner is a live account with no code and nonce 4 at the block, so the rotation can be made.
- Ruled out: No copies and no dependents: this address alone runs this code, and it is in use, with calls in the last 90 days.
- Ruled out: The real transaction's deadline has passed at block 26,438,999, so it cannot be replayed through eth_call.
- Ruled out: Not a quantum-exposure card: the signer's account has never sent a transaction, so no public key of it is on chain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

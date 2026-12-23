---
id: skycat-52affc24-rotate-signer-before-migrating
format: 2
title: SkyCat auction mint stops if its signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52affc245d09acb0e6aa110d09b209207651a857'
  name: SkyCat
  code: bytecode
  code_url: https://etherscan.io/address/0x52affc245d09acb0e6aa110d09b209207651a857#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5aedcb9704f7eec72dc649ecc404608ccb7cb623'
value:
  usd: 126
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the auction signer with setSinger before that key's account takes real code.
evidence_level: bytecode
checks:
- id: sigerr
  bytecode: '0x52affc245d09acb0e6aa110d09b209207651a857'
  has: 47657420766966657279207369676e61747572652066697374
  says: the mint reverts with 'Get vifery signature fist' when the signature is not the stored signer's
  for:
  - evidence-1
  - justification
  - what
- id: verr
  bytecode: '0x52affc245d09acb0e6aa110d09b209207651a857'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the code holds the ECDSA library's checks
  for:
  - what
- id: nofull1271
  selector: '0x52affc245d09acb0e6aa110d09b209207651a857'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - what
- id: slot-signer
  storage: '0x52affc245d09acb0e6aa110d09b209207651a857'
  slot: '0x1a'
  is: '0x000000000000000000000000cec8e61a4609413af9e6003ab4328a91cdf240e8'
  says: the signer key stored at the block
  for:
  - justification
  - what
- id: signer-eoa
  code: '0xcec8e61a4609413af9e6003ab4328a91cdf240e8'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: setter
  call: '0x52affc245d09acb0e6aa110d09b209207651a857'
  fn: setSinger(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: 'Ownable: caller is not the owner'
  says: setSinger replaces the signer and only the owner may call it
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x52affc245d09acb0e6aa110d09b209207651a857'
  fn: owner()(address)
  is: '0x5aedcb9704f7eec72dc649ecc404608ccb7cb623'
  says: the owner who can replace the signer
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0x5aedcb9704f7eec72dc649ecc404608ccb7cb623'
  is: 11
  says: the owner has sent transactions
  for:
  - justification
- id: supply
  call: '0x52affc245d09acb0e6aa110d09b209207651a857'
  fn: totalSupply()(uint256)
  is: 5
  says: five tokens are minted
  for:
  - what
- id: epoch
  call: '0x52affc245d09acb0e6aa110d09b209207651a857'
  fn: AuctionEpochSupply()(uint256)
  is: 5
  says: the auction cap equals the supply, so no auction mint fits
  for:
  - what
- id: name
  call: '0x52affc245d09acb0e6aa110d09b209207651a857'
  fn: name()(string)
  is: SkyCat
  says: the token's name
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-52affc24-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from a decompilation. The payable auction mint (selector 0x0f97ef8d, takes
    bytes) requires msg.sender == tx.origin and the auction flag (slot 0x11), recovers an ECDSA signature (OpenZeppelin
    ECDSA revert strings) and requires it to come from the address in slot 0x1a, else ''Get vifery signature fist''.
    setSinger (0xf25259f6) writes slot 0x1a and is owner-only (slot 8). Auction mints are also capped by AuctionEpochSupply,
    which setAuctionConfig (owner-only) raises; at the block it equals totalSupply (5), so auction mints revert
    until the owner raises it. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode evidence, as the author found
    and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing checks: the stored signer has no code, the ECDSA checks and signer revert string are in the bytecode, there is no ERC-1271 path, and setSinger is owner-only with a live owner. That fits PQ-17, a migration notice rated INFORMATIONAL with impact liveness, and the action follows from it."
  claims: "6bfcce171a0fa29afeabe42366351cd61b99a924ea3ad9798aa59a5670b65608"
related: []
---

## What happens

SkyCat's auction mint accepts a buyer only with an ECDSA signature from one signer key kept in storage. If that key's account takes real code, auction mints stop; an EIP-7702 delegation keeps working. Its auction supply is used up at the block; the owner can reopen it.

## Evidence

- The [contract code](https://etherscan.io/address/0x52affc245d09acb0e6aa110d09b209207651a857#code) holds the ECDSA checks and setSinger, an owner-only setter of the signer.

## Reviewer notes

### Mechanism

Unverified code, read from a decompilation. The payable auction mint (selector 0x0f97ef8d, takes bytes) requires msg.sender == tx.origin and the auction flag (slot 0x11), recovers an ECDSA signature (OpenZeppelin ECDSA revert strings) and requires it to come from the address in slot 0x1a, else 'Get vifery signature fist'. setSinger (0xf25259f6) writes slot 0x1a and is owner-only (slot 8). Auction mints are also capped by AuctionEpochSupply, which setAuctionConfig (owner-only) raises; at the block it equals totalSupply (5), so auction mints revert until the owner raises it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: no isValidSignature selector in the code
- Ruled out: a removal for an unset key: slot 0x1a holds a key with no code
- Ruled out: a dead owner: the owner account has sent 11 transactions
- Ruled out: a fixed gas amount for the recovery: the scan found no constant gas

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

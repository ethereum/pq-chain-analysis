---
id: contract-105214d2-quote-signer
format: 2
title: "One forged key lets a buyer set this shop's ETH price to near zero"
status: confirmed
severity: MEDIUM
justification: "Every quote's ETH price trusts one ECDSA key; the owner can put in another check by an upgrade."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-31
block: 26752100
contract:
  address: "0x105214d238443cc0f7d95b612e89913e10e674fc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x105214d238443cc0f7d95b612e89913e10e674fc#code
  proxy_of: "0x924b79617fa5927bbbabccb5760915de53c3569f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x73f443d6880590e07fc67fd5c9ff765cc270e725"
value:
  usd: 977
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the shop to take its prices from a post-quantum signature or from its own storage; a new ECDSA signer doesn't help."
evidence_level: executed
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2cae1-61fd-7188-b1af-3e74b5fad06c, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 23 checks hold at block 26,752,100: the slot-6 key signs the quote's ETH price, the vault's pause logs sit in the purchase's block, the contract books its share to the owner and 0x2a366fa0, and the owner can upgrade."
  claims: "5fa6e539cc969256d42bf6038a69c17c74f2dc6eb727290ee8ea3c266cc8a13d"
related: []
checks:
- id: signer
  storage: "0x105214d238443cc0f7d95b612e89913e10e674fc"
  slot: "0x6"
  is: "0x0000000000000000000000009d32e2ebe2406cc0bf76e03273728070d316d860"
  says: "one account signs every quote's ETH price"
  for: [what, evidence-1]
- id: signer-key
  code: "0x9d32e2ebe2406cc0bf76e03273728070d316d860"
  is: empty
  says: "it has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: no-erc1271
  bytecode: "0x924b79617fa5927bbbabccb5760915de53c3569f"
  has: "1626ba7e"
  absent: true
  says: "the implementation never asks a signer with code (no ERC-1271 selector)"
  for: [justification, notes]
- id: real-buy
  tx: "0x8c76eb2fa84ade67c22dd1a637aa29962e3fb59baf4f2c6cb6b01bb8df689aa4"
  to: "0x105214d238443cc0f7d95b612e89913e10e674fc"
  ok: true
  says: "a real purchase that carries the signed price"
  for: [what, evidence-2]
- id: wrong-key
  call: "0x105214d238443cc0f7d95b612e89913e10e674fc"
  at: 26741977
  data: "0x127437b000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007b2bc2802a45ca8e965c832ffd156a9a1f749548000000000000000000000000000000000000000000000000001289be4c702000000000000000000000000000000000000000000000000000000000006b34c370000000000000000000000000000000000000000000000000005cb0b77e30a000000000000000000000000000000000000000000000000000000000006b34c2ff000000000000000000000000000000000000000000000000000000006b34c374000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000412d0e3fcf0f7833e4db15ccfca262cb41faf59b400a7af9fc5f553af20a94bf5b066d6348a8baf27834d649b0273fce7cfd94f02188bd0989d40e1e3a1241a2331b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7b2bc2802a45ca8e965c832ffd156a9a1f749548"
  value: 5218000000000000
  override:
    "0x105214d238443cc0f7d95b612e89913e10e674fc":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000006": "0x0000000000000000000000000e13fff9a3821b7a5aba2f016d131bc6a5c66f48"
  reverts: true
  says: "just before it, the same purchase is refused when another account stands as the signer, so that signature alone sets the terms"
  for: [what, evidence-2, justification]
- id: price-signed
  call: "0x105214d238443cc0f7d95b612e89913e10e674fc"
  at: 26741977
  data: "0x127437b000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007b2bc2802a45ca8e965c832ffd156a9a1f7495480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b34c3700000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000006b34c2ff000000000000000000000000000000000000000000000000000000006b34c374000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000412d0e3fcf0f7833e4db15ccfca262cb41faf59b400a7af9fc5f553af20a94bf5b066d6348a8baf27834d649b0273fce7cfd94f02188bd0989d40e1e3a1241a2331b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7b2bc2802a45ca8e965c832ffd156a9a1f749548"
  value: 1
  reverts_with: "0x89fb51b5"
  says: "the quote's price is signed: changing it is refused as an invalid signature"
  for: [what, evidence-2, justification, notes]
- id: price-rule
  call: "0x105214d238443cc0f7d95b612e89913e10e674fc"
  at: 26741977
  data: "0x127437b000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007b2bc2802a45ca8e965c832ffd156a9a1f7495480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b34c370000000000000000000000000000000000000000000000000005cb0b77e30a000000000000000000000000000000000000000000000000000000000006b34c2ff000000000000000000000000000000000000000000000000000000006b34c374000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000412d0e3fcf0f7833e4db15ccfca262cb41faf59b400a7af9fc5f553af20a94bf5b066d6348a8baf27834d649b0273fce7cfd94f02188bd0989d40e1e3a1241a2331b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7b2bc2802a45ca8e965c832ffd156a9a1f749548"
  value: 0
  reverts_with: "0x0dd992ac"
  says: "the payment must equal the signed price times the quantity divided by 5"
  for: [notes]
- id: sig-digit
  call: "0x105214d238443cc0f7d95b612e89913e10e674fc"
  at: 26741977
  data: "0x127437b000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007b2bc2802a45ca8e965c832ffd156a9a1f749548000000000000000000000000000000000000000000000000001289be4c702000000000000000000000000000000000000000000000000000000000006b34c370000000000000000000000000000000000000000000000000005cb0b77e30a000000000000000000000000000000000000000000000000000000000006b34c2ff000000000000000000000000000000000000000000000000000000006b34c374000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000412c0e3fcf0f7833e4db15ccfca262cb41faf59b400a7af9fc5f553af20a94bf5b066d6348a8baf27834d649b0273fce7cfd94f02188bd0989d40e1e3a1241a2331b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7b2bc2802a45ca8e965c832ffd156a9a1f749548"
  value: 5218000000000000
  reverts: true
  says: "the same purchase with one digit of the signature changed is refused"
  for: [evidence-2, notes]
- id: vault-tokens
  call: "0x33d849f2e794f6c231f87342504ce1f679042a03"
  fn: "TOKENS_PER_NFT()(uint256)"
  is: 117000000000000000000000
  says: "the vault sells each NFT for a fixed 117,000 MOMO"
  for: [what, evidence-2, notes]
- id: vault-fee
  call: "0x33d849f2e794f6c231f87342504ce1f679042a03"
  fn: "quoteNextFee()(uint256)"
  is: 292500000000000
  says: "and charges a 0.0002925 ETH fee on each sale"
  for: [notes]
- id: vault-owner
  call: "0x33d849f2e794f6c231f87342504ce1f679042a03"
  fn: "owner()(address)"
  is: "0x105214d238443cc0f7d95b612e89913e10e674fc"
  says: "the shop owns the vault it buys from"
  for: [notes]
- id: momo-paid
  logs: "0x664e9d73db2a3514f6b437137de4779977a06e81"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 26741978
  to: 26741978
  topics: ["0x0000000000000000000000007b2bc2802a45ca8e965c832ffd156a9a1f749548", "0x000000000000000000000000105214d238443cc0f7d95b612e89913e10e674fc"]
  min: 1
  has: "18c6952c6b6ebf200000"
  says: "the purchase moved 117,000 MOMO from the buyer to the shop"
  for: [what, evidence-2, notes]
- id: not-paused
  call: "0x105214d238443cc0f7d95b612e89913e10e674fc"
  fn: "paused()(bool)"
  is: false
  says: "the shop is not paused at the block"
  for: [notes]
- id: vault-paused
  call: "0x33d849f2e794f6c231f87342504ce1f679042a03"
  fn: "paused()(bool)"
  is: true
  says: "the vault is paused at the block"
  for: [notes]
- id: vault-unpaused
  logs: "0x33d849f2e794f6c231f87342504ce1f679042a03"
  topic: "0x5db9ee0a495bf2e6ff9c91a7834c1ba4fdd244a5e8aa4e537bd38aeae4b073aa"
  from: 26741978
  to: 26741978
  count: 1
  has: "105214d238443cc0f7d95b612e89913e10e674fc"
  says: "the vault's one Unpaused event in the purchase's block names the shop"
  for: [notes]
- id: vault-repaused
  logs: "0x33d849f2e794f6c231f87342504ce1f679042a03"
  topic: "0x62e78cea01bee320cd4e420270b5ea74000d11b0c9f74754ebdbfc544b05a258"
  from: 26741978
  to: 26741978
  count: 1
  has: "105214d238443cc0f7d95b612e89913e10e674fc"
  says: "the vault's one Paused event in the purchase's block names the shop"
  for: [notes]
- id: expired
  call: "0x105214d238443cc0f7d95b612e89913e10e674fc"
  at: 26752100
  data: "0x127437b000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007b2bc2802a45ca8e965c832ffd156a9a1f749548000000000000000000000000000000000000000000000000001289be4c702000000000000000000000000000000000000000000000000000000000006b34c370000000000000000000000000000000000000000000000000005cb0b77e30a000000000000000000000000000000000000000000000000000000000006b34c2ff000000000000000000000000000000000000000000000000000000006b34c374000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000412d0e3fcf0f7833e4db15ccfca262cb41faf59b400a7af9fc5f553af20a94bf5b066d6348a8baf27834d649b0273fce7cfd94f02188bd0989d40e1e3a1241a2331b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7b2bc2802a45ca8e965c832ffd156a9a1f749548"
  value: 5218000000000000
  reverts_with: "0x1ab7da6b"
  says: "the purchase read is refused at the block because its deadline passed"
  for: [notes]
- id: deadline
  call: "0x105214d238443cc0f7d95b612e89913e10e674fc"
  at: 26741977
  data: "0x127437b000000000000000000000000000000000000000000000000000000000000000010000000000000000000000007b2bc2802a45ca8e965c832ffd156a9a1f749548000000000000000000000000000000000000000000000000001289be4c702000000000000000000000000000000000000000000000000000000000006b34c370000000000000000000000000000000000000000000000000005cb0b77e30a000000000000000000000000000000000000000000000000000000000006b34c2ff000000000000000000000000000000000000000000000000000000006b333cd4000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000412d0e3fcf0f7833e4db15ccfca262cb41faf59b400a7af9fc5f553af20a94bf5b066d6348a8baf27834d649b0273fce7cfd94f02188bd0989d40e1e3a1241a2331b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7b2bc2802a45ca8e965c832ffd156a9a1f749548"
  value: 5218000000000000
  reverts_with: "0x8727a7f9"
  says: "moving the quote's deadline is refused"
  for: [notes]
- id: admin
  call: "0x73f443d6880590e07fc67fd5c9ff765cc270e725"
  fn: "owner()(address)"
  is: "0x03711e1fa84ae3814e00bdf9f219cd75fb500b60"
  says: "the owner also controls the proxy's admin contract"
  for: [justification, evidence-3]
- id: owner-key
  code: "0x03711e1fa84ae3814e00bdf9f219cd75fb500b60"
  is: empty
  says: "the admin contract's owner is an account without code"
  for: [justification, evidence-3]
- id: admin-upgrades
  call: "0x73f443d6880590e07fc67fd5c9ff765cc270e725"
  data: "0x4b1de1a5000000000000000000000000105214d238443cc0f7d95b612e89913e10e674fc000000000000000000000000924b79617fa5927bbbabccb5760915de53c3569f000000000000000000000000924b79617fa5927bbbabccb5760915de53c3569f"
  from: "0x03711e1fa84ae3814e00bdf9f219cd75fb500b60"
  is: "0x"
  says: "the owner can call the admin contract's upgrade, which checks the current implementation"
  for: [action, justification, evidence-3]
- id: admin-new-impl
  call: "0x73f443d6880590e07fc67fd5c9ff765cc270e725"
  data: "0x4b1de1a5000000000000000000000000105214d238443cc0f7d95b612e89913e10e674fc000000000000000000000000924b79617fa5927bbbabccb5760915de53c3569f000000000000000000000000105214d238443cc0f7d95b612e89913e10e674fc"
  from: "0x03711e1fa84ae3814e00bdf9f219cd75fb500b60"
  is: "0x"
  says: "and point the proxy at another implementation"
  for: [action, justification, evidence-3]
- id: booked
  logs: "0x105214d238443cc0f7d95b612e89913e10e674fc"
  topic: "0xc199d60f01c9b05e3220d72bd31595f8fa8397627f4ba2c6a864805ca929332b"
  from: 26741978
  to: 26741978
  count: 2
  says: "in that purchase the contract books its share of the price to the owner and one more account"
  for: [whose, notes]
---

## What happens

This shop sells NFTs from a vault for a fixed 117,000 MOMO plus an ETH price that one account signs, an ECDSA key. A quantum attacker who derives that key signs his own ETH price and buys the NFTs for almost no ETH.

## Evidence

- [One account](https://etherscan.io/address/0x9d32e2ebe2406cc0bf76e03273728070d316d860) signs every quote's ETH price. It has no code, so it's a plain ECDSA key.
- [This purchase](https://etherscan.io/tx/0x8c76eb2fa84ade67c22dd1a637aa29962e3fb59baf4f2c6cb6b01bb8df689aa4) paid a signed price: 0.005218 ETH and 117,000 MOMO. Run again just before it with another account as the signer, it is refused.
- Its [owner](https://etherscan.io/address/0x03711e1fa84ae3814e00bdf9f219cd75fb500b60) can replace the contract's code through the proxy's admin contract.

## Reviewer notes

### Mechanism

Read from bytecode; names are ours. A buyer sends a quote with its quantity, recipient, prices, times and a signature (0x127437b0, 0x336b2d5c, 0x87552d91 or 0xa8b5bb9b). The contract recovers the quote's signer with ecrecover and compares it with slot 6, then checks the payment and hands over the NFT. No path asks a signer with code (ERC-1271).

The quote signs the ETH price: one NFT at a quoted total of 0.02609 ETH pays 0.005218 ETH (the total times the quantity, divided by 5). The shop buys the NFT from its vault 0x33d849f2 for a fixed 117,000 MOMO and the vault's 0.0002925 ETH fee, and keeps the rest. A forged key signs a quote at almost no ETH; the buyer still pays the vault's 117,000 MOMO.

Rating: the owner can fix it with an upgrade. MEDIUM.

### Checks

- Header facts at block 26,752,100: code 2,139 bytes; EIP-1967 impl 0x924b79617fa5927bbbabccb5760915de53c3569f, admin 0x73f443d6880590e07fc67fd5c9ff765cc270e725; Sourcify: proxy verified as TransparentUpgradeableProxy, impl not verified; value 0.62 ETH = $977.
- The quote path is live at the block: the shop is not paused, and the purchase transaction unpauses the vault before buying and pauses it after (its Unpaused and Paused events for the shop in the purchase's block), so the vault's pause does not close it. The quote carries its deadline; the purchase read at the block is refused as it passed.
- The purchase paid 0.005218 ETH (the signed price) and 117,000 MOMO; the shop paid the vault its 0.0002925 ETH fee and kept the rest. The vault 0x33d849f2 held 1,295 NFTs at the block and the shop owns it.
- The quote's price and times are signed: a changed price is refused as an invalid signature (0x89fb51b5); a changed signature digit with ECDSA: invalid signature; a zero payment with the expected price (0x0dd992ac).
- The forged key sets the ETH price only: the vault's 117,000 MOMO per NFT and its fee are fixed, so the buyer pays about 0.002925 ETH in MOMO by the vault's oracle plus almost no ETH.
- Ruled out: an ERC-1271 path (no selector in the implementation) and any path taking the MOMO price from the quote.
- 200 purchases since block 25,983,987 went through it.
- Whose money: the shop's. In the purchase read, the buyer got the NFT at once and the contract booked its 0.0049 ETH share of the price to the owner and to 0x2a366fa0 (booked). Up to the block ETH left only to these two accounts and to the vault.

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26752100.
- 2026-12-31: found by the scan of code created or first called since block 26,731,354 (#209).
- 2027-01-01: read again for #7116: the vault's 117,000 MOMO and 0.0002925 ETH fee, the signed price and payment rule (0.005218 ETH per NFT), the MOMO payment, the admin's upgrade; corrected "for next to nothing" and the missing MOMO price; the vault pause around the purchase backed by its Unpaused and Paused events.
- 2027-01-01: whose money it is, with its check (#209).

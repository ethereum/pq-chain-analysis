---
id: contract-105214d2-quote-signer
format: 2
title: "One forged key lets anyone buy this shop's NFTs at a price he writes himself"
status: candidate
severity: MEDIUM
justification: "Every sale trusts one ECDSA key for its price; the owner can put in another check by an upgrade."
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
reviews: []
related: []
checks:
- id: signer
  storage: "0x105214d238443cc0f7d95b612e89913e10e674fc"
  slot: "0x6"
  is: "0x0000000000000000000000009d32e2ebe2406cc0bf76e03273728070d316d860"
  says: "one account signs every price"
  for: [what, evidence-1]
- id: signer-key
  code: "0x9d32e2ebe2406cc0bf76e03273728070d316d860"
  is: empty
  says: "it has no code: a plain ECDSA key"
  for: [what, evidence-1]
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
- id: admin
  call: "0x73f443d6880590e07fc67fd5c9ff765cc270e725"
  fn: "owner()(address)"
  is: "0x03711e1fa84ae3814e00bdf9f219cd75fb500b60"
  says: "the owner also controls the proxy's admin contract"
  for: [justification, evidence-3]
- id: admin-upgrades
  call: "0x73f443d6880590e07fc67fd5c9ff765cc270e725"
  data: "0x4b1de1a5000000000000000000000000105214d238443cc0f7d95b612e89913e10e674fc000000000000000000000000924b79617fa5927bbbabccb5760915de53c3569f000000000000000000000000924b79617fa5927bbbabccb5760915de53c3569f"
  from: "0x03711e1fa84ae3814e00bdf9f219cd75fb500b60"
  is: "0x"
  says: "and can replace the contract's code"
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

This contract sells NFTs of one collection out of a vault, at prices that one account signs, an ECDSA key. A quantum attacker who derives that key signs his own prices and buys the NFTs for next to nothing.

## Evidence

- [One account](https://etherscan.io/address/0x9d32e2ebe2406cc0bf76e03273728070d316d860) signs every price. It has no code, so it's a plain ECDSA key.
- [This purchase](https://etherscan.io/tx/0x8c76eb2fa84ade67c22dd1a637aa29962e3fb59baf4f2c6cb6b01bb8df689aa4) paid a signed price. Run again just before it with another account as the signer, it is refused with InvalidQuoteSigner().
- Its [owner](https://etherscan.io/address/0x03711e1fa84ae3814e00bdf9f219cd75fb500b60) can replace the contract's code through the proxy's admin contract.

## Reviewer notes

### Mechanism

Read from bytecode; names are ours. A buyer sends a quote with its prices, times and a signature (0x127437b0, 0x336b2d5c, 0x87552d91 or 0xa8b5bb9b). The contract recovers the quote's signer with ecrecover and compares it with the account in slot 6, then takes the payment and hands over the NFT. No path asks a signer with code (ERC-1271).

Rating: the owner can fix it with an upgrade. MEDIUM.

### Checks

- eth_getCode at block 26,752,100: 2,139 bytes
- EIP-1967 implementation slot at block 26,752,100: 0x924b79617fa5927bbbabccb5760915de53c3569f
- EIP-1967 admin slot at block 26,752,100: 0x73f443d6880590e07fc67fd5c9ff765cc270e725
- Sourcify for 0x105214d238443cc0f7d95b612e89913e10e674fc: verified, name TransparentUpgradeableProxy
- Sourcify and Etherscan for 0x924b79617fa5927bbbabccb5760915de53c3569f: not verified
- value at block 26,752,100: 0.62 ETH + 0 priced tokens = $977
- The $977 of ETH in the contract isn't what a forged price takes. The NFTs are: the vault 0x33d849f2 held 1,295 at the block, the two sales read paid about 0.005 ETH, and value.usd doesn't count them.
- A purchase with a forged low price wasn't run: the layout of the signed quote isn't known. The refusal above shows that the signer alone decides.
- 200 purchases since block 25,983,987 went through it.
- Whose money: the shop's. In the purchase read, the buyer got the NFT at once and the contract booked its 0.0049 ETH share of the price to the owner and to 0x2a366fa0 (booked). Up to the block ETH left only to these two accounts and to the vault.

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26752100.
- 2026-12-31: found by the scan of code created or first called since block 26,731,354 (#209).
- 2027-01-01: whose money it is, with its check (#209).

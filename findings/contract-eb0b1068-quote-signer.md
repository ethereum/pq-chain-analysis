---
id: contract-eb0b1068-quote-signer
format: 2
title: Fee contract takes payments at prices signed by one ECDSA quote key
status: confirmed
severity: LOW
justification: 'No config is set, so every quote path reverts; a forged quote key could only divert the operator''s own fee income.'
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xeb0b10682f876d177c7cae82ee8bcb896b2c83b9'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xfa3af86489ff663b4da201e43680f9ceecfc8ef4ea9332ee92c7cec2073ab800.sol
  proxy_of: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  copies: 1
  family:
  upgradeable: 'yes'
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set the config only together with a post-quantum quote signature check, never with the ECDSA one.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xeb0b10682f876d177c7cae82ee8bcb896b2c83b9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: signer-lookup
  bytecode: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  has: 63926a2ede
  says: the quote signer comes from config call 0x926a2ede
  for:
  - what
  - evidence-1
- id: typehash
  bytecode: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  has: 7f7cf24fd742e9fb59e6dee8c802efc95f416811c39eaa2b30d51b2d431bbacfea
  says: quotes use a fixed type hash
  for:
  - what
  - evidence-1
- id: domain
  bytecode: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  has: 6c4f7065726174696e6746656573
  says: the signing domain is named OperatingFees
  for:
  - what
- id: recover
  bytecode: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the contract recovers the quote signer with ECDSA
  for:
  - what
  - evidence-1
- id: revenue
  selector: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  fn: withdrawRevenue()
  says: collected fees are revenue the operator withdraws
  for:
  - what
- id: upgrade
  selector: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  fn: upgradeToAndCall(address,bytes)
  says: the contract is upgradeable
  for:
  - notes
- id: quote-key
  call: '0xeb0b10682f876d177c7cae82ee8bcb896b2c83b9'
  data: '0xb6c366bf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the account answers its config-address getter (0xb6c366bf) with the zero address, so no config is set and the quote path reverts
  for:
  - justification
  - what
- id: impl-uups
  call: '0x0f705f788fe7495f1411e1b9ca7e337a81215042'
  fn: proxiableUUID()(bytes32)
  is: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: the implementation answers proxiableUUID with the implementation slot, so it is a UUPS implementation
  for:
  - action
  - notes
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The quote-key getter answers the zero address, so no quote can pass, and the implementation carries proxiableUUID, which the config owner needs to upgrade."
  claims: "cb6cc400d59f6a9a7e64ccbfe6175a20d939968f81d946d372798182b0f3eb6b"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: getter 0xb6c366bf returns zero so 8470d0f0 (reads config 0x926a2ede signer, OZ ECDSA recover) reverts; the card states the path is dormant; no ERC-1271 path or owner twin."
  claims: "1a1e3774039ff6a97c1d500338972de9acca80c580b6e16bf742cbbca6c675b7"
related: []
---

## What happens

This contract collects fees for promotions. A payer submits a price quote signed by a quote key, recovered with ECDSA. No config is set at the block, so every such call reverts. Once a config names a quote key, a quantum computer that recovers it could quote any price.

## Evidence

- The [decompiled payment function](code/0xfa3af86489ff663b4da201e43680f9ceecfc8ef4ea9332ee92c7cec2073ab800.sol) recovers the quote signer with ECDSA, requires the quote key and adds the payment to revenue.

## Reviewer notes

### Mechanism

8470d0f0: nonReentrant (transient), not paused, payer == msg.sender, deadline in the future, kind < 3 with day rules; config.926a2ede() returns a struct whose second word is the signer; digest typehash 0x7cf24fd7 over the order; OZ ECDSA.recover must equal the signer (else revert 0xa7932e6a); then the payment is taken and added to availableRevenue. The config is the address stored by initialize in the low 20 bytes of the slot read by 0xb6c366bf; it is zero at the block, so 8470d0f0, withdrawRevenue() and upgradeToAndCall all call a zero address and revert, and nobody can pay, withdraw or upgrade until a config is set. No transaction to it up to the block. ETH at the block: none; token balances were not read, as the implementation is not verified. Exits in the decompiled code: withdrawRevenue() (collected fees only, to the treasury the config names) and upgradeToAndCall (requires config.owner()). Once a config exists its owner can upgrade the code, so the fix is a new quote check the config owner upgrades in, before the config names an ECDSA quote key.

### Checks

- eth_getCode at block 26,590,000: 163 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x0f705f788fe7495f1411e1b9ca7e337a81215042
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xeb0b10682f876d177c7cae82ee8bcb896b2c83b9: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x0f705f788fe7495f1411e1b9ca7e337a81215042: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out an ERC-1271 path: the recovered address is compared only.
- Pooled funds not ruled out for tokens: the payment path takes the payer's own payment, but token holdings were not read.
- The account answers 0xb6c366bf, the getter of the config address, with the zero address at the block: no config is set, so the quote path, withdrawRevenue and upgradeToAndCall revert and no quote key exists to forge.
- The implementation is UUPS: proxiableUUID answers with the implementation slot, and upgradeToAndCall requires the config's owner in the decompiled code, so it cannot be used while the config is zero.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562. Rated LOW: the check guards only the operator's fee income.
- 2026-12-10: checked again and confirmed for issue #961, every check re-run at block 26,590,000.

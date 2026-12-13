---
id: contract-c0dc4ce9-rotate-signer-before-migrating
format: 2
title: Payout notes stop paying if the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  code: bytecode
  code_url: https://etherscan.io/address/0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2841a9258cdf9f222d337a83feb33cbd1e441891'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  has: 6002546001600160a01b03828116911614155b1561052a57604051635cd5d23360e01b
  says: the claim reverts unless the recovered address equals the signer stored in slot 2
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  fn: signer()(address)
  is: '0x044de7fdad188a7b8596598aa34cfc6f946573ad'
  says: the stored signer is 0x044de7fdad188a7b8596598aa34cfc6f946573ad
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  slot: '0x2'
  is: '0x000000000000000000000000044de7fdad188a7b8596598aa34cfc6f946573ad'
  says: slot 2 holds the signer and the paused flag is clear
  for:
  - notes
- id: signer-code
  code: '0x044de7fdad188a7b8596598aa34cfc6f946573ad'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x044de7fdad188a7b8596598aa34cfc6f946573ad'
  is: 0
  says: the signer key has never sent a transaction, so it is presumed live
  for:
  - notes
- id: no-1271
  bytecode: '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: setsigner
  bytecode: '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  has: 5b5f546001600160a01b03163314610695576040516330cd747160e01b815260040160405180910390fd5b600280546001600160a01b0319166001600160a01b038316908117909155
  says: the setter checks that the caller is the owner in slot 0, then writes a new signer into slot 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-fn
  selector: '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  fn: setSigner(address)
  says: the code has setSigner
  for:
  - action
  - evidence-2
- id: owner
  call: '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  fn: owner()(address)
  is: '0x2841a9258cdf9f222d337a83feb33cbd1e441891'
  says: the owner is 0x2841a9258cdf9f222d337a83feb33cbd1e441891
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x2841a9258cdf9f222d337a83feb33cbd1e441891'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-live
  tx: '0x1558c04ff5c1d373ac010e4f72dacba023e5bb7ddc74210b9b636c1184598008'
  to: '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  ok: true
  says: the owner called this contract successfully at block 26,117,738
  for:
  - action
  - evidence-2
- id: withdraw
  bytecode: '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  has: 5b5f546001600160a01b0316331461078e576040516330cd747160e01b815260040160405180910390fd
  says: withdraw starts with an owner-only check
  for:
  - notes
- id: withdraw-fn
  selector: '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  fn: withdraw(address,address,uint256)
  says: the code has withdraw(token, to, amount)
  for:
  - notes
- id: paused
  call: '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  is: 10023299237948
  says: the contract holds about 0.00001 ETH
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b'
  is: 0
  says: the contract holds no DAI, the token whose daily cap the owner set
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c0dc4ce9, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payout contract: a signed note is accepted only when ECDSA recovers the signer in
    slot 2, no ERC-1271 path, all gas; the owner, a live account, can replace it with setSigner and can also pause
    or withdraw directly. A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17). Refuter
    agreed. Candidate on bytecode evidence; whose is open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "0e52645955c61f81a53c69c89513921300996a1bf85c9a81cf5572b57496d338"
- who: "skylenet:T-01a26f54-4708-73fe-9ac0-66ead4223d92, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The note path recovers ECDSA against slot 2 (0x044de7..., no code, nonce 0) and reverts 0x5cd5d233 otherwise; setSigner is owner-only and the live owner can replace the signer, while paused() is false."
  claims: "0e52645955c61f81a53c69c89513921300996a1bf85c9a81cf5572b57496d338"
related: []
---

## What happens

This contract pays ETH or tokens to a recipient against a note signed by one stored signer key, checked with ECDSA only. If that signer's account takes real code, notes stop paying until the owner sets a new signer; an EIP-7702 delegation keeps working. It is not paused and holds almost no ETH.

## Evidence

- The [contract code](https://etherscan.io/address/0xc0dc4ce9f873d2dbc3b4adaf84f31f216e01dd5b#code) recovers the note's signer and rejects it unless it equals the stored signer.
- Only the owner can replace the signer through setSigner, and the [owner sent a transaction](https://etherscan.io/tx/0x1558c04ff5c1d373ac010e4f72dacba023e5bb7ddc74210b9b636c1184598008) to it.

## Reviewer notes

### Mechanism

The function with selector 0x28d4fc1e (args: uint256, address recipient, address[] tokens, uint256[] amounts, uint256 deadline, bytes signature) is non-reentrant, reverts when paused or past the deadline, builds an EIP-712 digest with the note typehash, and recovers a 65-byte low-s signature through the ecrecover precompile with all remaining gas (offset 0x0bc7). At 0x04e9 it reverts with 0x5cd5d233 unless the recovered address is non-zero and equals the address in slot 2 (signer()). It then pays each token the cumulative amount minus what was paid before (mapping slot 3), within a per-token daily cap (slots 4 and 5), by ETH call or ERC-20 transfer. setSigner (0x6c19e783, body at 0x066b) is owner-only (slot 0) and writes the low 160 bits of slot 2. withdraw (0xd9caed12, body at 0x0764) is owner-only and moves any ETH or token out without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a key that is unset or already code: signer() is 0x044de7fdad188a7b8596598aa34cfc6f946573ad, an account with no code and nonce 0 at the block.
- Ruled out: a dead owner: owner() is an account with no code and nonce 9 that called setDailyCap on this contract at block 26,117,738.
- Ruled out: a fixed gas amount: the recovery passes GAS to the precompile, so nothing fails at activation by itself.
- Ruled out: a signature re-checked after others relied on it: a recipient holding an unredeemed note already depends on the owner, who can pause, withdraw every asset, or replace the signer at any time, so the signer migrating adds nothing new; the note also carries a deadline.
- Ruled out: the signed path as the only exit: withdraw lets the owner move ETH and tokens out directly.
- Ruled out: holdings: about 0.00001 ETH; DAI, USDC, USDT and PEPE balances are 0 at the block. Other tokens it may hold were not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

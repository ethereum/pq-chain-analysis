---
id: contract-db2e506d-rotate-signer-before-migrating
format: 2
title: Artifact mints stop if the validator key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the validator moves to real code, and the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb2e506d2863646c0141f77f2ce9f99bbbb6b8ab'
  code: bytecode
  code_url: https://etherscan.io/address/0xdb2e506d2863646c0141f77f2ce9f99bbbb6b8ab#code
  proxy_of: '0xac96e2b815b1fe6d0f73933ab44c130c82d76c63'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7779f54e74fd020f25679d9af568e5ca9eed7901'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new validator key with setValidator before the current validator account moves to real code.
evidence_level: bytecode
checks:
- id: name
  bytecode: '0xac96e2b815b1fe6d0f73933ab44c130c82d76c63'
  has: '0x45746865726e616c456c76657320417274696661637473'
  says: the implementation's metadata text names the collection EthernalElves Artifacts
  for:
  - what
- id: ecr
  bytecode: '0xac96e2b815b1fe6d0f73933ab44c130c82d76c63'
  has: '0x60019060a0016020604051602081039080840390855afa'
  says: a STATICCALL to precompile 0x01 (ecrecover) forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xac96e2b815b1fe6d0f73933ab44c130c82d76c63'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: validator
  storage: '0xdb2e506d2863646c0141f77f2ce9f99bbbb6b8ab'
  slot: 1
  is: '0x00000000000000000000000179d71651a4fe104dc1f4e00440908c925df72ab2'
  says: slot 1 holds the initialized flag and validator 0x79d71651...
  for:
  - what
- id: mint-ok
  call: '0xdb2e506d2863646c0141f77f2ce9f99bbbb6b8ab'
  data: '0x08dc9f42000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004173c602030485145d444eb93e7060219158280e6d1785dc6882c87b594b5ca6ae38f2c6f43281174cb6d88e53106d45b57d8b4e7489885b252544219e05d21a101c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  override:
    '0xdb2e506d2863646c0141f77f2ce9f99bbbb6b8ab':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000001f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: 'with slot 1 set to a test key, a mint signed by that key succeeds: the signer is matched with slot 1 and
    minting is open'
  for:
  - evidence-1
  - justification
  - what
- id: mint-bad
  call: '0xdb2e506d2863646c0141f77f2ce9f99bbbb6b8ab'
  data: '0x08dc9f42000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004173c602030485145d444eb93e7060219158280e6d1785dc6882c87b594b5ca6ae38f2c6f43281174cb6d88e53106d45b57d8b4e7489885b252544219e05d21a101c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: incorrect signature
  says: the same mint, signed by a key other than the stored validator, is refused
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  call: '0xdb2e506d2863646c0141f77f2ce9f99bbbb6b8ab'
  data: '0x1327d3d80000000000000000000000000000000000000000000000000000000000000abc'
  from: '0xe7af77629e7eced41c7b7490ca9c4788f7c385e5'
  is: 0x
  says: setValidator succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0xdb2e506d2863646c0141f77f2ce9f99bbbb6b8ab'
  data: '0x1327d3d80000000000000000000000000000000000000000000000000000000000000abc'
  from: '0x0000000000000000000000000000000000001234'
  reverts: true
  says: setValidator reverts for any other caller
  for:
  - evidence-2
- id: owner
  call: '0xdb2e506d2863646c0141f77f2ce9f99bbbb6b8ab'
  fn: owner()(address)
  is: '0xe7af77629e7eced41c7b7490ca9c4788f7c385e5'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xe7af77629e7eced41c7b7490ca9c4788f7c385e5'
  is: 748
  says: the owner has sent 748 transactions
  for:
  - evidence-2
- id: owner-live
  nonce: '0xe7af77629e7eced41c7b7490ca9c4788f7c385e5'
  is: 745
  at: 20000000
  says: the owner sent transactions after block 20,000,000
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
- who: r-db2e506d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EthernalElves artifacts minter proxy: mints only when ECDSA recovers the validator in slot 1,
    no ERC-1271; the live owner can setValidator first. Judged from bytecode with a simulated mint. Key-rotation
    notice: INFORMATIONAL (PQ-17), from LOW. Refuter agreed. Candidate: whose and key holder open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "49de73037917c9f5d01be9f7c5f68f34b65e224606a8b3ddbe82a07f1cf78dfc"
related: []
---

## What happens

This EthernalElves Artifacts collection mints tokens to a caller who brings a signature from its validator key, checked with ECDSA. If the validator's account moves to real code, mints stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [Its code](https://etherscan.io/address/0xac96e2b815b1fe6d0f73933ab44c130c82d76c63#code) recovers the mint signature with ecrecover and requires the validator key stored at the proxy; it has no ERC-1271 path.
- The [owner](https://etherscan.io/address/0xe7af77629e7eced41c7b7490ca9c4788f7c385e5), an account that has sent 748 transactions, can replace the validator with setValidator.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0xac96e2b8, a non-payable ERC-1155 (EthernalElves Artifacts). Mint selector 0x08dc9f42 (amount, nonce, signature) requires caller == tx.origin, rejects a signature already used, builds the message with encodeTokenForSignature(amount, caller, nonce), then calls the ecrecover precompile with all remaining gas and compares the result with the address in proxy storage slot 1 (validator 0x79d7..., beside the initialized flag); otherwise it reverts 'incorrect signature'. A simulated call at the block with slot 1 replaced by a test key and that key's signature succeeds; the same calldata without the replacement reverts. setValidator (0x1327d3d8) writes slot 1 and succeeds only from owner() 0xe7af..., an account with no code that has sent 748 transactions (745 at block 20,000,000).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: the code has one STATICCALL, to the ecrecover precompile, and no isValidSignature selector 0x1626ba7e.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so nothing fails at activation with nobody migrating.
- Ruled out: a voucher another party paid for: every function is non-payable (the code reverts on any value at entry), so a minter gives nothing up against the signature; this is a notice, not a rechecked signature.
- Ruled out: the key unset or already code: slot 1 holds 0x79d71651a4fe104dc1f4e00440908c925df72ab2, with no code and nonce 0 (a key that has never sent a transaction is presumed live).
- Ruled out: the implementation 0xac96e2b8 alone: uninitialized and settled separately as not affected; this proxy has its own owner and validator.
- Ruled out: ownership transfer: no transferOwnership selector 0xf2fde38b in the code; the proxy admin 0x7779f54e (owned by the same owner) can upgrade.

### Questions

- Whose value is at stake: the contract holds no ETH and mints its own collectible tokens to callers; no check here shows who relies on those tokens, so whose stays empty.
- Who holds the validator key 0x79d71651 (the team or a game service): no check here shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

---
id: contract-36d0dff9-signed-shortcut-lost
format: 2
title: Mock USDC permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit needs the holder's ECDSA signature; a holder with real code can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36d0dff9b1c119b9489947bf12306c689d3fc3b2'
  code: bytecode
  code_url: https://etherscan.io/address/0x36d0dff9b1c119b9489947bf12306c689d3fc3b2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve spenders by a direct approve call, not a permit signature, once their accounts take
  real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x36d0dff9b1c119b9489947bf12306c689d3fc3b2'
  is: contract
  bytes: 3310
  says: the address holds 3,310 bytes of contract code
  for:
  - notes
- id: name
  call: '0x36d0dff9b1c119b9489947bf12306c689d3fc3b2'
  fn: name()(string)
  is: Mock USDC
  says: the token names itself Mock USDC
  for:
  - what
- id: permit-sel
  selector: '0x36d0dff9b1c119b9489947bf12306c689d3fc3b2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: ecrec
  bytecode: '0x36d0dff9b1c119b9489947bf12306c689d3fc3b2'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: good-permit
  call: '0x36d0dff9b1c119b9489947bf12306c689d3fc3b2'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cf41b54da44788604e7c82fc8bd101eb6da06b1354bc386aa68ce9fcad718221c706f522e76dc56164603d773516abffe292f9340f00950225fb7abfb3caaf0e6'
  is: 0x
  says: a permit signed by the owner's own ECDSA key passes at the block
  for:
  - what
- id: bad-permit
  call: '0x36d0dff9b1c119b9489947bf12306c689d3fc3b2'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cf41b54da44788604e7c82fc8bd101eb6da06b1354bc386aa68ce9fcad718221c706f522e76dc56164603d773516abffe292f9340f00950225fb7abfb3caaf0e6'
  reverts_with: '0x4b800e46'
  says: 'the same signature for another owner reverts with ERC2612InvalidSigner: the recovered key must be the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x36d0dff9b1c119b9489947bf12306c689d3fc3b2'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271 isValidSignature
  for:
  - justification
  - what
- id: approve
  call: '0x36d0dff9b1c119b9489947bf12306c689d3fc3b2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: approve sets an allowance by a direct call from the holder, with no signature
  for:
  - action
  - justification
  - what
- id: used-tx
  tx: '0x4bd0b5f7e041bb6029872c04cee3ade40814498451dc4808d0bca898428e9651'
  to: '0x602b243a637f192ee32d4bd50105bcffd7473ddb'
  ok: true
  says: a transaction sent to another contract, not by the holder, succeeded in February 2026
  for:
  - evidence-2
  - what
- id: used-log
  logs: '0x36d0dff9b1c119b9489947bf12306c689d3fc3b2'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 24371675
  to: 24371675
  topics:
  - '0x000000000000000000000000bd4030dffd8f4742267f0e7b279ca5648c46ae5e'
  has: 602b243a637f192ee32d4bd50105bcffd7473ddb
  says: the token logged an Approval from holder 0xbd40…ae5e to that contract, which the holder did not call
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-36d0dff9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "9fc8bd5e4a2b4d691bb082f13471416d7d16f60675cb649be2e0c4992038fbd7"
related: []
---

## What happens

Mock USDC lets a holder approve a spender by signed permit or by a direct approve call. Permit accepts only an ECDSA signature by the holder's key and never asks the account. It is live and was used in February 2026. Holders whose accounts take real code lose permit; an EIP-7702 delegation keeps it.

## Evidence

- The [code](https://etherscan.io/address/0x36d0dff9b1c119b9489947bf12306c689d3fc3b2#code) calls the ecrecover precompile and rejects a permit whose recovered signer is not the named holder.
- [A permit](https://etherscan.io/tx/0x4bd0b5f7e041bb6029872c04cee3ade40814498451dc4808d0bca898428e9651) set an allowance for a holder in a transaction another account sent.

## Reviewer notes

### Mechanism

Unverified bytecode (3,310 bytes). permit(address,address,uint256,uint256,uint8,bytes32,bytes32) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL), and reverts with ERC2612InvalidSigner(recovered, owner) (0x4b800e46) when the recovered address is not the owner argument; otherwise it sets the allowance and emits Approval. A simulated permit signed by the owner's own key succeeds at the pinned block, and the same signature with another owner reverts with that error. There is no isValidSignature selector, so an owner with real code is never asked. approve(address,uint256) sets the caller's allowance directly with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so EIP-8151's higher price breaks nothing by itself.
- Ruled out: a dormant or closed path: a fresh permit signed by the owner's key passes at the pinned block.
- Ruled out: a proxy: the code at the address is the token itself (3,310 bytes, matching the dossier's code hash), with no delegate call.
- Ruled out: the transaction in the last 90 days (block 26,215,445) is a plain Transfer, not a permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

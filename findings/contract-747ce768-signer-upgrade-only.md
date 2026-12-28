---
id: contract-747ce768-signer-upgrade-only
format: 2
title: Deposits stop if their quote signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the order and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x747ce76883a518b3ea28513b4031c40954f16cbb'
  code: bytecode
  code_url: https://etherscan.io/address/0x747ce76883a518b3ea28513b4031c40954f16cbb#code
  proxy_of: '0xe8e13e1fe51fa62f8b86ecf2ebf65fd8722c3959'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9e7551d0d43cb33a6b42f766a66f029e650e1d42'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or upgrade the contract to a new signer before it moves.
evidence_level: bytecode
checks:
- id: sig-path
  bytecode: '0xe8e13e1fe51fa62f8b86ecf2ebf65fd8722c3959'
  has: 5b8585611a36565b505060038301549091506001600160a01b0380831691161461099b5760405163f3fb463d60e01b815260040160405180910390fd5b
  says: after the signature recovery, the recovered address is compared with the word at storage base plus 3 and
    the call reverts if they differ
  for:
  - evidence-1
  - justification
  - what
  - action
- id: ecrecover
  bytecode: '0xe8e13e1fe51fa62f8b86ecf2ebf65fd8722c3959'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the recovery is a static call to precompile 1 (ecrecover) that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: base-load
  bytecode: '0xe8e13e1fe51fa62f8b86ecf2ebf65fd8722c3959'
  has: 5f5160206125925f395f51
  says: the storage base is loaded from a constant in the code
  for:
  - evidence-1
- id: base-const
  bytecode: '0xe8e13e1fe51fa62f8b86ecf2ebf65fd8722c3959'
  has: 45d105d03cf7787a6971ec0032802c45a9106c30361d63189c6cc50604e30a00
  says: the storage base constant is 0x45d105d0...e30a00
  for:
  - notes
- id: signer-getter
  bytecode: '0xe8e13e1fe51fa62f8b86ecf2ebf65fd8722c3959'
  has: 7f45d105d03cf7787a6971ec0032802c45a9106c30361d63189c6cc50604e30a0354
  says: getter 0xf413bdb3 reads the word at storage base plus 3
  for:
  - notes
- id: signer-call
  call: '0x747ce76883a518b3ea28513b4031c40954f16cbb'
  data: '0xf413bdb3'
  is: '0x00000000000000000000000057493f666ea79c2738808a7fea5ea7d78c10f01b'
  says: the stored signer is 0x57493f666ea79c2738808a7fea5ea7d78c10f01b
  for:
  - evidence-2
  - what
- id: signer-slot
  storage: '0x747ce76883a518b3ea28513b4031c40954f16cbb'
  slot: '0x45d105d03cf7787a6971ec0032802c45a9106c30361d63189c6cc50604e30a03'
  is: '0x00000000000000000000000057493f666ea79c2738808a7fea5ea7d78c10f01b'
  says: the word at storage base plus 3 is the signer
  for:
  - what
- id: signer-code
  code: '0x57493f666ea79c2738808a7fea5ea7d78c10f01b'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x57493f666ea79c2738808a7fea5ea7d78c10f01b'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-2
- id: pull-call
  bytecode: '0xe8e13e1fe51fa62f8b86ecf2ebf65fd8722c3959'
  has: 610c173330610bfc60608b0160408c01612491565b6001600160a01b0386169291906001600160801b0316611a7d565b
  says: the signed function calls the token helper with the caller and this contract after the signature check
  for:
  - what
- id: pull-transferfrom
  bytecode: '0xe8e13e1fe51fa62f8b86ecf2ebf65fd8722c3959'
  has: 6040516323b872dd60e01b5f818152600160
  says: the token helper encodes a transferFrom call
  for:
  - what
- id: init-closed
  call: '0x747ce76883a518b3ea28513b4031c40954f16cbb'
  data: '0xfb6bf74c0000000000000000000000000000000000000000000000000000000000007595000000000000000000000000b03c2914349fe3c337dc23f31742d476dad3028900000000000000000000000057493f666ea79c2738808a7fea5ea7d78c10f01b0000000000000000000000009e7551d0d43cb33a6b42f766a66f029e650e1d42'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xf92ee8a9'
  says: the initializer reverts with InvalidInitialization, so the signer word cannot be set again
  for:
  - evidence-3
  - justification
  - what
- id: upgrade-owner
  bytecode: '0xe8e13e1fe51fa62f8b86ecf2ebf65fd8722c3959'
  has: 5b3361177d61107f565b6001600160a01b0316146106b25760405163118cda
  says: the owner check reverts for any caller other than the stored owner
  for:
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x747ce76883a518b3ea28513b4031c40954f16cbb'
  fn: owner()(address)
  is: '0x9e7551d0d43cb33a6b42f766a66f029e650e1d42'
  says: the owner is 0x9e7551d0d43cb33a6b42f766a66f029e650e1d42
  for:
  - evidence-3
- id: owner-code
  code: '0x9e7551d0d43cb33a6b42f766a66f029e650e1d42'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
- id: upgrade-sel
  selector: '0xe8e13e1fe51fa62f8b86ecf2ebf65fd8722c3959'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation answers upgradeToAndCall
  for:
  - evidence-3
  - what
  - action
- id: "who-sends"
  call: "0x747ce76883a518b3ea28513b4031c40954f16cbb"
  data: "0x6919dbfa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x3e3fec28"
  says: "an account with no role gets as far as the order's own checks: any account can place an order"
  for:
  - what
  - justification
  - notes
- id: deposits
  logs: '0x747ce76883a518b3ea28513b4031c40954f16cbb'
  topic: '0x588aa9ab32c123bcfe6e80492a2c5ef2209195b308522969c02020a8871bbddc'
  from: 26417437
  to: 26438999
  count: 0
  says: no deposit event was emitted since deployment
  for:
  - what
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x747ce76883a518b3ea28513b4031c40954f16cbb'
  is: '0'
  says: the proxy holds no ETH at the block
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-747ce768, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty, but the owner (live EOA) can upgrade the contract to replace the signer;
    the card should say so'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Deposits stop if their quote signer moves its account to real code. A function of this contract pulls
    tokens from its caller only if the call carries a signature from one stored signer key, recovered with ECDSA.
    If that signer''s account moves to real code, the function reverts for everyone until the owner upgrades the
    contract; an EIP-7702 delegation keeps working. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter
    disagree, objections kept as the reader''s notes, none a failing part: action: left empty, but the owner (live
    EOA) can upgrade the contract to replace the signer; the card should say so.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0x6919dbfa recovers ecrecover and compares to stored signer 0x57493f66 (base+3), initializer closed; owner can upgradeToAndCall; signer no code, no deposits; buyers lose, unfixed third-party"
  claims: "cbc1044bd8da785989d0badf107a1fc027c01a483eb4a83d2cf4e7dcc09cb3e6"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0x6919dbfa recovers ecrecover and compares to stored signer 0x57493f66 (base+3), initializer closed; owner can upgradeToAndCall; signer no code, no deposits; buyers lose, unfixed third-party"
  claims: "94e481a848d45f94287b8cc4292b4dadb8586fe345172564a55e7c57476dc01d"
related: []
---

## What happens

This contract takes an order, and the caller's tokens, only on an ECDSA signature from one stored signer key. If that account takes real code, orders stop until the owner upgrades and buyers can't make it vouch.

## Evidence

- [The signed function](https://etherscan.io/address/0xe8e13e1fe51fa62f8b86ecf2ebf65fd8722c3959#code) recovers the signer with ECDSA and compares it with one stored address.
- [The stored signer](https://etherscan.io/address/0x57493f666ea79c2738808a7fea5ea7d78c10f01b) is an account with no code that has never sent a transaction.
- [The owner](https://etherscan.io/address/0x9e7551d0d43cb33a6b42f766a66f029e650e1d42) can upgrade the contract, and a second initialization is refused.

## Reviewer notes

### Mechanism

The proxy runs an unverified UUPS implementation. Its function that pulls the caller's tokens (selector 0x6919dbfa) rejects an unexpired, new order id, recovers a signature over a hash that includes the caller, and compares the recovered address with the word at storage base + 3, which getter 0xf413bdb3 returns. Only the initializer writes that word; the initializer is closed (Initializable version 1), and the owner-only upgradeToAndCall is the way to replace the key. The recovery gives the precompile all remaining gas and has no ERC-1271 branch. Amended text: buyers need the key's signature and lose the order when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or another path for a signer with code: the only STATICCALL to a precompile is the ecrecover at 0x1d0a; no EXTCODESIZE branch sits on the signature path.
- Ruled out: A fixed gas amount: the recovery forwards GAS, so no fixed-gas issue.
- Ruled out: A function that replaces the key: of all SSTOREs in the implementation, only the initializer writes the signer word; setter 0x2d88af4a (owner-only) writes the word at base + 4, which only the pause/unpause gate reads (my reading of the disassembly).
- Ruled out: A direct, unsigned way to create the order: the only function that writes a new order (status 1) is the signed one.
- Ruled out: Sender-gas notice: no gas amount is fixed anywhere on the path, so no separate rated issue.
- Ruled out: Unused address: the proxy holds no ETH at the block (eth) and emitted no deposit event since deployment (deposits), so no token was taken in; its only call in the last 90 days is its own deployment on 2026-11-15 (dossier: use.calls_in_90_days 1; the deployment's Initialized log is checked).
- Who holds the signer key 0x5749...f01b is not shown on chain; the action does not depend on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.

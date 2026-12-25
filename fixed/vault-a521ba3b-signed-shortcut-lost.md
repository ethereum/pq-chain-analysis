---
id: vault-a521ba3b-signed-shortcut-lost
format: 2
title: Vault owner whose account takes real code loses user operations
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa521ba3bfa3e629ef1d983e230e6dae47e511801'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0xf45e0fd68b440eb8574504379bff3db67e53db37#code
  proxy_of: '0xf45e0fd68b440eb8574504379bff3db67e53db37'
  copies: 115
  family: 5cf12370be5316bf9cfd6b21ea225cd7
  upgradeable: 'yes'
  admin: '0x4664560508435c4b00248abdbf2e2682985b26fd'
value:
  usd: 180
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the account directly once the owner takes real code, or send its signed operations from a wallet that vouches.
evidence_level: source
checks:
- id: recover
  source: '0xf45e0fd68b440eb8574504379bff3db67e53db37'
  file: contracts/Vault.sol
  line: 105
  has: if (owner != hash.recover(userOp.signature))
  says: the user operation's signer is recovered with ECDSA and compared with the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec-direct
  source: '0xf45e0fd68b440eb8574504379bff3db67e53db37'
  file: contracts/Vault.sol
  line: 94
  has: if(msg.sender == address(entryPoint()) || msg.sender == owner){
  says: execute accepts a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xf45e0fd68b440eb8574504379bff3db67e53db37'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: owner
  call: '0xa521ba3bfa3e629ef1d983e230e6dae47e511801'
  fn: owner()(address)
  is: '0x4664560508435c4b00248abDBf2e2682985B26FD'
  says: the vault's owner at the block
  for:
  - what
  - whose
- id: owner-ok
  code: '0x4664560508435c4b00248abdbf2e2682985b26fd'
  is: delegation
  says: the owner holds an EIP-7702 delegation at the block, so it still recovers and can send transactions
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-code
  code: '0x4664560508435c4b00248abdbf2e2682985b26fd'
  is: delegation
  says: the owner's account has no real code at the block
  for:
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0xa521ba3bfa3e629ef1d983e230e6dae47e511801'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "the account trusts EntryPoint v0.6"
  for: [what]
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a521ba3b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault (verified): user operations recover the stored owner''s ECDSA key, with no ERC-1271 path.
    execute and executeBatch give the owner the same direct call, under the same module check on target, value and
    data (Vault.sol lines 76 and 94). Re-rated LOW -> INFORMATIONAL PQ-19. The owner is an EIP-7702 account today,
    so its signature still recovers. No upgrade fix: the validator rejects the owner for an upgrade ("invalid module").
    Holds 0.1 ETH, the owner''s. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature compares hash.recover with owner (Vault.sol:105); execute also accepts the owner directly (Vault.sol:94); no 1271; owner is a 7702 delegation at the block"
  claims: "c8c5cc182b81b0de13b95976df1ded169a7bb9183ee15a2dddcdfac0ec25418c"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "aa17caa70b139d6a603fb8503c4117527be084ce8232495752d933147c93a697"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "cf87acc9b5780d717f6fcebabf27f8fbf411fb2f5a1e0f5659a0da607638e42c"
related: []
---

## What happens

This Vault account runs a user operation only when its owner's ECDSA signature recovers to the owner; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf45e0fd68b440eb8574504379bff3db67e53db37#code) recovers the user operation's signer with ECDSA and compares it with the stored owner.
- [execute](https://etherscan.io/address/0xf45e0fd68b440eb8574504379bff3db67e53db37#code) accepts a direct call from the owner as well as from the EntryPoint.

## Reviewer notes

### Mechanism

The proxy delegates to the Vault implementation 0xf45e0fd6. validateUserOp (BaseAccount) is callable by the EntryPoint only and calls _validateSignature (Vault.sol, lines 102-108), which recovers userOp.signature over the eth-signed userOpHash and returns SIG_VALIDATION_FAILED unless it equals the stored owner. execute and executeBatch (lines 62-79) call _requireFromEntryPointOrOwner (lines 93-99), so the owner can run the same calls with a direct transaction. The owner has no setter; it is written once in initialize. Under EIP-8151 an owner with real code recovers nothing, so user operations fail; the direct path stays. The owner holds an EIP-7702 delegation at the block, which still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 115 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation's code holds no isValidSignature selector.
- Ruled out: a vault not in use: the address holds 0.1 ETH and its owner is set; it made two recoveries at block 18,983,852-18,983,879 (dossier lead), none in the last 90 days.
- Ruled out: the 114 other copies of this code: each has its own owner and state, and is not covered by this card.
- Ruled out: an owner upgrade as the fix: upgradeTo first asks the validator 0xa5Db2700E2CC1E007d9F50261ecb04339d712E3A about msg.sender, and validVaultModule(owner, 0, upgradeTo selector) called from this vault at block 26,438,999 reverts with 'invalid module', so the card offers no upgrade.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.

---
id: vault-786d78b3-signed-shortcut-lost
format: 2
title: Vault user operations stop for an owner whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x786d78b35d5e35bbd7fa750272537dfff15eb4fe'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0xf45e0fd68b440eb8574504379bff3db67e53db37#code
  proxy_of: '0xf45e0fd68b440eb8574504379bff3db67e53db37'
  copies: 114
  family: 5cf12370be5316bf9cfd6b21ea225cd7
  upgradeable: 'yes'
  admin: '0xe738003b9596487e07d63daae04db8aa77380f77'
value:
  usd: 391
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the account directly once the owner takes real code, or send its signed operations from a wallet that vouches.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf45e0fd68b440eb8574504379bff3db67e53db37'
  file: contracts/Vault.sol
  line: 105
  has: if (owner != hash.recover(userOp.signature))
  says: a user operation passes only if the ECDSA signer is the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xf45e0fd68b440eb8574504379bff3db67e53db37'
  file: contracts/Vault.sol
  lines:
  - 93
  - 95
  has: if(msg.sender == address(entryPoint()) || msg.sender == owner){
  says: the owner calling directly is treated like the EntryPoint
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec
  source: '0xf45e0fd68b440eb8574504379bff3db67e53db37'
  file: contracts/Vault.sol
  lines:
  - 62
  - 66
  has: _requireFromEntryPointOrOwner(dest,value,func);
  says: execute runs the call after the EntryPoint-or-owner check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x786d78b35d5e35bbd7fa750272537dfff15eb4fe'
  fn: owner()(address)
  is: '0xe738003b9596487e07d63daae04db8aa77380f77'
  says: the vault's owner at the block
  for:
  - what
  - whose
- id: ownereoa
  code: '0xe738003b9596487e07d63daae04db8aa77380f77'
  is: empty
  says: the owner is a plain key account today
  for:
  - whose
- id: steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x786d78b35d5e35bbd7fa750272537dfff15eb4fe'
  is: '217793090762064212'
  says: the vault holds about 0.22 stETH
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x786d78b35d5e35bbd7fa750272537dfff15eb4fe'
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
- who: r-786d78b3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Vault (verified ERC-4337 account): user operations need an ECDSA signature by the stored owner (Vault.sol
    line 105); both paths also ask an outside validator to approve each call; the owner can call execute and executeBatch
    directly for the same act. Moved signer-upgrade-only LOW -> signed-shortcut-lost INFORMATIONAL PQ-19. Holds
    about 0.22 stETH; no call in 90 days but never retired. 113 other copies of the code are not covered by this
    card. Refuter agreed; no correction by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature needs ECDSA signer == owner (Vault.sol:105) while execute admits the owner's direct call (62-66, 93-95): PQ-19; owner has no code"
  claims: "20a25c56bf51676a2b100bb069b9e8247c2aaf34cc8a8e5a4999082acf6df3ec"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "8b98273dcb12cf70da07f94335ad7b759f2aa46ae95915971baaee5fa4acd75a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "9f1d2017a0c5eb7dc35f48f0b2352df236a7ab311c50eea09c02dd718e4accd3"
related: []
---

## What happens

This smart-account vault runs user operations only when its owner signs them with ECDSA; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xf45e0fd68b440eb8574504379bff3db67e53db37#code) accepts a user operation only if the ECDSA signer is the stored owner.
- [execute](https://etherscan.io/address/0xf45e0fd68b440eb8574504379bff3db67e53db37#code) also runs when the owner calls it directly.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to the Vault implementation. EntryPoint 0x5FF137D4 calls validateUserOp, which runs _validateSignature: it recovers the signer of the user operation hash with ECDSA and returns SIG_VALIDATION_FAILED unless it equals the stored owner (Vault.sol line 105). execute and executeBatch pass _requireFromEntryPointOrOwner, which treats the EntryPoint and the owner as the same caller and in both cases asks the external module validator about the destination (lines 93-95). So the owner keeps the same act by a direct call, which compares msg.sender and is not touched by EIP-8151. The owner is set at initialize; at the block it is an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 114 addresses run this code.
- Ruled out: signer-upgrade-only (the old row): the owner is not only reachable by signature; a direct call from the owner does the same act, so this is a lost shortcut, not a lost key.
- Ruled out: an ERC-1271 path for an owner with code: _validateSignature has none (line 105).
- Ruled out: use: no transaction called this address in the last 90 days, but it is not retired and holds stETH, so it is in use; 113 other addresses run the same code and are not covered by this card.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.

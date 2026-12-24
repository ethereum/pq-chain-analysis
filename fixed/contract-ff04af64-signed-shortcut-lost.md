---
id: contract-ff04af64-signed-shortcut-lost
format: 2
title: Wallet owner whose account takes real code loses signed operations
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff04af64385973bc3697fa17949a0b2a9b437fc9'
  code: bytecode
  code_url: https://etherscan.io/address/0xff04af64385973bc3697fa17949a0b2a9b437fc9#code
  proxy_of: '0x4802779e9ef5543a8d976e83d0a3f7c5ee09f480'
  copies: 626
  family: f6630b11cdec712355dfcd9b5a7f5ea0
  upgradeable: 'yes'
  admin: '0xd6150f8b9e586fbc36f498ff9a1d50525e406fa8'
value:
  usd: 9
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the account directly once the owner takes real code, or send its signed operations from a wallet that vouches.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x4802779e9ef5543a8d976e83d0a3f7c5ee09f480'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-compare
  bytecode: '0x4802779e9ef5543a8d976e83d0a3f7c5ee09f480'
  has: 6000546001600160a01b03908116911614610cd8
  says: the recovered address is compared with the owner held in storage slot 0
  for:
  - evidence-1
  - justification
  - what
- id: direct-owner
  bytecode: '0x4802779e9ef5543a8d976e83d0a3f7c5ee09f480'
  has: 6000546001600160a01b03163314
  says: execute lets a caller through when it is the owner in storage slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x4802779e9ef5543a8d976e83d0a3f7c5ee09f480'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4802779e9ef5543a8d976e83d0a3f7c5ee09f480'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: validate-fn
  selector: '0x4802779e9ef5543a8d976e83d0a3f7c5ee09f480'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the code has the ERC-4337 validateUserOp
  for:
  - what
- id: execute-fn
  selector: '0x4802779e9ef5543a8d976e83d0a3f7c5ee09f480'
  fn: execute(address,uint256,bytes)
  says: the code has execute
  for:
  - action
  - evidence-2
  - justification
  - what
- id: entrypoint
  call: '0xff04af64385973bc3697fa17949a0b2a9b437fc9'
  fn: entryPoint()(address)
  is: '0x27599B8A615ec199C3d41938F7Ee4F6B7E6c71a6'
  says: the wallet's entry point
  for:
  - what
- id: owner
  call: '0xff04af64385973bc3697fa17949a0b2a9b437fc9'
  fn: owner()(address)
  is: '0xd6150F8b9E586FBc36F498FF9A1D50525E406fA8'
  says: the wallet's owner at the block
  for:
  - action
  - what
  - whose
- id: owner-code
  code: '0xd6150f8b9e586fbc36f498ff9a1d50525e406fa8'
  is: empty
  says: the owner has no code at the block, so its signatures count today
  for:
  - whose
- id: owner-nonce
  nonce: '0xd6150f8b9e586fbc36f498ff9a1d50525e406fa8'
  min: 2430
  says: the owner is a live account
  for:
  - notes
- id: initialized
  storage: '0xff04af64385973bc3697fa17949a0b2a9b437fc9'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet was initialized, so initialize cannot set another owner
  for:
  - notes
- id: no-transfer
  selector: '0x4802779e9ef5543a8d976e83d0a3f7c5ee09f480'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xff04af64385973bc3697fa17949a0b2a9b437fc9'
  is: '4766960000000000'
  says: the wallet holds about 0.0048 ETH
  for:
  - whose
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x27599b8a615ec199c3d41938f7ee4f6b7e6c71a6'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "the account's entry point 0x27599b8a... runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ff04af64, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An unverified ERC-4337 wallet proxy (implementation 0x4802779e, whose own row was removed as code
    never used alone): validateUserOp compares the ECDSA-recovered signer only with the owner in slot 0, with no
    ERC-1271 path; execute also admits a direct call from the owner. Moved from signer-upgrade-only (HIGH) to signed-shortcut-lost,
    INFORMATIONAL, PQ-19: an owner that moves to real code loses signed operations but keeps the direct path. A
    candidate on bytecode. The refuter agreed with every part.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ECDSA recovery compared with the slot-0 owner, no ERC-1271, and execute open to the owner directly; owner is a live codeless account at the block"
  claims: "6799a001f624a2beeca1386ec9e98cc6f06500e8d55a095585d84a3496503e7b"
- who: "skylenet:T-01a25ad7-9948-701d-aed5-6bc66b39c13b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned reads and runtime control flow show ECDSA-only owner validation, surviving direct owner execution, and owner-or-self upgrades; no duplicate is listed."
  claims: "7071f01a4fd8d4c835f24159d77613d930e991bc73d1a992b8c83bf2ea758306"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "3a73f9558e7102da995f6f4b4910d638bc977e905c661d21830133e00919ac4c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "60f36f80593d103ee05f749762d30212940e7487f36967d13d6941f91e771727"
related: []
---

## What happens

This wallet runs an operation sent through its entry point when the signature recovers, by ECDSA, to its stored owner; a direct execute call from the owner also works. If the owner's account takes real code, it can send its own operation to the entry point: its wallet runs first and vouches.

## Evidence

- [Validation](https://etherscan.io/address/0x4802779e9ef5543a8d976e83d0a3f7c5ee09f480#code) recovers the signer with ECDSA and compares it with the stored owner; no ERC-1271 path.
- [execute](https://etherscan.io/address/0x4802779e9ef5543a8d976e83d0a3f7c5ee09f480#code) also accepts a direct call whose sender is the owner.

## Reviewer notes

### Mechanism

The proxy (EIP-1967) runs unverified code. validateUserOp (0x3a871cdd), callable only by the entry point 0x2759...71a6, hashes the operation, recovers the signer through the ecrecover precompile (all remaining gas forwarded, OpenZeppelin tryRecover shape with the s upper-bound check) and compares the result with the owner in storage slot 0; a mismatch returns 1 (signature failed). The owner is written only by initialize (OpenZeppelin v5 initializer, already run: its slot holds 1); there is no transferOwnership. execute (0xb61d27f6) accepts a caller that is the entry point, the owner in slot 0, an operator approved by the operator manager in slot 1 (isOperator), or an address in a maintainer map. upgradeToAndCall accepts either the owner or the account itself (authorization at 0x0dda-0x0df6). So an owner whose account takes real code loses the signed entry-point path but keeps direct execution and upgrade calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 626 addresses run this code.
- Ruled out: signer-upgrade-only (the row's old issue): the owner key has no setter other than an upgrade, but the owner can still act by a direct execute call, so the code shows a lost signed shortcut, not a locked wallet.
- Ruled out: an unused implementation: this address is an initialized proxy with its own owner (slot 0) and initializer slot set to 1; it holds 0.0048 ETH and had no calls in the 90 days before the block.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: a key that is unset or already a contract: the owner 0xd6150f...6fa8 has no code and has sent at least 2,430 transactions.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL), so nothing fails under the change with nobody migrating.
- Ruled out: the 625 other copies of this code have their own owners and state; this card covers this address only.
- Covered by the amended text: the signer can be its own bundler: the account's entry point 0x27599b8a... takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.

---
id: yieldstervaultproxy-c5a0d52e-signed-shortcut-lost
format: 2
title: Safe-based vault owners moving to real code lose their ECDSA signature
status: candidate
severity: INFORMATIONAL
justification: An owner with real code loses only its ECDSA signature; on-chain approval and contract signatures
  still count.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5a0d52edf2dc3df76ed5d2848088270fcf6e2a4'
  name: YieldsterVaultProxy
  code: verified
  code_url: https://etherscan.io/address/0xc5a0d52edf2dc3df76ed5d2848088270fcf6e2a4#code
  copies: 1
  admin: '0xde599b4a8558f44435fdf39321888011081399b0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have an owner moving to real code approve with approveHash, send the transaction, or answer legacy isValidSignature(bytes,bytes).
evidence_level: bytecode
checks:
- id: singleton
  storage: '0xc5a0d52edf2dc3df76ed5d2848088270fcf6e2a4'
  slot: '0x0'
  is: '0x0000000000000000000000005be481e3858454ddfd8e45702b52c90559cc75fd'
  says: the proxy runs the code at 0x5be481e3
  for:
  - what
- id: version
  call: '0xc5a0d52edf2dc3df76ed5d2848088270fcf6e2a4'
  fn: VERSION()(string)
  is: 1.4.1
  says: the code reports Safe version 1.4.1
  for:
  - what
- id: threshold
  call: '0xc5a0d52edf2dc3df76ed5d2848088270fcf6e2a4'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owners must approve
  for:
  - what
- id: owners
  call: '0xc5a0d52edf2dc3df76ed5d2848088270fcf6e2a4'
  fn: getOwners()(address[])
  is:
  - '0xa9b599f19ea480b2edb33121bb46af1605dbda0e'
  - '0xd5f051bf790323aa49096293252f3efe5a81ac78'
  says: two owners hold the Safe
  for:
  - what
- id: exec
  selector: '0x5be481e3858454ddfd8e45702b52c90559cc75fd'
  fn: execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)
  says: the code has Safe's execTransaction
  for:
  - what
- id: ecrec
  bytecode: '0x5be481e3858454ddfd8e45702b52c90559cc75fd'
  has: 5b60018a85858560405160008152602001604052604051610ae39493929190612cc2565b6020604051602081039080840390855afa
  says: a signature branch calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: approved
  bytecode: '0x5be481e3858454ddfd8e45702b52c90559cc75fd'
  has: 336001600160a01b03841614806109d157506001600160a01b03851660009081526008602090815260408083208d845290915290205415155b610a055760405162461bcd60e51b81526020600482015260056024820152644753303235
  says: a v=1 signature counts when the owner is the caller or has approved the hash (approvedHashes, slot 8), else
    GS025
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approvehash
  bytecode: '0x5be481e3858454ddfd8e45702b52c90559cc75fd'
  has: 5b336000908152600260205260409020546001600160a01b03166113bb5760405162461bcd60e51b81526020600482015260056024820152640475330333
  says: approveHash requires the caller to be an owner
  for:
  - action
  - justification
  - what
- id: approvestore
  bytecode: '0x5be481e3858454ddfd8e45702b52c90559cc75fd'
  has: 5b33600081815260086020908152604080832085845290915280822060019055
  says: approveHash stores approvedHashes[caller][hash] = 1
  for:
  - action
  - justification
  - what
- id: v0
  bytecode: '0x5be481e3858454ddfd8e45702b52c90559cc75fd'
  has: 6040516320c13b0b60e01b8082528a8501602001916001600160a01b038916906320c13b0b90610901908f908690600401612c5a565b602060405180830381865afa15801561091e573d6000803e3d6000fd5b505050506040513d601f19601f820116820180604052508101906109429190612c7f565b6001600160e01b031916146109815760405162461bcd60e51b815260206004820152600560248201526411d4cc0c8d60da1b
  says: a v=0 signature staticcalls the owner with isValidSignature(bytes,bytes) (0x20c13b0b) and requires the magic
    value back, else GS024
  for:
  - action
  - justification
  - what
- id: sel1271
  bytecode: '0x5be481e3858454ddfd8e45702b52c90559cc75fd'
  has: 20c13b0b
  says: the code holds the legacy ERC-1271 selector and magic value 0x20c13b0b
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5a0d52e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: an owner with real code still counts by a contract signature (v=0, isValidSignature(bytes,bytes));
    the card should say only its ECDSA signature stops counting; title: owners moving to real code need not approve
    on chain; it should say their ECDSA signatures stop counting, with approveHash, sending the transaction or a
    contract signature still working (the card was edited after this answer)'
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Yieldster vault: a 2-of-2 Safe proxy on Safe 1.4.1-style code (0x5be481e3, unverified). Moved from
    rotate-signer to a lost-signed-shortcut notice (PQ-19, INFORMATIONAL): an owner moving to real code loses only
    its ECDSA signature; approveHash, sending the transaction, or a v=0 contract signature (isValidSignature(bytes,bytes))
    still count. Refuter''s objection resolved by correcting what and title, backed by bytecode checks. Candidate:
    whose and modules open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "a61a0963cc3fb517d8845f47955550e38b5327fa8518f119016e2e044b0eebf1"
related: []
---

## What happens

This 2-of-2 multisig vault runs unverified Safe 1.4.1 code; a transaction executes when both owners sign it with ECDSA. An owner whose account takes real code loses its ECDSA signature; an EIP-7702 delegation keeps working. On-chain approval or a legacy ERC-1271 contract signature still counts.

## Evidence

- The [code it runs](https://etherscan.io/address/0x5be481e3858454ddfd8e45702b52c90559cc75fd#code) recovers owner signatures with ecrecover and also counts an owner that sent the transaction or approved its hash.

## Reviewer notes

### Mechanism

The address is a 123-byte proxy whose slot 0 points at singleton 0x5be481e3, unverified bytecode that reports VERSION 1.4.1 and carries the Safe 1.4.1 selectors (execTransaction, checkSignatures, checkNSignatures, approveHash, swapOwner, execTransactionFromModule). Its code differs from the canonical Safe 1.4.1 singleton. In checkNSignatures (bytecode 0x999-0x9f6) a v=1 signature counts when the owner is msg.sender or approvedHashes[owner][hash] (slot 8 mapping) is set, else GS025; the ECDSA branches call precompile 0x01 with all gas (0xac0-0xaf4). A v=0 signature (0x8cb-0x987) staticcalls the owner contract with isValidSignature(bytes,bytes), selector 0x20c13b0b, and requires that magic value back, else GS024. approveHash (0x136e-0x13da) requires owners[msg.sender] and stores approvedHashes[msg.sender][hash] = 1. At the block: threshold 2, owners 0xa9b599f1 (no code, nonce 0) and 0xd5f051bf (no code, nonce 26), Safe nonce 3, ETH balance 0. The fallback handler 0x18cf6e0c answers owner() with 0xde599b4a; three modules are enabled (0x4cfe31ea, 0xfb4138a9, and the handler itself).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: rotate-signer notice (old row): an owner keeps a direct path for the same act (approveHash, or executing the transaction itself), so this is the signed-shortcut case.
- Ruled out: not affected through ERC-1271: the signature type (v) picks the scheme with no fallback; an ECDSA signature (v=27/28) of an owner with real code fails, while a v=0 contract signature is asked through legacy isValidSignature(bytes,bytes) (0x20c13b0b) only; the final selector 0x1626ba7e is absent.
- Ruled out: breaks by itself: recovery is a plain call to the precompile with all gas forwarded; no gas constant seen in the branch.

### Questions

- Which tokens does this vault hold at the block, and whose are they (users of the Yieldster vault or its operator)? ETH is 0 and priced tokens are 0; unpriced tokens were not listed.
- What can the three enabled modules (0x4cfe31ea54d57e1aed67a1a16f137969895005a3, 0xfb4138a93e84c1082e081ca5749a39049273c830, 0x18cf6e0c2c7c120a8228991e5bcc4cf6680d4989) do on this Safe without the owners' signatures, and who controls them (owner() answers 0xde599b4a8558f44435fdf39321888011081399b0)?
- The singleton's source is unverified: a second check (a review of the bytecode or a replay) is needed before the card can be confirmed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

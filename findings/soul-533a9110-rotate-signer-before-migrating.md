---
id: soul-533a9110-rotate-signer-before-migrating
format: 2
title: SOUL claims stop when the stored signing key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: The claim path trusts one stored key; it stops when that key's account takes real code, until the
  owner replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  name: SOUL
  code: bytecode
  code_url: https://etherscan.io/address/0x533a91100f316477d59e71199d205dd0fb0336aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff00ac796ae0cbebf6e85d759fbe0f7172ad5a37'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Replace the signing key with setSigner before its holder's account takes real code.
evidence_level: bytecode
checks:
- id: sigsite1
  bytecode: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  has: 61016360009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16610edd8287612643565b73ffffffffffffffffffffffffffffffffffffffff1614610f3357
  says: the first claim entry reads the stored signer, calls the recovery helper and jumps on only when the recovered
    address equals it
  for:
  - evidence-1
  - justification
  - what
- id: sigsite2
  bytecode: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  has: 61016360009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166115f78285612643565b73ffffffffffffffffffffffffffffffffffffffff161461164d57
  says: the second claim entry makes the same comparison against the stored signer
  for:
  - evidence-1
  - justification
- id: recover
  bytecode: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  has: 6001868484846040516000815260200160405260405161268194939291906146f7565b6020604051602081039080840390855afa15
  says: the only precompile call in the runtime code is ecrecover at address 1, given all remaining gas
  for:
  - evidence-1
  - what
- id: invalid
  bytecode: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  has: 696e76616c6964207369676e6174757265
  says: a signature that does not match the stored key reverts with “invalid signature”
  for:
  - evidence-1
  - what
- id: transfertopic
  bytecode: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  has: ddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef
  says: the code emits the ERC-721 Transfer event
  for:
  - notes
- id: noerc1271
  selector: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the runtime code
  for:
  - notes
- id: noerc1271shape
  bytecode: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  has: 630b135d3f60e11b
  absent: true
  says: the computed-selector byte shape (PUSH4 0x0b135d3f, PUSH1 0xe1, SHL) is also absent
  for:
  - notes
- id: setsigner
  bytecode: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  has: 5b61126a611cb2565b73ffffffffffffffffffffffffffffffffffffffff166112886116ff565b73ffffffffffffffffffffffffffffffffffffffff16146112de576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004016112d59061495e565b60405180910390fd5b8061016360006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: the setter reads msg.sender and the stored owner, requires them equal, and writes the new key into the signer
    slot
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signerslot
  storage: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  slot: '0x0163'
  is: '0x00000000000000000000000049a7166faed6cffedd442a0dde5b83bc88ffd27b'
  says: the stored signing key at the block
  for:
  - notes
- id: ownerslot
  storage: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  slot: '0x012d'
  is: '0x000000000000000000000000ff00ac796ae0cbebf6e85d759fbe0f7172ad5a37'
  says: the stored owner at the block
  for:
  - notes
- id: signerslotold
  storage: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  slot: '0x0163'
  is: '0x00000000000000000000000049a7166faed6cffedd442a0dde5b83bc88ffd27b'
  at: 16576852
  says: the same signing key was stored at the study's last recorded recovery (February 2023)
  for:
  - evidence-2
- id: codeold
  code: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  is: contract
  bytes: 22227
  at: 16576852
  says: the same runtime code was live at the last recorded recovery
  for:
  - notes
- id: signercode
  code: '0x49a7166faed6cffedd442a0dde5b83bc88ffd27b'
  is: empty
  says: the signing key's account holds no code
  for:
  - notes
- id: signernonce
  nonce: '0x49a7166faed6cffedd442a0dde5b83bc88ffd27b'
  is: 0
  says: the signing key's account has never sent a transaction
  for:
  - notes
- id: ownercode
  code: '0xff00ac796ae0cbebf6e85d759fbe0f7172ad5a37'
  is: empty
  says: the owner is an externally owned account
  for:
  - notes
- id: ownernonce
  nonce: '0xff00ac796ae0cbebf6e85d759fbe0f7172ad5a37'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: ownerfn
  call: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  fn: owner()(address)
  is: '0x000000000000000000000000ff00ac796ae0cbebf6e85d759fbe0f7172ad5a37'
  says: owner() returns the stored owner at the block
  for:
  - action
  - justification
- id: tokenname
  call: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  fn: name()(string)
  is: SOUL
  says: the token's name
  for:
  - name
- id: replay2022
  call: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  data: '0x451a5240000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000619f54450000000000000000000000000000000000000000000000000000000000000041d16015918a414acef0de94d6e56684ff808488580b005b3d17fab94cc20224c524d49652235bccedb25b8a1ac9e2f8bcd49b6ec3243ea37dca557efab031d6c61c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002f30786364623743316136664537653131323231304341353438433231344636353637363345313335333323343133380000000000000000000000000000000000'
  from: '0xD0aff8CEe67070B3963Ce606226c36eBc01787d5'
  reverts_with: token already claimed
  says: the January 2022 claim's signature still passes the stored-key check; the replay stops at the used marker
  for:
  - evidence-2
- id: setsignercall
  call: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  fn: setSigner(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: 'Ownable: caller is not the owner'
  says: an account other than the owner cannot replace the key
  for:
  - action
  - evidence-3
- id: oldclaimtx
  tx: '0x07f732d88bb47d92fddc849d854bcec8e1a2578d0d8615420994846664007364'
  to: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  ok: true
  says: a real claim through the signature entry in January 2022
  for:
  - what
- id: usetx
  tx: '0x99478b3e750b4b111dc14b32a7468a12d1193197882eadd269d7855038e8a66e'
  to: '0x533a91100f316477d59e71199d205dd0fb0336aa'
  ok: true
  says: a holder set an approval on the token in October 2026
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-533a9110, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SOUL ERC-721 claim path (unverified code, bytecode evidence, so the card files as candidate):
    the two claim entries recover each signature via the precompile and accept only the key stored at slot 355 (0x49a7166...,
    a codeless EOA that never sent a transaction), replaceable owner-only by setSigner - a migration notice: the
    key holder must rotate before that account takes real code; an EIP-7702 delegation keeps working. The stored
    key never rotated since January 2022 (the same code hash and key at block 16,576,852), and the 2022 claim''s
    signature still verifies at the pinned block - the replay stops at ''token already claimed'', which comes after
    the signature check; the refuter established the order with a flipped-bit probe (the touched calldata reverts
    ''invalid signature'', the untouched one ''token already claimed''). PQ-17, INFORMATIONAL (the row was LOW):
    the migration-notice shape; no ERC-1271 path (final selector and OZ-5.6 byte shape absent), the precompile gets
    all remaining gas (no PQ-14), paused() false, and the 30-selector dispatcher has no signature-free mint. Open
    questions in the card: which team runs SOUL (no verified source), who holds the signing key, and who can call
    the second (initialize-style) function that also writes the signer slot. The dossier''s 0xfa4d6730 trace was
    a call to a different address and is dropped. Refuter agreed with no objections (18 re-run checks, its own order
    proof); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok: both entries compare recovery to slot 0x163, setSigner is owner-gated, the key is a live no-code EOA, and the 2022 replay passes the signature check, stopping at the used marker."
  claims: "a0222bfa0a7d150a0e50523a67c69c24fe2c8e6f07d61106b65e5884cf2fd7c5"
related: []
---

## What happens

The contract mints a claimed token when a caller presents a signature made with its stored signing key; two entry points recover it and accept only the stored key. A key whose account takes real code stops counting, while an EIP-7702 delegation keeps working; the owner can replace the key first.

## Evidence

- Both claim entries accept only the stored key; a mismatch reverts with “invalid signature”: [code](https://etherscan.io/address/0x533a91100f316477d59e71199d205dd0fb0336aa).
- The 2022 claim's signature still verifies; the replay stops at “token already claimed”: [transaction](https://etherscan.io/tx/0x07f732d88bb47d92fddc849d854bcec8e1a2578d0d8615420994846664007364).
- Replacing the key is owner-only; a non-owner call to the setter reverts with “Ownable: caller is not the owner”: [code](https://etherscan.io/address/0x533a91100f316477d59e71199d205dd0fb0336aa).

## Reviewer notes

### Mechanism

The claim entries (selector 0x451a5240, the one the January 2022 claim transaction used, and 0x795792c0) hash packed caller and arguments with the EIP-191 prefix (the code holds the “Ethereum Signed Message:” string), call the ecrecover precompile with all remaining gas (the code's only precompile call, GAS before STATICCALL), and revert with “invalid signature” unless the recovered address equals the address in storage slot 355. Each entry then checks a per-claim used marker (“token already claimed”) and both take a reentrancy lock (slot 251, 1 = free at the block). setSigner(address) (selector 0x6c19e783) requires msg.sender to equal the owner (slot 301, the standard Ownable revert for anyone else) and writes the new key to slot 355. A second function also writes slot 355 among other sale settings; a plain call to it reverts at the block. At block 26,438,999: slot 355 = 0x49a7166faed6cffedd442a0dde5b83bc88ffd27b, an account with no code that has never sent a transaction (nonce 0); the owner is 0xff00ac796ae0cbebf6e85d759fbe0f7172ad5a37, an externally owned account with nonce 19; the token (name SOUL) has 1,691 tokens. The same runtime code hash and the same stored key were in place at block 16,576,852, the study's last recorded recovery; the study's table attributes 585 recoveries to this one key between January 2022 and February 2023. Under the change the precompile returns nothing for an account with real code, the comparison fails, and both entries revert.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: the final selector 0x1626ba7e is absent from the runtime code, and so is the byte shape (PUSH4 0x0b135d3f, PUSH1 0xe1, SHL) that a newer OpenZeppelin compiles for that comparison; the only precompile call in the code is the direct recovery.
- Ruled out: A fixed gas amount at the recovery: the precompile call takes GAS, all remaining gas, so the change's higher recovery price does not strand the call by itself.
- Ruled out: A recent claim through the signature path: the traced October 2026 transaction to this address sets an approval for all and recovers nothing; the signature entries last recovered in February 2023 by the study's table.

### Questions

- Which team runs the SOUL token (symbol ST): the contract has no verified source and the chain names no deployer; an explorer label or the deployer's history would name it.
- Who holds the signing key: the account has never sent a transaction and the chain shows nothing about its holder.
- Who can call the second function that writes the signer slot: it also writes three sale settings and a plain call reverts at the block, but its guard's exact condition is not fully read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

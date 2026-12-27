---
id: contract-1fc1032d-rotate-signer-before-migrating
format: 2
title: Paymaster signer keys must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer moves to real code; the owner can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fc1032dd0a8702fb4b0ee93fbb746e151df7625'
  code: bytecode
  code_url: https://etherscan.io/address/0x1fc1032dd0a8702fb4b0ee93fbb746e151df7625#code
  proxy_of: '0x43d25e828e12492202769d014d3d66e934416abf'
  copies: 2
  family: 11639cb7a99f2fe2007c60cdc1e6a2a6
  upgradeable: 'yes'
  admin: '0x5a9dd5c3f9836b0c76b40f14bfbe9cf742b828fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Add a replacement with addSigner and remove the old key with removeSigner before a signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x43d25e828e12492202769d014d3d66e934416abf'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the implementation holds the OpenZeppelin ECDSA signature-recovery code (its upper bound on s)
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  bytecode: '0x43d25e828e12492202769d014d3d66e934416abf'
  has: 5f9081526006602052604090205490915060ff1661140f57
  says: the recovered address is looked up in the signer flags (mapping at storage slot 6); a false flag takes the
    other branch
  for:
  - evidence-1
  - justification
  - what
- id: validate
  selector: '0x43d25e828e12492202769d014d3d66e934416abf'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the implementation has the ERC-4337 paymaster validation function
  for:
  - what
- id: entry
  call: '0x1fc1032dd0a8702fb4b0ee93fbb746e151df7625'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: its EntryPoint is the ERC-4337 v0.7 EntryPoint
  for:
  - what
- id: no1271
  selector: '0x43d25e828e12492202769d014d3d66e934416abf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 selector, so a signer with real code is not asked
  for:
  - evidence-1
  - what
- id: no1271old
  selector: '0x43d25e828e12492202769d014d3d66e934416abf'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the older ERC-1271 selector
  for:
  - evidence-1
  - what
- id: signer
  call: '0x1fc1032dd0a8702fb4b0ee93fbb746e151df7625'
  fn: signers(address)(bool)
  args:
  - '0x70e27dbe7d0021727aee2d8ab2ff34be9ca115b8'
  is: 'true'
  says: the key set at deployment is still a signer at the block
  for:
  - what
- id: slot
  storage: '0x1fc1032dd0a8702fb4b0ee93fbb746e151df7625'
  slot: '0x04830098d3ce288965ee216bf5f63766ed40aad1117c5dc811eea80e207d3b34'
  is: 1
  says: that flag sits at the slot the lookup reads (mapping slot 6, key = that signer)
  for:
  - what
- id: signer-eoa
  code: '0x70e27dbe7d0021727aee2d8ab2ff34be9ca115b8'
  is: empty
  says: the signer key is an account without code
  for:
  - what
- id: signer-fresh
  nonce: '0x70e27dbe7d0021727aee2d8ab2ff34be9ca115b8'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: add
  bytecode: '0x43d25e828e12492202769d014d3d66e934416abf'
  has: 5b611f71612098565b6001600160a01b038116611f985760405163d92e233d60e01b815260040160405180910390fd5b6001600160a01b0381165f81815260066020526040808220805460ff19166001179055517f47d1c22a25bb3a5d4e481b9b1e6944c2eade3181a0a20b495ed61d35b5323f249190a25056
  says: addSigner passes the owner gate, rejects the zero address and sets the signer's flag to true
  for:
  - action
  - justification
- id: remove
  bytecode: '0x43d25e828e12492202769d014d3d66e934416abf'
  has: 5b610ac6612098565b6001600160a01b0381165f81815260066020526040808220805460ff19169055517f3525e22824a8a7df2c9a6029941c824cf95b6447f1e13d5128fd3826d35afe8b9190a25056
  says: removeSigner passes the owner gate and clears the signer's flag
  for:
  - action
  - justification
- id: gate
  bytecode: '0x43d25e828e12492202769d014d3d66e934416abf'
  has: 5b336120ca7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300546001600160a01b031690565b6001600160a01b0316146114a157
  says: the gate compares the caller with the owner stored at the Ownable slot and reverts otherwise
  for:
  - action
  - justification
- id: add-entry
  bytecode: '0x43d25e828e12492202769d014d3d66e934416abf'
  has: 5b348015610951575f5ffd5b506103146109603660046136be565b611f6956
  says: the addSigner selector entry jumps to the function above
  for:
  - notes
- id: remove-entry
  bytecode: '0x43d25e828e12492202769d014d3d66e934416abf'
  has: 5b348015610353575f5ffd5b506103146103623660046136be565b610abe56
  says: the removeSigner selector entry jumps to the function above
  for:
  - notes
- id: owner-slot
  storage: '0x1fc1032dd0a8702fb4b0ee93fbb746e151df7625'
  slot: '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300'
  is: '0x5a9dd5c3f9836b0c76b40f14bfbe9cf742b828fd'
  says: the owner slot holds the owner address
  for:
  - notes
- id: owner
  call: '0x1fc1032dd0a8702fb4b0ee93fbb746e151df7625'
  fn: owner()(address)
  is: '0x5a9dd5c3f9836b0c76b40f14bfbe9cf742b828fd'
  says: owner() returns that address
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x5a9dd5c3f9836b0c76b40f14bfbe9cf742b828fd'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-live
  nonce: '0x5a9dd5c3f9836b0c76b40f14bfbe9cf742b828fd'
  min: 131
  says: the owner has sent at least 131 transactions
  for:
  - action
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1fc1032dd0a8702fb4b0ee93fbb746e151df7625'
  is: 0
  says: the paymaster has no deposit at the EntryPoint at the block
  for:
  - evidence-2
  - what
- id: validate-sel
  bytecode: '0x43d25e828e12492202769d014d3d66e934416abf'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x1fc1032dd0a8702fb4b0ee93fbb746e151df7625"
  data: "0xeb12d61e000000000000000000000000abababababababababababababababababababab"
  from: "0x5a9dd5c3f9836b0c76b40f14bfbe9cf742b828fd"
  is: "0x"
  says: the owner replaces the signer by a direct call (addSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x1fc1032dd0a8702fb4b0ee93fbb746e151df7625"
  data: "0xeb12d61e000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1fc1032d, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Paymaster signer keys must be replaced before their accounts take real code. This paymaster sponsors
    users'' gas when one of its stored signer keys signs the operation with ECDSA. A signer that moves its account
    to real code stops counting; an EIP-7702 delegation keeps working. Its EntryPoint deposit is empty, so it sponsors
    nothing until refilled. Add a replacement with addSigner and remove the old key with removeSigner before a signer''s
    account takes INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored signer key in the bundler's transaction, before the signer's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "333e2fad6d6426e6b4698eda946868d3eecf5ee49b05d62948e9ce73e912c1c4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "4f7f59025fccbe99691ba60f4148dbcfac71de7277177b74a2ddef70789a6da7"
related: []
---

## What happens

This paymaster sponsors users' gas when one of its stored signer keys signs the operation with ECDSA. A signer that moves its account to real code stops counting until the owner adds a new key by a direct call. Its EntryPoint deposit is empty, so it sponsors nothing until refilled.

## Evidence

- [The implementation's bytecode](https://etherscan.io/address/0x43d25e828e12492202769d014d3d66e934416abf#code) recovers each signature with ECDSA and requires the signer's flag.
- [This paymaster](https://etherscan.io/address/0x1fc1032dd0a8702fb4b0ee93fbb746e151df7625) has no deposit at the EntryPoint at the block.

## Reviewer notes

### Mechanism

The code is unverified; read from the implementation's bytecode. validatePaymasterUserOp (callable by the EntryPoint) takes the signature from paymasterAndData, recovers its signer with OpenZeppelin ECDSA (staticcall to the ecrecover precompile with all gas, no ERC-1271 branch) and reads signers[recovered] (mapping, slot 6). A false flag returns validation failure; a good flag goes on to price the fee. addSigner and removeSigner are guarded by the Ownable owner (EOA 0x5a9d..., live) and set or clear the flag. The deployment's initialize added signer 0x70e2... (EOA, nonce 0), still a signer at the block. The deposit at the EntryPoint is 0 and the owner's one call in the last 90 days was withdrawDeposit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation, and no staticcall targets the signer (the other staticcalls are price feed, balanceOf, proxiableUUID and ecrecover).
- Ruled out: a fixed gas amount for the recovery: the ecrecover call forwards all gas, so no PQ-14 card.
- Ruled out: a direct path without a signature: the guarded functions are owner-only; sponsorship needs the signature.
- Ruled out: its copy at the other address of this family is a separate row; not read here.
- Covered: the owner 0x5a9d…28fd replaces the signer by addSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### Questions

- Which keys are signers now besides 0x70e2... (SignerAdded 0x47d1c22a... and SignerRemoved 0x3525e228... logs after block 25,497,921; only blocks 25,495,922 to 25,497,921 were read), and who holds them?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.

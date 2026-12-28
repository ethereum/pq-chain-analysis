---
id: contract-fba48e92-rotate-signer-before-migrating
format: 2
title: Gas paymaster stops sponsoring if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner Safe can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfba48e92c2702bb8a96d8a8293c7b1aca72e39d7'
  code: bytecode
  code_url: https://etherscan.io/address/0xfba48e92c2702bb8a96d8a8293c7b1aca72e39d7#code
  proxy_of: '0x90ece9c244c51dc7bce8a4a81c23a36ae720ba85'
  copies: 1
  upgradeable: 'yes'
  admin: '0x914d3091db393f462caa1c686b6075724646f2d1'
value:
  usd: 2
  basis: held
activity: {}
impact: liveness
action: Replace the verifying signer with setVerifyingSigner from the owner Safe before that key's account takes
  real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x90ece9c244c51dc7bce8a4a81c23a36ae720ba85'
  has: 60015afa
  says: the implementation calls the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x90ece9c244c51dc7bce8a4a81c23a36ae720ba85'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the hash is prefixed with the Ethereum signed-message header before recovery
  for:
  - notes
- id: load
  bytecode: '0x90ece9c244c51dc7bce8a4a81c23a36ae720ba85'
  has: 5b600d549160ff8360a01c16
  says: the signature check begins by loading slot 13, which holds the verifying signer
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x90ece9c244c51dc7bce8a4a81c23a36ae720ba85'
  has: 5b6001600160a01b0391821691161491
  says: the recovered address is masked and compared for equality with the masked stored signer
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x90ece9c244c51dc7bce8a4a81c23a36ae720ba85'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature call in the implementation
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0x90ece9c244c51dc7bce8a4a81c23a36ae720ba85'
  has: 5b6001546001600160a01b03163303610caa576001600160a01b03168015610c9b57600d54
  says: setVerifyingSigner requires the caller to be the owner (slot 1), rejects zero and writes slot 13
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfba48e92c2702bb8a96d8a8293c7b1aca72e39d7'
  fn: verifyingSigner()(address)
  is: '0x81Df5C2B179cd52804A166D82AC01A8899038374'
  says: the verifying signer at the block
  for:
  - what
- id: slot13
  storage: '0xfba48e92c2702bb8a96d8a8293c7b1aca72e39d7'
  slot: 13
  is: '0x00000000000000000001000081df5c2b179cd52804a166d82ac01a8899038374'
  says: slot 13 holds the verifying signer in its low 160 bits
  for:
  - notes
- id: signercode
  code: '0x81df5c2b179cd52804a166d82ac01a8899038374'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: owner
  call: '0xfba48e92c2702bb8a96d8a8293c7b1aca72e39d7'
  fn: owner()(address)
  is: '0x914D3091db393F462CaA1c686b6075724646F2D1'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x914d3091db393f462caa1c686b6075724646f2d1'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs 3 signatures
  for:
  - action
  - evidence-2
- id: entrypoint
  call: '0xfba48e92c2702bb8a96d8a8293c7b1aca72e39d7'
  fn: entryPoint()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the paymaster serves EntryPoint v0.7
  for:
  - what
- id: paused
  call: '0xfba48e92c2702bb8a96d8a8293c7b1aca72e39d7'
  fn: paused()(bool)
  is: 'false'
  says: the paymaster is not paused at the block
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0xfba48e92c2702bb8a96d8a8293c7b1aca72e39d7"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x914d3091db393f462caa1c686b6075724646f2d1"
  is: "0x"
  says: the owner Safe replaces the signer by a direct call (setVerifyingSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0xfba48e92c2702bb8a96d8a8293c7b1aca72e39d7"
  data: "0xf5cba98c000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call through the owner Safe the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fba48e92, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The ERC-4337 paymaster proxy 0xfba48e92 over unverified implementation
    0x90ece9c2 (added as a row in this lane) sponsors an operation only when ecrecover (all gas) returns the verifying
    signer in slot 13 (0x81df5c2b, no code, never sent a transaction), with no ERC-1271 or skip path; the owner
    in slot 1, a 3-of-4 Safe with 9 executed transactions, can replace it with setVerifyingSigner: PQ-17 migration
    notice, INFORMATIONAL, liveness. It is not paused and has an EntryPoint deposit. whose is empty; who holds the
    signer key stays an open question, so it stays a candidate. The refuter agreed with no objections. No corrections
    by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover vs slot-13 signer with no 1271 path; owner-only setVerifyingSigner; owner is a Safe 1.4.1, threshold 3 of 4 owners (getOwners read at block)."
  claims: "4fc589f3c76269a4096087674ff54db4f3910b68160e16f0c09ee2bff54e7b4c"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the stored verifying signer; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "b2f84b958683628eed6ff8178775bf4e636ad114e09e36b9a3ffc841421a0c9a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "335254037d5f7110ee171145562b7c2daf17a987cddf3b13ac70043ec6fc522b"
related: []
---

## What happens

This paymaster sponsors user operations that carry an ECDSA signature from its stored verifying signer. If that signer's account takes real code, sponsoring stops until the owner Safe sets a new signer: the recovery runs before any code of the signer.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x90ece9c244c51dc7bce8a4a81c23a36ae720ba85#code) recovers the signer with ecrecover and compares it with the stored verifying signer; it has no ERC-1271 call.
- setVerifyingSigner replaces the signer and only the [owner](https://etherscan.io/address/0x914d3091db393f462caa1c686b6075724646f2d1), a 3-of-4 Safe, can call it.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (only from EntryPoint v0.7) calls an internal check at 0x50f8 that loads slot 13 (verifying signer in the low 160 bits, three allowlist flags above), applies the allowlist checks, the validity window, builds a hash, prefixes it with the Ethereum signed-message header, recovers it with the ecrecover precompile (all gas forwarded) and compares the masked result with the masked stored signer (0x5253-0x5261). A mismatch returns a signature failure to EntryPoint. setVerifyingSigner (0x0c37) requires the caller to equal owner (slot 1), rejects zero, and writes slot 13. Owner at the block is a Safe 1.4.1 with threshold 3 of 4 owners. Judged from disassembly only; the implementation is unverified.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the implementation's code.
- Ruled out: a fixed gas amount to the precompile: the only ecrecover call forwards all gas (PUSH1 0x01 GAS STATICCALL).
- Ruled out: an unused address: this proxy is initialized, with its own owner, verifying signer and EntryPoint at the block; the implementation 0x90ece9c2 is a separate row.
- Ruled out: a closed path: paused() is false at the block, and the signer is set.
- Covered: the owner 0x914d…f2d1 replaces the signer by setVerifyingSigner, a direct call sent by its Safe (`setter-ok`, `setter-refused`, `setter-run`).

### Questions

- Who holds the verifying signer key 0x81df5c2b179cd52804a166d82ac01a8899038374? It has never sent a transaction (nonce 0) and has no code at the block.
- Is the paymaster in use? The dossier has no activity data for it, and no transaction has been read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.

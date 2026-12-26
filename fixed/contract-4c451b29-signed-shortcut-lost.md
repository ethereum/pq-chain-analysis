---
id: contract-4c451b29-signed-shortcut-lost
format: 2
title: Smart account's signed operations stop if its owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c451b29040c90e01a565db88f7a8fe207ce4f82'
  code: bytecode
  code_url: https://etherscan.io/address/0x4c451b29040c90e01a565db88f7a8fe207ce4f82#code
  proxy_of: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  copies: 1
  upgradeable: 'yes'
  admin: '0x487b055d5ad8c15ac066c605c4aec52d0c717c62'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call the account directly, or upgrade it to logic that accepts the new account, before moving the owner
  key's account to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 60019060a0016020604051602081039080840390855afa
  says: the logic calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the operation hash is signed as an Ethereum signed message
  for:
  - evidence-1
  - what
- id: owner-cmp
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 5b6001546c01000000000000000000000000900473ffffffffffffffffffffffffffffffffffffffff90811691
  says: the recovered address is compared with the owner stored in slot 1
  for:
  - evidence-1
  - justification
  - what
- id: impl
  storage: '0x4c451b29040c90e01a565db88f7a8fe207ce4f82'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004cc8335e1368e1f7fcadced71d34da6e60a8a699'
  says: the proxy runs the logic at 0x4cc8335e
  for:
  - evidence-1
- id: owner
  call: '0x4c451b29040c90e01a565db88f7a8fe207ce4f82'
  fn: owner()(address)
  is: '0x487b055d5ad8c15ac066c605c4aec52d0c717c62'
  says: the account's owner key
  for:
  - what
- id: ep
  call: '0x4c451b29040c90e01a565db88f7a8fe207ce4f82'
  fn: entryPoint()(address)
  is: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  says: the ERC-4337 entry point the account trusts
  for:
  - what
- id: owner-eoa
  code: '0x487b055d5ad8c15ac066c605c4aec52d0c717c62'
  is: empty
  says: the owner has no code today, so its signatures recover
  for:
  - what
- id: owner-nonce
  nonce: '0x487b055d5ad8c15ac066c605c4aec52d0c717c62'
  is: 0
  says: the owner has never sent a transaction
  for:
  - notes
- id: exec-owner
  call: '0x4c451b29040c90e01a565db88f7a8fe207ce4f82'
  data: '0xb61d27f6000000000000000000000000487b055d5ad8c15ac066c605c4aec52d0c717c62000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x487b055d5ad8c15ac066c605c4aec52d0c717c62'
  is: 0x
  says: execute succeeds when the owner calls it directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x4c451b29040c90e01a565db88f7a8fe207ce4f82'
  data: '0xb61d27f6000000000000000000000000487b055d5ad8c15ac066c605c4aec52d0c717c62000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute refuses a caller that is neither the owner nor the entry point
  for:
  - evidence-2
  - what
- id: upg-owner
  call: '0x4c451b29040c90e01a565db88f7a8fe207ce4f82'
  data: '0x3659cfe60000000000000000000000004cc8335e1368e1f7fcadced71d34da6e60a8a699'
  from: '0x487b055d5ad8c15ac066c605c4aec52d0c717c62'
  is: 0x
  says: the owner can upgrade the account directly
  for:
  - action
  - evidence-2
  - what
- id: upg-other
  call: '0x4c451b29040c90e01a565db88f7a8fe207ce4f82'
  data: '0x3659cfe60000000000000000000000004cc8335e1368e1f7fcadced71d34da6e60a8a699'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: upgradeTo refuses anyone but the owner
  for:
  - evidence-2
  - what
- id: init
  call: '0x4c451b29040c90e01a565db88f7a8fe207ce4f82'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  reverts_with: already initialized
  says: the owner cannot be reset through initialize
  for:
  - notes
- id: op-nonce
  call: '0x4c451b29040c90e01a565db88f7a8fe207ce4f82'
  fn: nonce()(uint256)
  is: 0
  says: the account has validated no signed operation
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4c451b29040c90e01a565db88f7a8fe207ce4f82'
  is: 0
  says: the account holds no ETH
  for:
  - what
- id: validate-sel
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "the EntryPoint 0x0576a174... runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-4c451b29, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A proxy of the unverified 4337 account logic 0x4cc8335e (not the family''s parent, 0xcc04f1f4):
    user operations run only when ecrecover, given all remaining gas, returns the owner in slot 1, with no ERC-1271
    path; the owner can still call execute and upgradeTo directly. Moved from signer-upgrade-only to signed-shortcut-lost,
    INFORMATIONAL (PQ-19), kept a candidate because the logic is unverified. It holds no ETH and no EntryPoint deposit;
    its operation nonce is 0. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the bytecode ecrecover and owner comparison in the unverified logic 0x4cc8335e, the owner direct execute and upgradeTo paths with other callers refused, the stored owner and the balance. PQ-19 at INFORMATIONAL fits, and the card stays a candidate because the logic is bytecode evidence."
  claims: "8140cecaa59079fc7640ddd0f7609b36783b916cdb70e5724999df943cba6e5e"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "9c2bc0f10cbaa6b4a57a5933c987c615be164192fdc7bffc639810132fa122c2"
related: []
---

## What happens

This ERC-4337 smart account runs operations its owner signs with an ECDSA key; the owner can also call and upgrade it directly. It holds no ETH and has run none. If the owner's account takes real code, it can send its own operation to the EntryPoint: its wallet runs first and vouches.

## Evidence

- The [account's logic](https://etherscan.io/address/0x4cc8335e1368e1f7fcadced71d34da6e60a8a699#code) recovers the signer with ecrecover and accepts the operation only when it is the stored owner.
- The [account](https://etherscan.io/address/0x4c451b29040c90e01a565db88f7a8fe207ce4f82#code) accepts execute and upgradeTo from its owner directly, and refuses other callers.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot holds 0x4cc8335e (unverified). validateUserOp, callable only by the immutable entry point 0x0576a174, hashes the operation with the Ethereum signed-message prefix, recovers it through the ecrecover precompile with all remaining gas, and compares the result with the owner stored in slot 1 (upper 20 bytes); a mismatch returns validation failure. execute and executeBatch accept the entry point, the owner or the account itself; upgradeTo and upgradeToAndCall (UUPS) accept the owner or the account itself. initialize is already done, so the owner can change only through an upgrade. Under EIP-8151 an owner whose account has real code no longer recovers, so user operations stop, while its direct calls to execute and upgradeTo keep working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the logic has no isValidSignature selector, but none is needed for the direct path, which checks msg.sender.
- Ruled out: a fixed gas amount: the ecrecover call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: a key that cannot act: the owner 0x487b055d has no code at the block and is presumed live; it has never sent a transaction.
- Ruled out: re-initialising to another owner: initialize reverts as already initialized.
- Ruled out: the row's earlier root issue (a key only an upgrade can replace): the owner can still act by direct calls, so the signed path beside them is what is lost.
- Covered by the amended text: the signer can be its own bundler: the EntryPoint 0x0576a174... takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.

---
id: contract-668c558d-signed-shortcut-lost
format: 2
title: Smart account's relayed operations stop if its owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x668c558db13ff6d8ee549309ae5e1bc457a95de9'
  code: bytecode
  code_url: https://etherscan.io/address/0x668c558db13ff6d8ee549309ae5e1bc457a95de9#code
  proxy_of: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa24054fc2575677596fc8e94acc50ee75167c83b'
value:
  usd: 6
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call the account directly once the owner takes real code, or send its signed operations from a wallet that vouches.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x668c558db13ff6d8ee549309ae5e1bc457a95de9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004cc8335e1368e1f7fcadced71d34da6e60a8a699'
  says: the proxy runs the account code at 0x4cc8335e
  for:
  - evidence-1
- id: owner
  call: '0x668c558db13ff6d8ee549309ae5e1bc457a95de9'
  fn: owner()(address)
  is: '0xa24054fc2575677596fc8e94acc50ee75167c83b'
  says: the account's owner key
  for:
  - justification
  - what
  - whose
- id: owner-no-code
  code: '0xa24054fc2575677596fc8e94acc50ee75167c83b'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: entrypoint
  call: '0x668c558db13ff6d8ee549309ae5e1bc457a95de9'
  fn: entryPoint()(address)
  is: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  says: the account trusts the ERC-4337 entry point 0x0576a174
  for:
  - what
- id: used
  call: '0x668c558db13ff6d8ee549309ae5e1bc457a95de9'
  fn: nonce()(uint256)
  is: 4
  says: the account has run four relayed operations
  for:
  - what
- id: ethmsg
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 457468657265756d205369676e6564204d6573736167653a
  says: the account code hashes an Ethereum signed message before recovering it
  for:
  - what
- id: sig-refused
  call: '0x668c558db13ff6d8ee549309ae5e1bc457a95de9'
  from: '0x0576a174d229e3cfa37253523e645a78a0c91b57'
  data: '0x3a871cdd000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000668c558db13ff6d8ee549309ae5e1bc457a95de90000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041729f4d49c86c4c135ba2647806a92b1f99aa77edde9adc4ebd91b8b7435f9e1e2e2ab5f4d6acc7128fc32918ec95b88c9e8258fff7e62d93fd472309664e6cad1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: validateUserOp from the entry point returns 1 (failed) for a valid ECDSA signature of a key that is not
    the owner
  for:
  - evidence-1
  - justification
  - what
- id: exec-owner
  call: '0x668c558db13ff6d8ee549309ae5e1bc457a95de9'
  from: '0xa24054fc2575677596fc8e94acc50ee75167c83b'
  data: '0xb61d27f6000000000000000000000000a24054fc2575677596fc8e94acc50ee75167c83b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: execute called directly by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x668c558db13ff6d8ee549309ae5e1bc457a95de9'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xb61d27f6000000000000000000000000a24054fc2575677596fc8e94acc50ee75167c83b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute from another address is refused
  for:
  - evidence-2
  - justification
- id: upg-owner
  call: '0x668c558db13ff6d8ee549309ae5e1bc457a95de9'
  from: '0xa24054fc2575677596fc8e94acc50ee75167c83b'
  data: '0x3659cfe60000000000000000000000004cc8335e1368e1f7fcadced71d34da6e60a8a699'
  is: 0x
  says: upgradeTo called directly by the owner succeeds
  for:
  - what
- id: withdraw-owner
  call: '0x668c558db13ff6d8ee549309ae5e1bc457a95de9'
  from: '0xa24054fc2575677596fc8e94acc50ee75167c83b'
  data: '0x4d44560d000000000000000000000000a24054fc2575677596fc8e94acc50ee75167c83b0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: withdrawDepositTo called directly by the owner succeeds
  for:
  - action
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x668c558db13ff6d8ee549309ae5e1bc457a95de9'
  is: 3389134337545626
  says: the account holds about 0.0034 ETH of its owner
  for:
  - whose
- id: no-1271
  selector: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account code has no ERC-1271 function
  for:
  - notes
- id: no-fixed-gas
  bytecode: '0x4cc8335e1368e1f7fcadced71d34da6e60a8a699'
  has: 610bb8
  absent: true
  says: the account code pushes no constant 3,000
  for:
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
- who: r-668c558d, the row's refuter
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
    relayed operations need the owner''s ECDSA signature, with no ERC-1271 path and no fixed gas; the owner can
    still call execute, withdrawDepositTo and upgradeTo directly, and other callers are refused. Moved from signer-upgrade-only
    to signed-shortcut-lost, INFORMATIONAL (PQ-19), kept a candidate because the logic is unverified. It holds about
    0.0034 ETH, the owner''s. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the bytecode signature check refusing a foreign key, the owner direct execute path with other callers refused, the stored owner and the balance. PQ-19 at INFORMATIONAL fits, and the card stays a candidate because the logic is bytecode evidence."
  claims: "066cbc0b4079ed19ec510edf9d6178e8044aeaad061fbfd03254ef87ad6ca196"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "917a16f56f803e23ec583dfc2faa354e84be1869bc2de530c81c3d76609fbbe6"
related: []
---

## What happens

This smart account runs ERC-4337 operations only with an ECDSA signature of its owner key; the owner can also call the account directly. If the owner's account takes real code, it can send its own operation to the EntryPoint: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The account's [code](https://etherscan.io/address/0x4cc8335e1368e1f7fcadced71d34da6e60a8a699#code) refuses a validly signed operation from a key that is not the owner's.
- The [account](https://etherscan.io/address/0x668c558db13ff6d8ee549309ae5e1bc457a95de9#code) executes calls sent directly by its owner and refuses them from other addresses.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation 0x4cc8335e (unverified) has the layout of an ERC-4337 simple account for the entry point 0x0576a174: validateUserOp(op, hash, missingFunds) may be called only by the entry point (revert 'account: not from EntryPoint'), turns the hash into an Ethereum signed message, recovers it with ECDSA and returns 1 (validation failed) when the recovered address is not the stored owner. A call from the entry point with a valid signature of an unrelated key returns 1. execute and executeBatch accept the entry point or the owner as caller ('account: not Owner or EntryPoint'); upgradeTo and withdrawDepositTo accept the owner ('only owner'). The owner is stored in slot 1 and set only by initialize, which is already done; there is no setter, so only an upgrade by the owner changes it. Under EIP-8151 an owner whose account has real code is no longer recovered, so relayed operations fail, but the owner keeps the direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the row's old issue): the owner key is replaceable only by an upgrade, but the owner keeps the same acts by calling execute, withdrawDepositTo and upgradeTo directly (calls from the owner succeed at the block), so nothing is locked and the notice is the signed shortcut lost.
- Ruled out: an ERC-1271 path for an owner with code: the account code has no isValidSignature(bytes32,bytes) selector, and validation recovers with ECDSA only.
- Ruled out: re-initialization by anyone: initialize reverts 'already initialized' at the block.
- Ruled out: a gas amount fixed in the code: the account code has no PUSH2 3000 (610bb8), and its static calls forward all remaining gas (GAS STATICCALL); no replay or scan lead exists for this row.
- Covered by the amended text: the signer can be its own bundler: the EntryPoint 0x0576a174... takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.

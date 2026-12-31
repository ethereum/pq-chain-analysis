---
id: contract-cd815022-pmm-vault-signer
format: 2
title: PMM vault approves orders for a forgeable operator key; owner Safe can unflag it
status: confirmed
severity: LOW
justification: The 2-of-5 owner Safe can unflag the operator with one setting; the operator cannot do it itself.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd81502214d405f40ff14884f2b3962a2f822d67'
  code: decompiled
  code_url: code/0xc9ed0d58d5e8c632733188114bf6cd56305450539723b020e4a062f845840d16.sol
  proxy_of: '0x2e9f95c5327e3c6c30d6601b4bb1b527defea577'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0a19711f1b1696bf1fb93478bb3e5f454a3ab07b'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Unflag the ECDSA operator with setOperator, or upgrade the vault, before funding it again.
evidence_level: bytecode
checks:
- id: unset
  call: '0xcd81502214d405f40ff14884f2b3962a2f822d67'
  data: '0x558a7297000000000000000000000000199eda525acfa49383197e2452beb5a44c49b6b10000000000000000000000000000000000000000000000000000000000000000'
  from: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  is: 0x
  says: a call from the owner Safe to setOperator(0x199eda52, false) succeeds
  for:
  - action
  - justification
- id: op-cannot-set
  call: '0xcd81502214d405f40ff14884f2b3962a2f822d67'
  data: '0x558a7297000000000000000000000000199eda525acfa49383197e2452beb5a44c49b6b10000000000000000000000000000000000000000000000000000000000000000'
  from: '0x199eda525acfa49383197e2452beb5a44c49b6b1'
  reverts_with: '0x118cdaa7000000000000000000000000199eda525acfa49383197e2452beb5a44c49b6b1'
  says: the operator cannot call setOperator (owner only)
  for:
  - justification
- id: sel-isvalidsig
  selector: '0x2e9f95c5327e3c6c30d6601b4bb1b527defea577'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation exposes the ERC-1271 check
  for:
  - evidence-1
  - what
- id: ecdsa-err
  bytecode: '0x2e9f95c5327e3c6c30d6601b4bb1b527defea577'
  has: f645eedf
  says: the code carries OpenZeppelin ECDSA's invalid-signature error
  for:
  - evidence-1
  - what
- id: sel-isoperator
  selector: '0x2e9f95c5327e3c6c30d6601b4bb1b527defea577'
  fn: isOperator(address)
  says: the vault keeps an operator list
  for:
  - evidence-1
  - what
- id: sel-setoperator
  selector: '0x2e9f95c5327e3c6c30d6601b4bb1b527defea577'
  fn: setOperator(address,bool)
  says: setOperator is in the code
  for:
  - evidence-2
- id: sel-multisend
  selector: '0x2e9f95c5327e3c6c30d6601b4bb1b527defea577'
  fn: multiSend(address[],address)
  says: multiSend sends the vault's tokens out
  for:
  - evidence-2
  - whose
- id: ownererr
  bytecode: '0x2e9f95c5327e3c6c30d6601b4bb1b527defea577'
  has: 118cdaa7
  says: owner-only functions revert with OwnableUnauthorizedAccount
  for:
  - evidence-2
  - whose
- id: owner
  call: '0xcd81502214d405f40ff14884f2b3962a2f822d67'
  fn: owner()(address)
  is: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  says: the owner is Safe 0x91fd0998
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: admin-owner
  call: '0x0a19711f1b1696bf1fb93478bb3e5f454a3ab07b'
  fn: owner()(address)
  is: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  says: the proxy admin is owned by the same Safe
  for:
  - action
- id: threshold
  call: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owners must sign
  for:
  - evidence-2
  - justification
- id: version
  call: '0x91fd09982efff951df4ff80e7e78fee1981ac51d'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is Safe 1.4.1
  for:
  - evidence-2
- id: op
  call: '0xcd81502214d405f40ff14884f2b3962a2f822d67'
  fn: isOperator(address)(bool)
  args:
  - '0x199eda525acfa49383197e2452beb5a44c49b6b1'
  is: 'true'
  says: the key recovered in past orders is still an operator
  for:
  - what
- id: opcode
  code: '0x199eda525acfa49383197e2452beb5a44c49b6b1'
  is: empty
  says: that operator is a plain key
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcd81502214d405f40ff14884f2b3962a2f822d67'
  is: '0'
  says: the vault holds no ETH
  for:
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review08 (bytecode, proxy slots, Safe reads, deployer siblings, token flows)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-cd815022, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified market-maker vault (ERC-1271 maker): accepts an order when ECDSA recovers an operator
    on its list; the only operator ever recovered, 0x199eda52, is still listed and plain. Its 2-of-5 owner Safe
    can unflag it with one setting or upgrade the vault: re-rated from MEDIUM to LOW PQ-4, as its sibling vaults.
    Holds nothing today. The refuter agreed. The row rotate-signer-before-migrating of this address stays in the
    lane for the migration notice.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks back every claim: ERC-1271 with OZ ECDSA in the implementation, key 0x199eda52 still an operator with no code, setOperator owner-only, owner a 2-of-5 Safe that can unflag it"
  claims: "648c87133833ef994d21711af4c1c26eb3ec6e4e6614185d92fee47eecbde132"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: re-run: with a test key flagged as operator its signature gets the ERC-1271 answer and another key's doesn't; the 2-of-5 owner Safe can unflag the operator."
  claims: "93f8509dce49443de2bc0b7dbfa75672bd83b2faf43de62dc7bf588942c34353"
related: []
---

## What happens

This vault acts as an ERC-1271 maker for PMM orders and accepts a signature when ECDSA recovers a listed operator. A quantum attacker who recovers that operator's key can approve orders that move its tokens. It holds no ETH at the block.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xcd81502214d405f40ff14884f2b3962a2f822d67#code) recovers the signer with ECDSA and checks the operator list.
- [setOperator and multiSend](https://etherscan.io/address/0xcd81502214d405f40ff14884f2b3962a2f822d67#code) are owner-only; the owner is a 2-of-5 Safe 1.4.1.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy; its implementation 0x2e9f95c5 is unverified. In the decompiled code isValidSignature (0x1626ba7e) requires a 65-byte signature, recovers it with OpenZeppelin ECDSA (its errors 0xf645eedf, 0xfce698f7, 0xd78bce0c are in the bytecode) and returns the magic value only when the recovered address is in the operator mapping read by isOperator. setOperator (0x558a7297), multiSend and the approval function revert with OwnableUnauthorizedAccount (0x118cdaa7) unless the caller is owner(), a Safe 1.4.1 with threshold 2. The proxy's admin is a ProxyAdmin owned by the same Safe, so the Safe can also upgrade. Operator 0x199eda52, the only address recovered in 20,584 past recoveries, is still listed and is a plain key with no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: the decompiled check only recovers ECDSA.
- Ruled out: dormancy as a disproof: the vault holds no ETH or priced tokens at the block and had no calls in the 90 days before it, but the operator is still listed and the owner can fund it again.
- Ruled out: sibling vaults 0x8377d393 and 0xdd4bdbbb of the same owner have their own cards.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).

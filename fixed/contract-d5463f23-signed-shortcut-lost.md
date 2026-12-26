---
id: contract-d5463f23-signed-shortcut-lost
format: 2
title: Signed entry-point operations stop once the owner account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  code: bytecode
  code_url: https://etherscan.io/address/0xd5463f233c18ba404a79fe9da202d086b5599fe7#code
  copies: 3
  family: 14f212be163e67573e3763d53696d8ee
  upgradeable: 'no'
  admin: '0x29e8e2926adf79663632c3c15ab0d6bc379c0e5a'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: entry-const
  bytecode: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  has: '0x7f0000000000000000000000000000000071727de22e5e9d8baf0edac6f37da03290'
  says: the code hard-codes the canonical v0.7 entry point address as the only caller of its operation check
  for:
  - what
- id: vuop-string
  bytecode: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  has: '0x7f4f6e6c7920656e747279506f696e742063616e2063616c6c2074686973206d65'
  says: the operation check's revert message 'Only entryPoint can call this method' sits in the code
  for:
  - notes
- id: eip191
  bytecode: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  has: '0x7f19457468657265756d205369676e6564204d6573736167653a0a333200000000'
  says: the signature is verified over an EIP-191 personal-message hash built in the code
  for:
  - notes
- id: ecrecover-gas
  bytecode: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  has: '0x6020604051602081039080840390855afa158015'
  says: the one ecrecover call site in the code forwards all remaining gas to the precompile (GAS before STATICCALL),
    no fixed gas
  for:
  - evidence-1
- id: owner-compare
  bytecode: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  has: '0x600360009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16146116bf5760016116c2565b60005b925050509291505056'
  says: after the recovery the account compares the recovered address with storage slot 3 and returns 0 on match,
    1 otherwise
  for:
  - evidence-1
  - what
- id: owner-key
  call: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  fn: owner()(address)
  is: '0x29e8e2926adf79663632c3c15ab0d6bc379c0e5a'
  says: the stored owner the signatures must match at the block
  for:
  - notes
- id: owner-eoa
  code: '0x29e8e2926adf79663632c3c15ab0d6bc379c0e5a'
  is: empty
  says: the owner key's account holds no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x29e8e2926adf79663632c3c15ab0d6bc379c0e5a'
  is: 0
  says: the owner key has never sent a transaction
  for:
  - notes
- id: signer-eq
  call: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  fn: signer()(address)
  is: '0x29e8e2926adf79663632c3c15ab0d6bc379c0e5a'
  says: a second stored key field holds the same address as the owner
  for:
  - notes
- id: guardian-1
  call: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  fn: guardian1()(address)
  is: '0x602fe2b1cbb8eb77a8c970718d7e8bf577035892'
  says: the first stored guardian address at the block
  for:
  - notes
- id: guardian-2
  call: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  fn: guardian2()(address)
  is: '0xd745d9b08fbab2e901cb44f82f15f113057cf3d1'
  says: the second stored guardian address at the block
  for:
  - notes
- id: change-owner-sel
  selector: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  fn: changeOwner(bytes,bytes,address)
  says: the guardian-gated owner replacement function is in the code
  for:
  - notes
- id: guardian-gate
  call: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  data: '0x0b75af33000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041b3b6923a6a43ec3b1032d09648a2c2ea64db51e32112a65d9a3fa671015a625d13c8c57dab77db890b50db5d8d60026c71db7f40403e59e3277dd6825ac0a9a11b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b3b6923a6a43ec3b1032d09648a2c2ea64db51e32112a65d9a3fa671015a625d13c8c57dab77db890b50db5d8d60026c71db7f40403e59e3277dd6825ac0a9a11b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000099'
  reverts_with: not from guardian
  says: an address that is neither guardian may not call the owner replacement
  for:
  - what
- id: guardian-sig-1
  call: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  data: '0x0b75af33000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041b3b6923a6a43ec3b1032d09648a2c2ea64db51e32112a65d9a3fa671015a625d13c8c57dab77db890b50db5d8d60026c71db7f40403e59e3277dd6825ac0a9a11b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041b3b6923a6a43ec3b1032d09648a2c2ea64db51e32112a65d9a3fa671015a625d13c8c57dab77db890b50db5d8d60026c71db7f40403e59e3277dd6825ac0a9a11b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x602fe2b1cbb8eb77a8c970718d7e8bf577035892'
  reverts_with: Invalid signature from Guardian 1
  says: called from a guardian, the replacement still demands a first signature that recovers to the first guardian
  for:
  - notes
- id: guardian-sig-2
  bytecode: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  has: '0x5b600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461088b57'
  says: a second check compares another recovered signature with the stored second guardian address (slot 5) before
    the write
  for:
  - notes
- id: owner-write
  bytecode: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  has: '0x85600360006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055'
  says: the owner replacement writes the fresh owner into the stored-owner slot (slot 3)
  for:
  - notes
- id: exec-guard
  call: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  data: '0xb61d27f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000099'
  reverts_with: not Owner or EntryPoint
  says: moving funds or calls out of the wallet is gated on the owner or the entry point
  for:
  - notes
- id: erc1271-sel
  selector: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  fn: isValidSignature(bytes32,bytes)
  says: the wallet also answers ERC-1271 signature questions
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  is: 999999999999900
  says: the wallet's ETH at the block, about 0.001
  for:
  - what
- id: deposit
  call: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  fn: getDeposit()(uint256)
  is: 0
  says: the wallet holds no deposit in the entry point
  for:
  - notes
- id: example-tx
  tx: '0xd9d22f09f66852ee8e4db3f9ef517066a95a66a55403b5d132549242b4682882'
  to: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  ok: true
  says: a real operation through this wallet on the v0.7 entry point, deployed by it and finished successfully (UserOperationEvent
    success true)
  for:
  - notes
- id: execute-owner-ok
  call: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  fn: execute(address,uint256,bytes)()
  args:
  - '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  - '0'
  - 0x
  from: '0x29e8e2926adf79663632c3c15ab0d6bc379c0e5a'
  is: null
  says: 'the stored owner can call execute directly with no signature at the block: the funds keep a signature-free
    exit'
  for:
  - justification
  - what
- id: sig-compare
  bytecode: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  has: f645eedf
  says: the recovery library reverts ECDSAInvalidSignature when the precompile returns nothing, stopping the signed
    flow for a real-code owner
  for:
  - what
- id: validate-sel
  bytecode: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0xd5463f233c18ba404a79fe9da202d086b5599fe7'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: "the account trusts EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d5463f23, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-88, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Corrected while settling, from the author''s PQ-17 freeze to PQ-19 signed-shortcut-lost: the
    card check rejected the freeze claim — eth_call of execute from the stored owner succeeds at the block, so the
    owner keeps a signature-free direct exit and the funds never sit out of reach (the registry''s confirmed thirdweb
    precedents file this structure the same way). The corrected card: the signed entry-point flow (batching, gas
    sponsorship) stops once the owner''s account takes real code — validateUserOp has one acceptance path (entry-point
    gate, then ecrecover compared with the stored owner in slot 3; the recovery library reverts ECDSAInvalidSignature
    on the empty precompile return) and no ERC-1271 fallback (an owner-code-override probe returned validationData
    1 for a valid other-key signature) — while the owner keeps direct execute access; both guardians can rekey via
    changeOwner (two guardian signatures, none from the owner; guard reverts reproduced live). An EIP-7702 delegation
    keeps working. The real operation cited (tx 0xd9d2, 2025-04-18) deployed the account through the entry point
    with the owner signature, success. The wallet holds about 0.001 ETH, no deposit. Open question kept: whose keys
    these are. The author''s original PQ-17 refutation is kept as refute-before-edit.json; the re-check accepted
    the corrected card.'
- who: "reader-88"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sig-compare held live: with a signature the precompile rejects, the wallet's single shared ecrecover site reverts 0xf645eedf (ECDSAInvalidSignature), so the signed flow stops; the owner's execute call still succeeds at the block."
  claims: "b9644e40904e5284fbfe62ffae2359723f7546544ad8d2e00e8c0419b9bc9c15"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the signature-free direct execute path is the card's own point."
  claims: "eccd7afb5efe0a16f91c3d3f9bdd9a05c8c9a8da8cd45102e037cd3dbaf9b344"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "d88d4c0c434e01d609d8331d67fa5c80556bef9f3f986afcb9ca04f0a12ed4b0"
related: []
---

## What happens

This entry-point wallet accepts an operation only if its signature recovers to its stored owner, who can also call execute directly; both guardians can rekey. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches.

## Evidence

- Its operation check recovers each signature with ecrecover and compares it with the stored owner ([code](https://etherscan.io/address/0xd5463f233c18ba404a79fe9da202d086b5599fe7#code)).

## Reviewer notes

### Mechanism

validateUserOp recovers the operation signature with the single ecrecover call (all remaining gas) and requires the recovered address to equal the stored owner (slot 3; an EOA that has never sent a transaction); the recovery library reverts when the precompile returns nothing, which the change makes it do for accounts with real code, so the signed entry-point flow (batching, gas sponsorship) stops. But execute itself checks only msg.sender == owner: the owner can call the wallet directly without any signature, so the funds stay reachable — the lost-signed-shortcut shape the registry has confirmed for this wallet structure (thirdweb accounts). The owner has no ERC-1271 fallback in userOp validation (an owner-code-override probe returned validationData 1 for a valid other-key signature). Both guardians can install a fresh owner with changeOwner (two guardian signatures, none from the owner; the guard reverts reproduced live). The real operation cited (tx 0xd9d2, 2025-04-18) deployed the account through the entry point with the owner signature, success.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: A PQ-17 freeze: the owner keeps a signature-free direct execute path (eth_call of execute from the stored owner returned success at the block), so funds never sit out of reach.
- Ruled out: An ERC-1271 way out for an owner with code: the wallet isValidSignature verifies signatures with the same ecrecover helper; no call hands a signature to the owner contract.
- Ruled out: The fixed-gas fault: the single ecrecover call site passes GAS, not a constant.
- Ruled out: The owner key being forgeable by a quantum computer is the study separate wallet-key issue for this account, not this notice.
- Ruled out: Two other addresses run the same code (the row family of 3); this card is about this address alone.
- Ruled out: An EIP-7702 delegation on the owner would keep working: the change only stops recovering accounts that take real code.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### Questions

- Who holds the owner key 0x29e8...C0E5A and the guardian keys 0x602f...5892 and 0xd745...f3d1: no verified source or explorer label names them, and the account's factory 0x630ff637...dd86 and its verifying paymaster 0x169d7775...4104 name no product I could identify.
- Whether the wallet holds unpriced tokens: the tool's priced-token read is empty at the block; the transfer history was out of reach within the node's limits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.

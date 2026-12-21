---
id: contract-c3145f84-rotate-signer-before-migrating
format: 2
title: Stageverse Land's signed presale mint stops if its server key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the server key moves to real code; the owner Safe can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  code: bytecode
  code_url: https://etherscan.io/address/0xc3145f84b21b5cdfed724e0750d347e31fb7e060#code
  copies: 1
  upgradeable: 'no'
  admin: '0x566ab8466d1285015f0f93b2f6ff89b55d6535e0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Replace the server signer with setServerSigner before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  fn: name()(string)
  is: Stageverse Land
  says: the token is named Stageverse Land on chain
  for:
  - what
- id: presale-sel
  bytecode: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  has: 63026fc6ec
  says: the dispatcher has the signed presale mint's selector 0x026fc6ec
  for:
  - what
- id: ecrec
  bytecode: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: sigcmp
  bytecode: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  has: 6016549091506001600160a01b03808316911614
  says: the recovered address is compared with the address in slot 22
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  has: 426164207369676e6572
  says: a mismatch reverts with Bad signer
  for:
  - evidence-1
  - what
- id: signer
  call: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  fn: serverSigner()(address)
  is: '0x2fdc12be6a357c5effde473657c4dad7e9fcad7f'
  says: the stored server signer
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x2fdc12be6a357c5effde473657c4dad7e9fcad7f'
  is: empty
  says: the server key has no code at the block
  for:
  - evidence-2
- id: presale-off
  call: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  fn: isPresaleActive()(bool)
  is: 'false'
  says: the presale is closed at the block
  for:
  - what
- id: presale-gate
  bytecode: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  has: 601054610100900460ff16
  says: the presale mint reads the presale flag (slot 16, byte 1)
  for:
  - what
- id: presale-setter
  bytecode: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  has: 5b60108054911515610100027fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00ff
  says: setIsPresaleActive writes the presale flag after its owner-or-role check
  for:
  - what
- id: setter
  bytecode: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  has: 5b611fd961361c565b60168054
  says: setServerSigner runs the owner check and then writes slot 22
  for:
  - action
  - evidence-3
  - justification
- id: onlyowner
  bytecode: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  has: 5b6006546001600160a01b03163314
  says: the owner check compares the caller with the owner in slot 6
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  fn: owner()(address)
  is: '0x566ab8466d1285015f0f93b2f6ff89b55d6535e0'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safe-threshold
  call: '0x566ab8466d1285015f0f93b2f6ff89b55d6535e0'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 signatures
  for:
  - evidence-3
- id: safe-owners
  call: '0x566ab8466d1285015f0f93b2f6ff89b55d6535e0'
  fn: getOwners()(address[])
  is:
  - '0x6824cfcb0585ab798187a024450b4bc4b0dfd701'
  - '0xcc6f1eadfb9c517e951b0adad0bc703c2ece6cd6'
  - '0xe6c80a9d2a908c7ac6513cf259f3bc58916b7dea'
  - '0xe196cad1a29e269d37d008f6fecef855ec3d9d04'
  says: the Safe has 4 owners
  for:
  - evidence-3
- id: mint-tx
  tx: '0xc7b230f904941d686f70ce04e984fcd60a17b1345f2f09ef9a3ce94a145e070c'
  to: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  ok: true
  says: a signed presale mint (selector 0x026fc6ec) succeeded
  for:
  - evidence-2
- id: merkle-sel
  bytecode: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  has: 63e0e31639
  says: the dispatcher has mintPresale(uint8,bytes32[]), selector 0xe0e31639
  for:
  - what
- id: merkle-root
  call: '0xc3145f84b21b5cdfed724e0750d347e31fb7e060'
  fn: presaleMerkleRoot()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the Merkle root is unset at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c3145f84, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: presale mints do not all need the server signature; mintPresale(uint8,bytes32[]) checks
    a Merkle proof (root settable by owner or support) behind the same presale flag. The card should say the signed
    presale mint needs it.; title: ''presale stops'' is too broad; only the signed presale mint stops, while the
    Merkle presale mint and the public mint use no signature. Better: ''Stageverse Land signed presale mint stops
    if its server key moves to real code''. (the card was edited after this answer)'
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Stageverse Land (unverified, bytecode): the signed presale mint needs the stored serverSigner''s
    ECDSA signature; the owner Safe (2 of 4) can setServerSigner; the presale is closed and reopenable. PQ-17 notice,
    INFORMATIONAL (was LOW); candidate on bytecode. Correction from the refuter: a Merkle presale mint needs no
    signature, so the card now names only the signed presale mint (title, what-1, checks merkle-sel and merkle-root).'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode reverts Bad signer unless the stored server signer; presale closed, owner Safe 2 of 4 can setServerSigner; checks pass"
  claims: "a6a43f691a9649ea6558c1e7cae0e2eb88ccb48e019ff52af35196a50a1a838f"
related: []
---

## What happens

This Stageverse Land NFT's signed presale mint needs an ECDSA signature from a stored server key; its Merkle presale mint does not. The presale is closed at this block, and the owner can reopen it. If the key's account takes real code, its signatures stop counting; a 7702 delegation still works.

## Evidence

- The [contract's code](https://etherscan.io/address/0xc3145f84b21b5cdfed724e0750d347e31fb7e060#code) recovers the signer and reverts with "Bad signer" unless it is the stored server signer.
- A [signed presale mint](https://etherscan.io/tx/0xc7b230f904941d686f70ce04e984fcd60a17b1345f2f09ef9a3ce94a145e070c) succeeded in 2022; the server key has no code at this block.
- Only the [owner](https://etherscan.io/address/0x566ab8466d1285015f0f93b2f6ff89b55d6535e0), a Safe that needs 2 of 4 owners, can replace the key with setServerSigner.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode. Selector 0x026fc6ec (a payable presale mint taking a phase string, ids, quantities and a 65-byte signature) is dispatched to 0x0b8b. It checks the price, then slot 16 byte 1 (isPresaleActive, "Presale closed" at 0x0c48), supply and per-wallet limits, a used-request map ("Duplicate request"), then builds a hash that includes the caller, calls the ecrecover precompile with all remaining gas (0x421d) and compares the result with slot 22, serverSigner (0x0f68, "Bad signer"). setServerSigner (0x98e86281) is guarded by the onlyOwner check at 0x361c (slot 6 equals caller) and writes slot 22. setIsPresaleActive (0x443da2a2) writes slot 16 byte 1 when the caller is the owner or holds a role in the AccessControl map ("Ownable: caller not owner/support"). The owner is a Safe 1.3.0 with threshold 2 of 4 owners and nonce 33. An eth_call of the 2022 mint at the block reverts "Presale closed"; with slot 16 byte 1 overridden to 1 it reverts "Duplicate request" for the original sender and "Bad signer" for another sender, which shows this selector reaches the signer comparison.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e is absent from the code, and the recovered address is compared with EQ against slot 22 only.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x421c), so EIP-8151's higher price breaks nothing by itself; the scan lists no replays.
- Ruled out: the path closed for good: isPresaleActive is false at the block, but the owner Safe (nonce 33) or a holder of the support role can set it again with setIsPresaleActive.
- Ruled out: a second way to mint: mint(uint256) needs no signature, but it reverts "Public sale closed" at the block (isPublicSaleActive is false) and only the owner can open it; an eth_call with the flag overridden succeeds, which a check here cannot re-run.
- Ruled out: recent use of the signed path: the latest traced calls (2026) are NFT transfers and an execute call that recovered nothing; the last recorded recovery was at block 15,229,526 (2022).
- Ruled out: held value: the contract holds 0 ETH at the block, so whose money is at stake is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

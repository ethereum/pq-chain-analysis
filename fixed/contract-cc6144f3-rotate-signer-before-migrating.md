---
id: contract-cc6144f3-rotate-signer-before-migrating
format: 2
title: NFT minting stops if its inspector key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Minting works until the inspector account moves to real code; the owner can set a new inspector first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  code: bytecode
  code_url: https://etherscan.io/address/0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaee580fb61ba44188407b1f05f77294580fb4f8c'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new inspector with setInspectorAddress before the current inspector account moves to real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  has: 5b9050601060009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146110a757
  says: the mint compares the recovered signer with the address in storage slot 16 and reverts on a mismatch
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: msg
  bytecode: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  has: 4d616c6963696f757320617474656d707420746f206d696e7421
  says: the code holds the revert reason 'Malicious attempt to mint!'
  for:
  - evidence-1
- id: inspector
  storage: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  slot: '0x10'
  is: '0xc19c6d6687a306ea7cd1cdaf2e768ad03ed190cb'
  says: slot 16 holds the inspector address
  for:
  - evidence-1
  - justification
  - what
- id: inspector-get
  call: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  fn: getInspectorAddress()(address)
  from: '0xaee580fb61ba44188407b1f05f77294580fb4f8c'
  is: '0xc19c6d6687a306ea7cd1cdaf2e768ad03ed190cb'
  says: getInspectorAddress returns the same address to the owner
  for:
  - notes
- id: inspector-code
  code: '0xc19c6d6687a306ea7cd1cdaf2e768ad03ed190cb'
  is: empty
  says: the inspector account has no code at the block
  for:
  - notes
- id: no1271
  bytecode: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setter-owner
  call: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  data: '0x4ba5059c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xaee580fb61ba44188407b1f05f77294580fb4f8c'
  is: ''
  says: the owner can call setInspectorAddress at the block
  for:
  - action
  - justification
  - what
- id: setter-other
  call: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  data: '0x4ba5059c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - action
  - justification
  - what
- id: setter-code
  bytecode: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  has: 5b610cb161192a565b80601060006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056
  says: setInspectorAddress runs the owner check and writes its argument to slot 16
  for:
  - notes
- id: owner
  call: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  fn: owner()(address)
  is: '0xaee580fb61ba44188407b1f05f77294580fb4f8c'
  says: the owner is 0xaee5...4f8c
  for:
  - notes
- id: owner-live
  nonce: '0xaee580fb61ba44188407b1f05f77294580fb4f8c'
  min: 11
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
- id: tokname
  call: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  fn: name()(string)
  is: Mintillionaires
  says: the token's name
  for:
  - what
- id: supply
  call: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  fn: totalSupply()(uint256)
  is: 7
  says: 7 tokens are minted
  for:
  - what
- id: mint-tx
  tx: '0xb9a5aa6ebb469ca6f170b0f7629bf2eed4427c4eb5bde842cd4e748b571b2030'
  to: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  ok: true
  says: a signed mint succeeded
  for:
  - evidence-2
  - what
- id: withdraw-owner
  call: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  data: '0x3ccfd60b'
  from: '0xaee580fb61ba44188407b1f05f77294580fb4f8c'
  is: ''
  says: the owner can withdraw the balance
  for:
  - whose
- id: withdraw-other
  call: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  data: '0x3ccfd60b'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can withdraw
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  is: 700000000000000
  says: the contract holds 0.0007 ETH
  for:
  - whose
- id: inspector-then
  storage: '0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e'
  slot: '0x10'
  at: 16123613
  is: '0xc19c6d6687a306ea7cd1cdaf2e768ad03ed190cb'
  says: the same inspector was stored at the block of that mint
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cc6144f3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: maxMint (slot 15, 10) is the most assets one mint call may take, not a total cap; the
    card should say 7 tokens are minted and drop ''of 10'' (the card was edited after this answer)'
- who: reader-52, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-17), candidate (bytecode only): the Mintillionaires NFT mints
    only with an ECDSA signature from the inspector in slot 16 (no code, no ERC-1271 path); the live owner replaces
    it with setInspectorAddress. Correction from the refuter''s objection: maxMint (10) caps one call, not the supply,
    so the card now says 7 tokens are minted, without ''of 10'' (that check removed).'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: minting needs an ECDSA signature from the inspector in slot 16 with no ERC-1271 path, and setInspectorAddress works only for the live owner. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "aa85ba5d9055df27178a65b521105cd857e055094d586b33ab08f79abb29ea65"
related: []
---

## What happens

This Mintillionaires NFT mints only with an ECDSA signature from a stored inspector address; 7 tokens are minted. If the inspector account moves to real code, minting stops; an EIP-7702 delegation keeps working, and the owner can replace the inspector.

## Evidence

- The [contract code](https://etherscan.io/address/0xcc6144f365b28df2aa8a35930fc942eb7e1ad23e#code) compares the recovered signer with the stored inspector and reverts with "Malicious attempt to mint!".
- A signed [mint](https://etherscan.io/tx/0xb9a5aa6ebb469ca6f170b0f7629bf2eed4427c4eb5bde842cd4e748b571b2030) succeeded while the same inspector address was stored.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The payable mint function (selector 0x77feae91, arguments bytes data and bytes signature) recovers the signer with OpenZeppelin's ECDSA (STATICCALL to 0x01 with all remaining gas, at 0x3059), then compares it with storage slot 16 (offsets 0x1015-0x106c) and reverts with 'Malicious attempt to mint!' on a mismatch. It then checks the count against maxMint (slot 15, 10) and the price (slot 14, 0.0001 ETH). Slot 16 holds 0xc19c...90cb, which getInspectorAddress returns to the owner. setInspectorAddress (0x4ba5059c, offsets 0xca9-0xcf4) runs the onlyOwner check and writes slot 16. The owner is the EOA 0xaee5...4f8c (11 transactions). withdraw sends the whole balance to the owner. There is no ERC-1271 call, so an inspector with real code stops being recovered and every mint reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an inspector with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile passes GAS (bytes 5afa at 0x3058).
- Ruled out: a second mint path without the signature: the selectors are ERC-721, owner settings, withdraw and the signed mint only.
- Ruled out: an unset or code-holding key: slot 16 is the inspector, and that account has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

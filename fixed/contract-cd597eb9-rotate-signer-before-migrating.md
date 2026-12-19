---
id: contract-cd597eb9-rotate-signer-before-migrating
format: 2
title: WIP NFT mint signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Public mints stop if the mint signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  code: bytecode
  code_url: https://etherscan.io/address/0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42#code
  copies: 1
  upgradeable: 'no'
  admin: '0x21a5f5f30692d6ca611e201ffb7f85c9674099ba'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Replace the mint signer with setMintSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  has: 600f54604080516020601f88018190048102820181019092528681529293506001600160a01b0390911691610c0e9187908790819084018382808284375f92019190915250610c0892508691506115389050565b9061156a565b6001600160a01b031614610c3557604051632ce87eeb60e01b815260040160405180910390fd
  says: publicMint loads slot 0x0f, recovers the signer of the hashed arguments and reverts InvalidAuthorization
    unless they match
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  has: 600f80546001600160a01b0319166001600160a01b038316908117909155
  says: setMintSigner writes a new address into slot 0x0f
  for:
  - action
  - justification
- id: onlyowner
  bytecode: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  has: 6009546001600160a01b031633146108ad5760405163118cdaa7
  says: the owner check compares slot 9 with the caller and reverts OwnableUnauthorizedAccount
  for:
  - action
  - justification
- id: setsel
  selector: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  fn: setMintSigner(address)
  says: setMintSigner is in the dispatcher
  for:
  - notes
- id: publicmint
  selector: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  fn: publicMint(address,string,bytes32,uint256,bytes)
  says: publicMint is in the dispatcher
  for:
  - what
- id: no1271
  bytecode: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: signer
  call: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  fn: mintSigner()(address)
  is: '0x997a1591c150a9b6df3ff466a9d79f5d933947c1'
  says: the mint signer at the block
  for:
  - what
- id: slot
  storage: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  slot: '0xf'
  is: '0x997a1591c150a9b6df3ff466a9d79f5d933947c1'
  says: slot 0x0f holds the mint signer
  for:
  - what
- id: signercode
  code: '0x997a1591c150a9b6df3ff466a9d79f5d933947c1'
  is: empty
  says: the mint signer has no code yet
  for:
  - notes
- id: owner
  call: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  fn: owner()(address)
  is: '0x21a5f5f30692d6ca611e201ffb7f85c9674099ba'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownerslot
  storage: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  slot: '0x9'
  is: '0x21a5f5f30692d6ca611e201ffb7f85c9674099ba'
  says: slot 9, read by the owner check, holds the owner
  for:
  - notes
- id: ownernonce
  nonce: '0x21a5f5f30692d6ca611e201ffb7f85c9674099ba'
  min: 340
  says: the owner is a live account that has sent hundreds of transactions
  for:
  - action
  - justification
- id: ownercode
  code: '0x21a5f5f30692d6ca611e201ffb7f85c9674099ba'
  is: empty
  says: the owner is a plain account
  for:
  - notes
- id: name
  call: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  fn: name()(string)
  is: A Work In Progress
  says: the token's name
  for:
  - what
- id: paused
  call: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  fn: paused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - notes
- id: minted
  call: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  fn: totalMinted()(uint256)
  is: 36
  says: 36 tokens minted
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: minttx
  tx: '0x0a68000b4637f4db6d961c8f9ddf9a02a86a11ea4ffe977da0b8e8470569a0d0'
  to: '0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42'
  ok: true
  says: a publicMint in block 26,027,610 succeeded, so the stored signer's authorization was accepted
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cd597eb9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified NFT ''A Work In Progress'' mints only on an ECDSA signature from the mint signer stored
    in slot 0x0f (all gas forwarded, no ERC-1271 path); the live owner can replace it with setMintSigner. PQ-17,
    INFORMATIONAL: rotate the signer before its account takes real code. A candidate on bytecode evidence; the signer
    has never sent a transaction and is presumed live (AGENTS.md). The refuter agreed on every part and noted mint
    revenue goes to the owner''s treasury, so whose is the operator''s; left empty, as no check backs it on the
    card.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares ecrecover result with slot 0x0f and reverts InvalidAuthorization (check compare); onlyOwner setMintSigner writes it; not paused, live owner"
  claims: "571fab35a3e4ba139c707821eba88770fa3fa22d77ee1ca98d37252896f24d6d"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: compare and setter re-read: publicMint reverts unless ecrecover equals slot 0x0f, onlyOwner setMintSigner rewrites it, the owner is a live EOA; the cited mint recovered the signer, all checks matched"
  claims: "571fab35a3e4ba139c707821eba88770fa3fa22d77ee1ca98d37252896f24d6d"
related: []
---

## What happens

This NFT contract, A Work In Progress, mints a token for the set price only with an authorization signed by its stored mint signer. If that signer's account takes real code, its signatures stop recovering and public mints fail; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xcd597eb99f10bc5f73af23f1b81e80bb0dc94d42#code) recovers the signer and reverts unless it equals the stored mint signer.
- A [recent mint](https://etherscan.io/tx/0x0a68000b4637f4db6d961c8f9ddf9a02a86a11ea4ffe977da0b8e8470569a0d0) succeeded with the mint signer's authorization.

## Reviewer notes

### Mechanism

Unverified bytecode. publicMint(address,string,bytes32,uint256,bytes) (selector 0xc7ce308f, payable) requires msg.value to equal the price in slot 0x0c, a non-zero recipient, a deadline not past, and an authorization id not yet used (mapping slot 0x12). It then loads the mint signer from slot 0x0f, hashes the arguments, recovers with the ecrecover precompile (STATICCALL to address 1 with all remaining gas, at 0x1ba9) and reverts InvalidAuthorization (0x2ce87eeb) unless the recovered address equals the mint signer. setMintSigner(address) (0xe84a9728) is guarded by onlyOwner (slot 9 equals caller, else OwnableUnauthorizedAccount) and writes slot 0x0f. At the block the owner is an EOA with 340 transactions, the mint signer is 0x997a1591…47c1 (no code, nonce 0), the contract is not paused, holds no ETH and has minted 36 tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the bytecode.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS (all remaining gas), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: a rated signature-rechecked finding: a mint authorization is redeemed in the same transaction that pays for it; a holder of an unused authorization has paid nothing, and authorizations carry a deadline.
- Ruled out: a dead owner: owner() is an EOA with nonce 340 that sent the latest mint, so setMintSigner can still be called.

### Questions

- Who holds the mint signer key 0x997a1591c150a9b6df3ff466a9d79f5d933947c1 (it has never sent a transaction); the action assumes the owner can coordinate the rotation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

---
id: contract-463f2dfc-rotate-signer-before-migrating
format: 2
title: NFT sale's signed mint stops if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the stored signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  code: bytecode
  code_url: https://etherscan.io/address/0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf36c34499493320c25a62ebc6bfb6a2292da2b90'
value:
  usd: 180
  whose: operator
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Have the owner replace the signer with setVerifySigner before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  has: 600d5490915073ffffffffffffffffffffffffffffffffffffffff16
  says: the signed mint loads storage slot 13 as the address the recovered signer must equal
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  has: 696e76616c69645f7369676e6174757265
  says: the code reverts with invalid_signature when the recovered address does not match
  for:
  - evidence-1
  - what
- id: store
  bytecode: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  has: 600d805473ffffffffffffffffffffffffffffffffffffffff8316
  says: setVerifySigner writes the new signer into storage slot 13
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-fn
  selector: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  fn: setVerifySigner(address)
  says: the code has setVerifySigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shop-signed
  selector: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  fn: shop(uint256,bytes)
  says: the code has the signed mint shop(uint256,bytes)
  for:
  - what
- id: shop-public
  selector: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  fn: shop(uint256)
  says: the code has the public mint shop(uint256)
  for:
  - what
- id: signer
  call: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  fn: verifySigner()(address)
  is: '0x9441ac38201d9249ae2568b5fa4dddd8f6850df7'
  says: the stored signer at the block
  for:
  - what
- id: signer-slot
  storage: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  slot: '0xd'
  is: '0x0000000000000000000000009441ac38201d9249ae2568b5fa4dddd8f6850df7'
  says: storage slot 13 holds the same signer, so slot 13 is the value the signed mint compares with
  for:
  - evidence-1
- id: signer-code
  code: '0x9441ac38201d9249ae2568b5fa4dddd8f6850df7'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  fn: owner()(address)
  is: '0xf36c34499493320c25a62ebc6bfb6a2292da2b90'
  says: the owner, who can call setVerifySigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xf36c34499493320c25a62ebc6bfb6a2292da2b90'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xf36c34499493320c25a62ebc6bfb6a2292da2b90'
  is: 63
  says: the owner has sent 63 transactions, so its key is live
  for:
  - action
  - evidence-2
  - justification
- id: delegated
  call: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  fn: delegatedAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no delegated address can call setVerifySigner at the block
  for:
  - notes
- id: closed
  call: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  fn: isClosed()(bool)
  is: false
  says: the current drop is not closed
  for:
  - notes
- id: public
  call: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  fn: isPublic()(bool)
  is: true
  says: the current drop's public mint, without a signature, is open
  for:
  - what
- id: minted
  call: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  fn: nextToken()(uint256)
  is: 357
  says: 357 tokens of the current drop are minted
  for:
  - notes
- id: max
  call: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  fn: maxTokens()(uint256)
  is: 579
  says: the current drop allows 579 tokens, so supply is left
  for:
  - notes
- id: no-1271
  bytecode: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: withdraw-guard
  bytecode: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  has: 600c5473ffffffffffffffffffffffffffffffffffffffff163314
  says: withdraw requires the caller to be the withdrawal address in storage slot 12
  for:
  - whose
- id: withdrawal
  call: '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  fn: withdrawalAddress()(address)
  is: '0xf36c34499493320c25a62ebc6bfb6a2292da2b90'
  says: the withdrawal address is the owner
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5'
  is: 100000000000000000
  says: the contract holds 0.1 ETH, which only the withdrawal address can take out
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-463f2dfc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the card leaves ''What the team can do'' empty; it should say: before the signer''s account
    takes code, have the owner call setVerifySigner with a key whose account stays without code (the card was edited
    after this answer)'
- who: reader-38, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT sale contract read from bytecode: the signed mint shop(uint256,bytes) compares
    the recovered signer with the stored signer (slot 13), an account without code, and reverts otherwise; no ERC-1271
    path; the live owner replaces it with setVerifySigner. The public mint is open at the block, so the signed path
    matters only if the owner closes it. A signer that takes real code stops signed mints until replaced: PQ-17,
    INFORMATIONAL (was LOW), liveness. Candidate on bytecode evidence; who holds the signer key is open. Refuter
    objection resolved by me: the author left the action empty because the key holder is unknown, but the owner
    can rotate the key whoever holds it; added the action for the owner, backed by the setter and owner checks.
    Refuter''s answer kept as refute-before-edit.json.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: compare/signer-slot tie the signed shop to stored slot 13; store, setter-fn and live owner (owner-code, owner-nonce) show it can be rotated; drop open (closed, minted, max)"
  claims: "091361def7c815cdaeb9022da573cd9c7999f734b893f75b13a556f5a893d1a3"
related: []
---

## What happens

This NFT sale mints to a buyer who brings an ECDSA signature from one stored signer; at the block its public mint without a signature is also open. If the signer's account takes real code, signed mints fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x463f2dfc885d0775dcfd72976ec08af9f4c5e8a5#code) compares the recovered address with the stored signer and reverts otherwise.
- setVerifySigner replaces the signer; the [owner](https://etherscan.io/address/0xf36c34499493320c25a62ebc6bfb6a2292da2b90) is an account without code that has sent 63 transactions.

## Reviewer notes

### Mechanism

shop(uint256,bytes) reads the current drop (drops[currentDropIndex]) and reverts 'closed' if the drop is closed. It hashes two of the drop's strings with msg.sender, applies the Ethereum signed-message prefix, recovers the signer with the ecrecover precompile (called with all remaining gas) and compares the result with storage slot 13, verifySigner; a mismatch reverts 'invalid_signature'. It then checks the drop's supply and per-address limits and the price, and mints. setVerifySigner writes slot 13; it is callable by the owner (slot 0) or by delegatedAddress (slot 14), which is zero at the block. shop(uint256) mints without a signature, but only while the drop's isPublic flag is set; setIsPublic can turn it off. withdraw sends ETH only when called by withdrawalAddress (slot 12), which is the owner. The code is unverified: the path was read from the disassembly at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and the only STATICCALL is the ecrecover call.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS, all remaining gas.
- Ruled out: a closed path: the current drop is not closed and 357 of 579 tokens are minted, so signed mints can still run.
- Ruled out: an unset or contract signer: verifySigner is set and its account has no code at the block.
- Ruled out: a dead setter: the owner is an account without code with nonce 63; delegatedAddress is zero.
- Ruled out: replays: the dossier lists none for this code family, so none is cited.

### Questions

- Who holds the verifySigner key 0x9441ac38201d9249ae2568b5fa4dddd8f6850df7 (the sale's team or a separate signing service)? Until that is known the card names no action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: token-2a478d7b-rotate-signer-before-migrating
format: 2
title: NFT mint vouchers stop working if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can replace the key first. Minting is paused.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a478d7b790346c7c4f19c223d368d1cf41c7a1e'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x2a478d7b790346c7c4f19c223d368d1cf41c7a1e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe0df109467001715658df05c95b10438e96b3616'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 127
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x2a478d7b790346c7c4f19c223d368d1cf41c7a1e'
  file: contracts/Token.sol
  lines:
  - 154
  - 155
  has: require(recoveredSigner == signer, "Unauthorized mint");
  says: the voucher signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x2a478d7b790346c7c4f19c223d368d1cf41c7a1e'
  file: contracts/Token.sol
  lines:
  - 68
  - 71
  has: _requireCallerIsContractOwner();
  says: setSigner lets the contract owner replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unpause
  source: '0x2a478d7b790346c7c4f19c223d368d1cf41c7a1e'
  file: contracts/Token.sol
  lines:
  - 92
  - 95
  has: _unpause();
  says: the owner can unpause minting
  for:
  - evidence-2
  - what
- id: setcap
  source: '0x2a478d7b790346c7c4f19c223d368d1cf41c7a1e'
  file: contracts/Supply.sol
  lines:
  - 14
  - 17
  has: _maxSupply = maxSupply_;
  says: the owner can change the supply cap
  for:
  - evidence-2
  - what
- id: signer
  call: '0x2a478d7b790346c7c4f19c223d368d1cf41c7a1e'
  fn: signer()(address)
  is: '0x6a1564e5a692f425917ec9177d2b440b9148771b'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0x6a1564e5a692f425917ec9177d2b440b9148771b'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x2a478d7b790346c7c4f19c223d368d1cf41c7a1e'
  fn: owner()(address)
  is: '0xe0df109467001715658df05c95b10438e96b3616'
  says: the contract owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0xe0df109467001715658df05c95b10438e96b3616'
  is: 107
  says: the owner is an account that has sent 107 transactions
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x2a478d7b790346c7c4f19c223d368d1cf41c7a1e'
  fn: paused()(bool)
  is: true
  says: minting is paused at the block
  for:
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x2a478d7b790346c7c4f19c223d368d1cf41c7a1e'
  fn: totalSupply()(uint256)
  is: 777
  says: 777 tokens exist
  for:
  - evidence-2
  - what
- id: cap
  call: '0x2a478d7b790346c7c4f19c223d368d1cf41c7a1e'
  fn: maxSupply()(uint256)
  is: 777
  says: the supply cap is 777, so it is reached
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x2a478d7b790346c7c4f19c223d368d1cf41c7a1e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call in the runtime code
  for:
  - notes
- id: minttx
  tx: '0x0e991f44f095eb1fbb34c9e8c1ccad08d87dc0cd074556bc7a12494d0d103c44'
  to: '0x2a478d7b790346c7c4f19c223d368d1cf41c7a1e'
  ok: true
  says: a voucher mint (selector 0x147224fb) that succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a478d7b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The NFT 0x2a478d7b mints a voucher only on an ECDSA signature from its
    one stored signer (Token.sol lines 148-157), with no ERC-1271 path; its owner, a live account, can replace the
    signer with setSigner first: PQ-17, INFORMATIONAL. Minting is paused and all 777 tokens exist at the block,
    but the owner can unpause and raise the cap, so the path is dormant, not closed. The refuter agreed with no
    objections. No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whenAuthorized requires ECDSA.recover == stored signer (Token.sol:154-155), setSigner rotates (68-71); card states paused and 777/777 cap read at block, both owner-reopenable"
  claims: "858c968e1fd809d02367cc1ffcc4cf0747a8ef3e94dc871f07ae7f2b0e06549f"
- who: "skylenet:T-01a2634b-b3f1-7685-a800-e7ef96381b10, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint recovers the voucher with ECDSA and requires the stored signer (Token.sol:154-155); setSigner is owner-only; paused with the cap reached and both setters read; no ERC-1271 selector"
  claims: "858c968e1fd809d02367cc1ffcc4cf0747a8ef3e94dc871f07ae7f2b0e06549f"
related: []
---

## What happens

This NFT collection lets buyers mint with a voucher that one stored signer key signs with ECDSA. Minting is paused and all 777 tokens exist; the owner can unpause and raise the cap. If the signer's account takes real code, vouchers fail until the owner replaces the key.

## Evidence

- [mint](https://etherscan.io/address/0x2a478d7b790346c7c4f19c223d368d1cf41c7a1e#code) recovers the voucher signer with ECDSA and requires the stored signer; setSigner lets the owner replace it.
- Minting is paused with 777 of 777 tokens minted; the [owner](https://etherscan.io/address/0xe0df109467001715658df05c95b10438e96b3616) can unpause and raise the cap.
- A past [mint](https://etherscan.io/tx/0x0e991f44f095eb1fbb34c9e8c1ccad08d87dc0cd074556bc7a12494d0d103c44) passed the voucher check.

## Reviewer notes

### Mechanism

mint (Token.sol, lines 54-66) runs the whenAuthorized modifier (lines 148-157): it hashes the MintRequest (account, mintLimit) with EIP-712, recovers the signer with OpenZeppelin ECDSA.recover and requires it to equal the stored signer. mint then requires the request's account to be the caller, enforces the per-account limit, and mints within maxSupply (Supply.sol, onlyInSupply). setSigner (lines 68-71) lets the contract owner replace the signer. At the block the contract is paused (constructor pauses it; unpause is owner-only, lines 92-95) and totalSupply equals maxSupply (777), so no voucher mint can succeed now; the owner, an account with no code and 107 transactions, can unpause and raise the cap with setMaxSupply (Supply.sol, lines 14-17). The stored signer has no code and has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: whenAuthorized only calls ECDSA.recover (lines 152-155), and the ERC-1271 selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a fixed gas amount for the recovery: OpenZeppelin ECDSA.recover uses Solidity's ecrecover, which forwards the gas available; nothing breaks under the change with nobody migrating.
- Ruled out: a path closed for good: pause and the full supply cap are both reopenable by the owner, a live account with no code.
- Ruled out: a direct path for buyers: ownerMint (OwnerMint.sol) lets only the owner mint without a voucher; buyers have no other path.
- Ruled out: the 127 calls in the 90 days to the block are setApprovalForAll (selector 0xa22cb465) on traded tokens, not voucher mints.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

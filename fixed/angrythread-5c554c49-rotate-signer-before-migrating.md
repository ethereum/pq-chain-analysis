---
id: angrythread-5c554c49-rotate-signer-before-migrating
format: 2
title: AngryThread's mint signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  name: AngryThread
  code: verified
  code_url: https://etherscan.io/address/0x5c554c49ade5429499f50c8e1a6bf12771e144b8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00883841bf81be514027614b072a588baf782c93'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the mint signer with setSignerAddress before that signer's account takes real code.
evidence_level: source
checks:
- id: erc721
  call: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0x80ac58cd'
  is: true
  says: the contract answers as an ERC-721 collection
  for:
  - what
- id: sig-check
  source: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  file: src/AngryThread.sol
  lines:
  - 130
  - 142
  has: signerAddress == keccak256(
  says: the recovered address is compared with the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: oz-ecrecover
  source: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 157
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {
  says: the library calls ecrecover and treats no address as an error
  for:
  - what
- id: oz-revert
  source: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 23
  - 33
  has: 'revert("ECDSA: invalid signature");'
  says: the library reverts when recovery fails, so the mint call reverts
  for:
  - what
- id: public-mint
  source: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  file: src/AngryThread.sol
  lines:
  - 112
  - 117
  has: if (!verifySignature(signature_, salePublicKey))
  says: a public mint needs a signature that verifies against the stored key
  for:
  - what
- id: whitelist-mint
  source: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  file: src/AngryThread.sol
  lines:
  - 97
  - 102
  has: if (!verifySignature(signature_, saleWhitelistKey))
  says: a whitelist mint needs a signature that verifies against the stored key
  for:
  - what
- id: wtf-mint
  source: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  file: src/AngryThread.sol
  lines:
  - 235
  - 245
  has: function WTFMint(uint256 quantity_) external
  says: the mint paid in WTF checks no signature
  for:
  - what
- id: setter
  source: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  file: src/AngryThread.sol
  lines:
  - 348
  - 351
  has: function setSignerAddress(address signerAddress_) public onlyOwner
  says: only the owner can replace the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  fn: owner()(address)
  is: '0x00883841bf81be514027614b072a588baf782c93'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x00883841bf81be514027614b072a588baf782c93'
  is: empty
  says: the owner is an account, not a contract
  for:
  - notes
- id: owner-nonce
  nonce: '0x00883841bf81be514027614b072a588baf782c93'
  min: 1
  says: the owner has sent transactions, so it can still call
  for:
  - evidence-3
- id: signer
  call: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  fn: signerAddress()(address)
  is: '0x60ee5aaa2ef54bef9e85d4a28a26e51af7bb7194'
  says: the stored signer key
  for:
  - action
  - evidence-2
- id: signer-code
  code: '0x60ee5aaa2ef54bef9e85d4a28a26e51af7bb7194'
  is: empty
  says: the signer is an account without real code
  for:
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0x60ee5aaa2ef54bef9e85d4a28a26e51af7bb7194'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: phase
  call: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  fn: saleState()(uint8)
  is: 2
  says: the sale is in its public phase, so whitelist mints are closed
  for:
  - what
- id: supply
  call: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  fn: totalSupply()(uint256)
  is: 5082
  says: 5,082 tokens exist at the block
  for:
  - evidence-3
  - what
- id: cap
  call: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  fn: maxSupply()(uint256)
  is: 5000
  says: the public cap is 5,000
  for:
  - evidence-3
  - what
- id: sold-out
  source: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  file: src/AngryThread.sol
  lines:
  - 112
  - 128
  has: if (totalSupply() + quantity_ > maxSupply) revert PublicSoldOut();
  says: a public mint reverts while supply is over the cap
  for:
  - what
- id: reopen-phase
  source: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  file: src/AngryThread.sol
  lines:
  - 337
  - 340
  has: function setSaleState(uint256 saleState_) external onlyOwner
  says: the owner can switch the sale phase
  for:
  - what
- id: reopen-cap
  source: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  file: src/AngryThread.sol
  lines:
  - 366
  - 368
  has: function setMaxSupply(uint256 maxSupply_) public onlyOwner
  says: the owner can raise the public cap
  for:
  - what
- id: reserve
  source: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  file: src/AngryThread.sol
  lines:
  - 144
  - 146
  has: function reserve(address to_, uint256 amount_) external onlyOwner
  says: the owner can mint without any signature
  for:
  - notes
- id: in-use
  tx: '0x0bbd972f34a75e81c968c0219f29032135d061b43536bbb05a2bb155e2c4b700'
  to: '0x5c554c49ade5429499f50c8e1a6bf12771e144b8'
  ok: true
  says: 'the contract is still called: an approval succeeded'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5c554c49, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AngryThread''s public and whitelist mints compare the ECDSA recovery with the stored signerAddress,
    and setSignerAddress is owner-only (owner a live EOA, nonce 86). INFORMATIONAL, PQ-17: nothing fails unless
    the signer''s account takes real code, and the owner can replace it first. The sale is dormant at the block
    (5,082 supply against a 5,000 cap, phase PUBLIC) and the owner can raise the cap or switch phase, so it is dormant
    rather than closed. A third mint checks no signature, so the collection does not depend on the signer alone,
    which the card says. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The public and whitelist mints compare the recovery with the stored signerAddress, which setSignerAddress replaces for the owner; the sale is dormant and reopenable and a third mint needs no signature. PQ-17 and INFORMATIONAL fit."
  claims: "32d2a20b814d3439a7100edbafa024ed3f25773b4898fec7da6c89f1fc4d6ec1"
related: []
---

## What happens

AngryThread is an NFT collection; its public and whitelist mints need an ECDSA signature from a stored signer key, a WTF-paid mint needs no signature. If that key's account takes real code, those mints revert until the owner stores another key. The public sale is sold out; the owner can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0x5c554c49ade5429499f50c8e1a6bf12771e144b8#code) recovers each mint signature with ECDSA and compares it with signerAddress; only the owner's setSignerAddress replaces it.
- The stored signer is [0x60ee5aaA2EF54BeF9E85d4a28a26e51af7BB7194](https://etherscan.io/address/0x60ee5aaA2EF54BeF9E85d4a28a26e51af7BB7194), an account with no code; an EIP-7702 delegation still recovers, real code stops it.
- The [owner](https://etherscan.io/address/0x00883841bf81be514027614b072a588baf782c93) has sent transactions and can replace the signer; the sale is sold out, 5,082 tokens against a cap of 5,000.

## Reviewer notes

### Mechanism

`publicMint` and `whitelistMint` call `verifySignature`, which hashes `msg.sender` with the phase name, recovers the signer with OpenZeppelin's `ECDSA.recover` and compares it with the stored `signerAddress`. `setSignerAddress` (onlyOwner) writes that address, with no timelock or other guard. A recovery that returns no address is an error in the library, so the mint reverts. Under EIP-8151 the precompile returns no address once the recovered account has real code; an EIP-7702 delegation still recovers. At block 26,438,999 the signer is an account without code (nonce 0), the owner is an account without code (nonce 86), the sale is in its public phase, and totalSupply is 5,082 against maxSupply 5,000, so public mints revert with PublicSoldOut and whitelist mints with InvalidSaleState; the owner can raise the cap or switch the phase. A third mint, WTFMint, burns WTF and checks no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery is the library's plain ecrecover call (ECDSA.sol line 152) and no gas operand appears in the contract's source, so no fixed amount can fail on activation day.
- Ruled out: signature checked later: every signature is checked in the same call that mints; no signature another party holds is checked again, so this is not the re-checked-signature root issue.
- Ruled out: own signature: the recovered address is the contract's stored signer, not the caller, so the minter's own signature is not involved.
- Ruled out: signed shortcut: the minter has no signed path beside a direct one; the key holder is the operator, and its authorisation has no direct-call form (only the owner's reserve mints without a signature).
- Ruled out: ERC-1271: verifySignature only compares a recovered address with the stored signer and never asks an account for its signature.
- Ruled out: the msg.sender == tx.origin gate on the mints is not filed on its own: an account with code sends its own frame transaction and passes it.
- Ruled out: dormant, not closed: public mints revert at the cap (5,082 against 5,000) and the sale is in its public phase, so whitelist mints revert; the owner, an account with no code and a nonce of 86, can raise the cap and switch the phase, so the signed path can reopen.
- Ruled out: the WTF-paid mint needs no signature (lines 235-245), so the collection does not depend on the signer alone.
- Ruled out: one address: the code runs at this address alone (one verified copy, no proxy), and the address is still called (an approval succeeded at block 26,180,069).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

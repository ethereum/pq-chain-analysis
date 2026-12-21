---
id: uaunits-e43dc137-rotate-signer-before-migrating
format: 2
title: UAUnits list mints stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe43dc1371ca3382ffd9b1befb149f6a7504fd2d1'
  name: UAUnits
  code: verified
  code_url: https://etherscan.io/address/0xe43dc1371ca3382ffd9b1befb149f6a7504fd2d1#code
  copies: 2
  family: 74d1800e12c540c002bc542a42311de8
  upgradeable: 'no'
  admin: '0x7b97fd894b7bbdb0e9bf9bf23d6065049ac4c71c'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignerAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: sig
  source: '0xe43dc1371ca3382ffd9b1befb149f6a7504fd2d1'
  file: contracts/Utils/Signature.sol
  lines:
  - 16
  - 25
  has: .recover(signature);
  says: verifySignature compares the ECDSA-recovered address of the caller's signed message with the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: wl
  source: '0xe43dc1371ca3382ffd9b1befb149f6a7504fd2d1'
  file: contracts/Bearz.sol
  line: 204
  has: if (!verifySignature(signature_, 0)) revert InvalidSignature();
  says: whitelistMint reverts unless the signature is the signer's
  for:
  - what
- id: setter
  source: '0xe43dc1371ca3382ffd9b1befb149f6a7504fd2d1'
  file: contracts/Bearz.sol
  lines:
  - 171
  - 175
  has: function setSignerAddress(
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  source: '0xe43dc1371ca3382ffd9b1befb149f6a7504fd2d1'
  file: contracts/ERC/ERC173.sol
  line: 28
  has: if (_msgSender() != owner()) revert NotAnOwner();
  says: owner-only functions are called by the owner account itself, with no signature
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xe43dc1371ca3382ffd9b1befb149f6a7504fd2d1'
  file: contracts/Bearz.sol
  lines:
  - 333
  - 337
  has: function withdraw(address _address, uint256 _amount) external onlyOwner {
  says: the mint proceeds are withdrawn by the owner only
  for:
  - whose
- id: signer
  call: '0xe43dc1371ca3382ffd9b1befb149f6a7504fd2d1'
  fn: signerAddress()(address)
  is: '0x7b97fd894b7bbdb0e9bf9bf23d6065049ac4c71c'
  says: the stored signer at the block
  for:
  - action
  - evidence-2
  - what
  - whose
- id: owner
  call: '0xe43dc1371ca3382ffd9b1befb149f6a7504fd2d1'
  fn: owner()(address)
  is: '0x7b97fd894b7bbdb0e9bf9bf23d6065049ac4c71c'
  says: the owner at the block is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: ownercode
  code: '0x7b97fd894b7bbdb0e9bf9bf23d6065049ac4c71c'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x7b97fd894b7bbdb0e9bf9bf23d6065049ac4c71c'
  is: 20
  says: the signer and owner account has sent 20 transactions, so it is live
  for:
  - evidence-2
- id: privoff
  call: '0xe43dc1371ca3382ffd9b1befb149f6a7504fd2d1'
  fn: privateListMintsActive()(bool)
  is: false
  says: list mints are closed at the block
  for:
  - what
- id: no1271
  selector: '0xe43dc1371ca3382ffd9b1befb149f6a7504fd2d1'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e43dc137, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UAUnits: list mints accept only an ECDSA signature from one stored key, no ERC-1271 path; the
    key and the owner are the same live account, which can replace it with setSignerAddress and reopen the list
    mints (closed at the block). A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17).
    whose operator backed (owner-only withdraw). Refuter agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "24c1a6f80a4437222cb62b6188e7a7d77f5d945dc173ab45c5a3069fd886f43f"
related: []
---

## What happens

UAUnits sells its list mints only to callers with an ECDSA signature from one stored signer, which is also its owner. If that account takes real code, those mints refuse every signature until the owner sets a new signer. List mints are closed at the block.

## Evidence

- [verifySignature](https://etherscan.io/address/0xe43dc1371ca3382ffd9b1befb149f6a7504fd2d1#code) compares the ECDSA-recovered address with signerAddress; setSignerAddress lets the owner replace it.
- The [signer and owner](https://etherscan.io/address/0x7b97fd894b7bbdb0e9bf9bf23d6065049ac4c71c) are one account, which has no code at the block.

## Reviewer notes

### Mechanism

whitelistMint, allowlistMint, allowlistMintWithGift and receiveGift call verifySignature (Signature.sol lines 16-25), which hashes the caller, the mint type and the contract, recovers the signature with the ECDSA library (ecrecover, ECDSA.sol line 164) and compares the result with the stored signerAddress. A failed match reverts with InvalidSignature. setSignerAddress (UAUnits lines 171-175, Signature lines 27-30) is onlyOwner and replaces the signer. At the block the signer and the owner are the same account without code (nonce 20). privateListMintsActive and publicMintActive are false, so the sale is closed; the owner can reopen it with setPrivateListMintsState. publicMint and the owner's batchMint mint without a signature. Under EIP-8151, once the signer account has real code, recovery returns nothing and every signed mint reverts until the owner sets a new signer. Paid mint ETH stays in the contract until the owner withdraws it (withdraw, onlyOwner), so the sale is the operator's.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no isValidSignature selector 0x1626ba7e, and verifySignature only compares the recovered address.
- Ruled out: a break with nobody migrating: recovery goes through Solidity's ecrecover, which forwards all remaining gas; the scan found no fixed gas constant.
- Ruled out: a closed path: the owner is an account without code that has sent transactions and can reopen list mints and replace the signer.
- Ruled out: the other address running this code (the family has 2) is not judged here; it needs its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

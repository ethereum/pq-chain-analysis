---
id: indeliblegenerative-1050aead-rotate-signer-before-migrating
format: 2
title: NFT signed mint stops if its signer key moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Signed mints work until the signer key moves to real code; the security contract's admin can replace
  that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1050aeada3f1dcd585c75d4a6ba51afb1a1d2830'
  name: IndelibleGenerative
  code: verified
  code_url: https://etherscan.io/address/0x84ea4579f4a2be0017fe971521d0665dc1b1cf4b#code
  proxy_of: '0x84ea4579f4a2be0017fe971521d0665dc1b1cf4b'
  copies: 35
  family: f75faeab06448d714b2dd8885e33041d
  upgradeable: 'no'
  admin: '0xaf2ab6d0e8f69656e7c8c967351de32f0d60fe76'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress on the security contract before moving the signer key's account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x84ea4579f4a2be0017fe971521d0665dc1b1cf4b'
  file: contracts/indeliblelabs/IndelibleGenerative.sol
  line: 382
  has: return ecrecover(hashedMessage, signature.v, signature.r, signature.s);
  says: verifySignature recovers the signer with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x84ea4579f4a2be0017fe971521d0665dc1b1cf4b'
  file: contracts/indeliblelabs/IndelibleGenerative.sol
  lines:
  - 356
  - 358
  has: if (verifySignature(messageHash, signature) != signerAddress) { revert NotAuthorized(); }
  says: signatureMint reverts unless the recovered address is the security contract's signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-read
  source: '0x84ea4579f4a2be0017fe971521d0665dc1b1cf4b'
  file: contracts/indeliblelabs/IndelibleGenerative.sol
  line: 354
  has: address signerAddress = securityContract.signerAddress();
  says: the signer is read from the security contract at each mint
  for:
  - evidence-1
- id: sec-slot
  storage: '0x1050aeada3f1dcd585c75d4a6ba51afb1a1d2830'
  slot: '0x101'
  is: '0x00000000000000000000000048c20f5d4839592d553186a2af4181a915dd3112'
  says: this collection's indelibleSecurity is 0x48c20f5d4839592d553186a2af4181a915dd3112
  for:
  - what
- id: signer
  call: '0x48c20f5d4839592d553186a2af4181a915dd3112'
  fn: signerAddress()(address)
  is: '0xf07e93d235a949fd8d48830c0bb534f90c806c63'
  says: the security contract names 0xf07e93d235a949fd8d48830c0bb534f90c806c63 as signer
  for:
  - what
- id: signer-code
  code: '0xf07e93d235a949fd8d48830c0bb534f90c806c63'
  is: empty
  says: the signer account has no code at the block, so it can sign today
  for:
  - notes
- id: setter-sel
  selector: '0x48c20f5d4839592d553186a2af4181a915dd3112'
  fn: updateSignerAddress(address)
  says: the security contract has updateSignerAddress(address)
  for:
  - action
  - evidence-2
  - justification
- id: setter-body
  bytecode: '0x48c20f5d4839592d553186a2af4181a915dd3112'
  has: 6000610274816102e5565b50600180546001600160a01b0319166001600160a01b0392909216919091179055
  says: the setter checks role 0 (DEFAULT_ADMIN_ROLE) and writes the address argument into slot 1, the signer
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x48c20f5d4839592d553186a2af4181a915dd3112'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x29fbb84b835f892eba2d331af9278b74c595edf1'
  is: true
  says: 0x29fbb84b835f892eba2d331af9278b74c595edf1 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin-live
  nonce: '0x29fbb84b835f892eba2d331af9278b74c595edf1'
  min: 70
  says: the admin account has sent at least 70 transactions
  for:
  - notes
- id: public-gate
  source: '0x84ea4579f4a2be0017fe971521d0665dc1b1cf4b'
  file: contracts/indeliblelabs/IndelibleGenerative.sol
  lines:
  - 284
  - 289
  has: (settings.mintStart == 0 || settings.mintStart >= block.timestamp)
  says: the public mint opens once mintStart has passed, with no signature
  for:
  - what
- id: settings
  call: '0x1050aeada3f1dcd585c75d4a6ba51afb1a1d2830'
  fn: settings()(uint256,uint256,uint256,bool,string,string)
  is:
  - 151
  - 10000000000000000
  - 1742690160
  - false
  - On-chain Pokémon by espress0
  - ''
  says: mintStart is 1742690160, before the block's time 1794969479
  for:
  - what
- id: supply
  call: '0x1050aeada3f1dcd585c75d4a6ba51afb1a1d2830'
  fn: totalSupply()(uint256)
  is: 2
  says: 2 tokens exist
  for:
  - what
- id: max
  call: '0x1050aeada3f1dcd585c75d4a6ba51afb1a1d2830'
  fn: maxSupply()(uint256)
  is: 151
  says: the supply cap is 151
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1050aead, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IndelibleGenerative''s signatureMint accepts a mint only when ecrecover returns the signer its
    security contract names; that contract''s admin (a live key) can replace it: INFORMATIONAL under PQ-17 (was
    LOW). Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signatureMint (IndelibleGenerative.sol:354-358) compares plain ecrecover (line 382) to the security contract's signer; node shows signer codeless, live admin role, updateSignerAddress present"
  claims: "ed5f66ed6066734e45e1cab297f907689b16a947dc6e5d77333d8edd45a5ae3c"
related: []
---

## What happens

This NFT collection mints at a signed price and quantity when the signature recovers to the signer its security contract names. If that key moves to real code, signed mints fail; an EIP-7702 delegation keeps working. The public mint needs no signature and is open: 2 of 151 tokens are minted.

## Evidence

- [signatureMint](https://etherscan.io/address/0x84ea4579f4a2be0017fe971521d0665dc1b1cf4b#code) recovers the signature with ecrecover and reverts unless it matches the security contract's signerAddress.
- The [security contract](https://etherscan.io/address/0x48c20f5d4839592d553186a2af4181a915dd3112#code) lets its admin role replace the signer with updateSignerAddress.

## Reviewer notes

### Mechanism

This address is a minimal clone of IndelibleGenerative. signatureMint (lines 330-373) hashes nonce, contract, caller, quantity, limit, price and fee, reads signerAddress() from the stored indelibleSecurity contract (slot 257: 0x48c2...3112, set only in initialize, line 114), and reverts NotAuthorized unless verifySignature (lines 375-383, plain ecrecover over the eth_sign prefix) returns that address. The nonce must be a block within signatureLifespan (40 blocks, slot 263) and above the caller's last, so each signature is fresh and used at once. The security contract (unverified bytecode, AccessControl) returns the signer from slot 1 (0xF07e...6C63, an account with no code and nonce 0); updateSignerAddress (0x8fa2a9f0) checks DEFAULT_ADMIN_ROLE and writes slot 1. 0x29fb...edf1, an account without code that has sent 70 transactions, holds that role. The collection's owner cannot change which security contract it uses. Beside the signed path, mint/airdrop (lines 284-316) mint at the public price once mintStart has passed, which it has.

### Checks

- Header facts: this address alone, at block 26,438,999; 35 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verifySignature only calls ecrecover (lines 375-383).
- Ruled out: a signature another party holds and acts on later: the nonce window is 40 blocks and the signature is checked in the same call that mints.
- Ruled out: the path closed: the security contract returns a signer with no code, mintStart has passed and 2 of 151 tokens are minted, so signed mints are possible at the block.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover that forwards all gas.
- Ruled out: copies: 35 addresses run this code; this card is about this address only, and the dossier lists no copies by address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

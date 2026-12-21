---
id: bonkapes-ee4da252-rotate-signer-before-migrating
format: 2
title: Presale minting stops accepting its signer if that account takes real code
status: candidate
severity: INFORMATIONAL
justification: A presale signer with real code stops counting; the owner can replace it, and public mint is open.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee4da25246bb2a22cee5dd7a9a28b4600672f4eb'
  name: BonkApes
  code: verified
  code_url: https://etherscan.io/address/0xee4da25246bb2a22cee5dd7a9a28b4600672f4eb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf9a48de65d5d89469f22f4456818c9bbe66d0147'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
evidence_level: source
checks:
- id: recover
  source: '0xee4da25246bb2a22cee5dd7a9a28b4600672f4eb'
  file: BonkApes.sol
  lines:
  - 353
  - 354
  has: messageHash.toEthSignedMessageHash().recover(signature)
  says: the presale signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xee4da25246bb2a22cee5dd7a9a28b4600672f4eb'
  file: BonkApes.sol
  line: 392
  has: verifySignerAddress(messageHash, signature),
  says: presaleMint requires the signature to pass before minting
  for:
  - evidence-1
  - what
- id: setter
  source: '0xee4da25246bb2a22cee5dd7a9a28b4600672f4eb'
  file: BonkApes.sol
  lines:
  - 336
  - 342
  has: presaleSignerAddress = _presaleSignerAddress;
  says: setPresaleSignerAddress stores a new presale signer
  for:
  - evidence-2
  - justification
  - what
- id: setter-owner
  source: '0xee4da25246bb2a22cee5dd7a9a28b4600672f4eb'
  file: BonkApes.sol
  line: 338
  has: onlyOwner
  says: only the owner can call the setter
  for:
  - notes
- id: public-fn
  source: '0xee4da25246bb2a22cee5dd7a9a28b4600672f4eb'
  file: BonkApes.sol
  lines:
  - 253
  - 259
  has: require(isPublicSaleActive, "PUBLIC_SALE_IS_NOT_ACTIVE");
  says: mint needs no signature, only an active public sale
  for:
  - what
- id: signer-slot
  storage: '0xee4da25246bb2a22cee5dd7a9a28b4600672f4eb'
  slot: '0xd'
  is: '0x0000000000000000000000000820449345e0be662a442fe191fecb237ce7a9d3'
  says: the stored presale signer is 0x0820449345e0be662a442fe191fecb237ce7a9d3
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x0820449345e0be662a442fe191fecb237ce7a9d3'
  is: empty
  says: the presale signer has no code at the block
  for:
  - evidence-1
  - what
- id: owner
  call: '0xee4da25246bb2a22cee5dd7a9a28b4600672f4eb'
  fn: owner()(address)
  is: '0xF9a48dE65d5D89469F22F4456818C9bBe66D0147'
  says: the owner is 0xF9a4…0147
  for:
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xf9a48de65d5d89469f22f4456818c9bbe66d0147'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
  - what
- id: presale-on
  call: '0xee4da25246bb2a22cee5dd7a9a28b4600672f4eb'
  fn: isPresaleActive()(bool)
  is: 'true'
  says: the presale is active at the block
  for:
  - what
- id: public-on
  call: '0xee4da25246bb2a22cee5dd7a9a28b4600672f4eb'
  fn: isPublicSaleActive()(bool)
  is: 'true'
  says: the public sale is active at the block
  for:
  - justification
  - what
- id: price-pre
  call: '0xee4da25246bb2a22cee5dd7a9a28b4600672f4eb'
  fn: presalePrice()(uint256)
  is: '0'
  says: the presale price is zero
  for:
  - what
- id: price-pub
  call: '0xee4da25246bb2a22cee5dd7a9a28b4600672f4eb'
  fn: publicPrice()(uint256)
  is: '5550000000000000'
  says: the public price is 0.00555 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ee4da252, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty although the owner can replace the signer with setPresaleSignerAddress; the
    card should say to keep the signer an account without code, or to call setPresaleSignerAddress with a new key
    if it takes code'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Presale minting stops accepting its signer if that account takes real code. BonkApes lets buyers
    mint in its presale with a signature from a stored presale signer, which the owner can replace. If that signer''s
    account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Presale mints cost
    nothing; public minting is open at 0.00555 ETH each. INFORMATIONAL PQ-17 (candidate), kept from the old entry.
    Refuter disagree, objections kept as the reader''s notes, none a failing part: action: left empty although the
    owner can replace the signer with setPresaleSignerAddress; the card should say to keep the signer an account
    without code, or to call setPresaleSignerAddress with a new key if it takes code.'
related: []
---

## What happens

BonkApes lets buyers mint in its presale with a signature from a stored presale signer, which the owner can replace. If that signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Presale mints cost nothing; public minting is open at 0.00555 ETH each.

## Evidence

- [presaleMint](https://etherscan.io/address/0xee4da25246bb2a22cee5dd7a9a28b4600672f4eb#code) recovers the signature with ECDSA and compares it with the stored signer, an account without code.
- [setPresaleSignerAddress](https://etherscan.io/address/0xee4da25246bb2a22cee5dd7a9a28b4600672f4eb#code) lets the owner, an account without code, replace the signer.

## Reviewer notes

### Mechanism

presaleMint (BonkApes.sol lines 360-401) requires isPresaleActive and the message hash of msg.sender and maximumAllowedMints, then verifySignerAddress (lines 347-355) compares presaleSignerAddress with the ECDSA recovery of the signature. The signer sits in storage slot 13. setPresaleSignerAddress (lines 336-342) replaces it, onlyOwner. Nothing asks the signer through ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verifySignerAddress has none (lines 347-355).
- Ruled out: a fixed gas amount for the recovery: the code uses OpenZeppelin ECDSA.recover, and the dossier scan shows no constant-gas call (ec_gas_const null).
- Ruled out: a closed path: presale is active at the block and the owner can reopen it; the signed path was last seen recovering this signer in 2023, and the two calls of the last 90 days were transfers, not presale mints.
- Ruled out: who holds the presale signer key: nothing on chain or in the source shows it (a HeyMint launchpad comment is the only lead), so the action is left empty.

### Questions

- Who holds the presale signer key 0x0820449345e0be662a442fe191fecb237ce7a9d3? The source and chain do not say.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.

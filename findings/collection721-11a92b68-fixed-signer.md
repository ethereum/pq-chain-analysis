---
id: collection721-11a92b68-fixed-signer
format: 2
title: Minting stops if the platform signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x11a92b68a8516f52beabf1db6b3b6de48046672c'
  name: Collection721
  code: verified
  code_url: https://etherscan.io/address/0x11a92b68a8516f52beabf1db6b3b6de48046672c#code
  copies: 5
  family: '926f1712d58505ae881fcc9f4ddfe9e2'
  upgradeable: 'no'
  admin: '0xdc2b89fd2f87ef828b32e460908019a0d1f9bbd6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the platform signing key off real code; this contract cannot replace it, so moving it means a new collection.
evidence_level: source
checks:
- id: ecdsa
  source: '0x11a92b68a8516f52beabf1db6b3b6de48046672c'
  file: contracts/Collection721.sol
  lines:
  - 181
  - 188
  has: .recover(signature) == msgSigner,
  says: the mint signature is recovered with ECDSA and must equal the stored msgSigner
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x11a92b68a8516f52beabf1db6b3b6de48046672c'
  file: contracts/Collection721.sol
  lines:
  - 192
  - 204
  has: onlyPlatformSigned(message, signature)
  says: mint always runs the platform signature check
  for:
  - evidence-1
  - what
- id: setonce
  source: '0x11a92b68a8516f52beabf1db6b3b6de48046672c'
  file: contracts/Collection721.sol
  line: 52
  has: msgSigner = _msgSigner;
  says: the constructor sets msgSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setters
  source: '0x11a92b68a8516f52beabf1db6b3b6de48046672c'
  file: contracts/Collection721.sol
  lines:
  - 70
  - 72
  has: saleConfigsRoot = _saleConfigRoot;
  says: updateSaleConfigRoot, named earlier as the rotation, writes the sale config root, not the signer
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x11a92b68a8516f52beabf1db6b3b6de48046672c'
  fn: msgSigner()(address)
  is: '0xdaa503bb46582a30cbbb8fa9ac2288744781cf1d'
  says: the platform signer at the block
  for:
  - action
  - what
- id: signercode
  code: '0xdaa503bb46582a30cbbb8fa9ac2288744781cf1d'
  is: empty
  says: the signer's account has no code at the block, so it signs today
  for:
  - notes
- id: owner
  call: '0x11a92b68a8516f52beabf1db6b3b6de48046672c'
  fn: owner()(address)
  is: '0xdc2b89fd2f87ef828b32e460908019a0d1f9bbd6'
  says: the owner that can set a new sale config root
  for:
  - what
- id: ownernonce
  nonce: '0xdc2b89fd2f87ef828b32e460908019a0d1f9bbd6'
  is: 22
  says: the owner has sent transactions, a live key
  for:
  - what
- id: root
  call: '0x11a92b68a8516f52beabf1db6b3b6de48046672c'
  fn: saleConfigsRoot()(bytes32)
  is: '0xf19937722b82636525ecae227acdd99c118efb750dd7344e5394e1e285d771f7'
  says: a sale config root is set at the block
  for:
  - what
- id: minted
  call: '0x11a92b68a8516f52beabf1db6b3b6de48046672c'
  fn: tokenId()(uint256)
  is: 3
  says: the next token id is 3; ids start at 1, so two tokens are minted
  for:
  - what
- id: no1271
  bytecode: '0x11a92b68a8516f52beabf1db6b3b6de48046672c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: no1271oz
  bytecode: '0x11a92b68a8516f52beabf1db6b3b6de48046672c'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the code
  for:
  - notes
- id: minttx
  tx: '0x6cd77c7c00497086f516a1b690ecf1d21ac68ff1c15b6f37df7de0258b367ff7'
  to: '0x11a92b68a8516f52beabf1db6b3b6de48046672c'
  ok: true
  says: a signed mint that succeeded
  for:
  - notes
- id: minted2022
  call: '0x11a92b68a8516f52beabf1db6b3b6de48046672c'
  fn: tokenId()(uint256)
  is: 3
  at: 15685488
  says: the token counter already stood at 3 in October 2022, as it does at the card's block
  for:
  - what
- id: "who-sends"
  source: "0x11a92b68a8516f52beabf1db6b3b6de48046672c"
  file: "contracts/Collection721.sol"
  line: 207
  has: "_mint(msg.sender, tokenId + i);"
  says: "mint acts for its sender: minters send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-11a92b68, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card speaks as if minting were running; it should state the mint has been dormant
    since October 2022 (no mint since block 15,685,488) and that the live owner can open a new sale. (the card was
    edited after this answer)'
- who: reader-74, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Collection721 (verified): every mint runs an ECDSA check against msgSigner (lines 181-204), which
    only the constructor writes (line 52). No function replaces it, the address is not a proxy, and there is no
    ERC-1271 path. So this is a fixed-signer notice (PQ-17, fixed-signer), INFORMATIONAL, moved from rotate-signer-before-migrating;
    the earlier lead''s updateSaleConfigRoot writes only the sale root. The refuter agreed on the pattern but objected
    that the card read as if minting ran. I corrected what-2: the token counter was already 3 in October 2022 (checked
    at block 15,685,488) and still is, and the live owner can open a new sale through the sale root. Four other
    addresses run this code.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Collection721.sol 181-188 requires ECDSA recover == msgSigner, set only in constructor (line 52); setters never touch it; owner EOA nonce 22 can set a new sale root; tokenId 3 since Oct 2022"
  claims: "7111e6587799fafc041b4f83df4c671e7ae0c80b708b535a591834e77922b22b"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every mint needs a constructor-set platform signer, no setter; owner can open sales; refused act is a mint; nothing held behind it; checks ok"
  claims: "a0e88c71809f4c1788ad8731da6886531517200b3d9278f1eb45d8990d828285"
related: []
---

## What happens

Every mint of this NFT collection needs an ECDSA signature from one platform key, set at deployment; no function replaces it. If that key's account takes real code, every mint fails. Minters cannot make it vouch. Nothing was minted since October 2022, but the owner can open a new sale.

## Evidence

- [mint](https://etherscan.io/address/0x11a92b68a8516f52beabf1db6b3b6de48046672c#code) requires a signature that recovers to msgSigner, which only the constructor sets.

## Reviewer notes

### Mechanism

mint (lines 192-215) runs onlyValidMint (sale config proved against saleConfigsRoot) and onlyPlatformSigned (lines 181-190), which requires ECDSA.recover of the eth-signed hash of the message to equal msgSigner. msgSigner (line 34) is written only in the constructor (line 52); the owner-only setters (lines 58-96) change reveal time, wallet cap, base URI, sale config root and fee address, never the signer. The contract is not a proxy. At the block msgSigner is 0xdaa503bb...cf1d, an account with no code and nonce 0; the owner 0xdc2b89fd...bbd6 is an EOA with nonce 22 and saleConfigsRoot is set, so the owner can open new sales and the path is not closed for good. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path: the runtime code holds neither 0x1626ba7e nor the shifted 0x0b135d3f; recovery compares the address only.
- Ruled out: a direct path: mint always runs onlyPlatformSigned and the owner has no mint function.
- Ruled out: a rotation path, as the earlier note claimed: updateSaleConfigRoot replaces the sale config root, not msgSigner; no function writes msgSigner after the constructor.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA uses Solidity's ecrecover, which forwards the gas available; no replay is listed for this code.
- Ruled out: path closed: saleConfigsRoot is non-zero and the owner is a live EOA that can set a new root, so the signed path can be reopened.
- Ruled out: the four other addresses running this code were not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

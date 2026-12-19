---
id: iamslothmintcontroller-0ef1a689-rotate-signer-before-migrating
format: 2
title: IAMSLOTH mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ef1a6895db08bc3621c377993ac068693169256'
  name: IAMSLOTHMintController
  code: verified
  code_url: https://etherscan.io/address/0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46#code
  proxy_of: '0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46'
  copies: 2
  family: 6f68592849b9cb69367d97f542c9cf48
  upgradeable: 'yes'
  admin: '0xa5cde8d63c40aecb968b16cea1a921bdf9876c52'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setDesignatedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46'
  file: contracts/utils/WhiteListSigner.sol
  line: 58
  has: return ECDSAUpgradeable.recover(digest, _whitelist.signature);
  says: a pass is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46'
  file: contracts/IAMSLOTHMintController.sol
  line: 208
  has: require(getSigner(_whitelist) == designatedSigner, "!Signer");
  says: the list mint requires the recovered address to be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46'
  file: contracts/IAMSLOTHMintController.sol
  lines:
  - 304
  - 307
  has: function setDesignatedSigner(address _signer) external onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0ef1a6895db08bc3621c377993ac068693169256'
  fn: designatedSigner()(address)
  is: '0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6'
  is: empty
  says: the signer's account has no code yet
  for:
  - what
- id: owner
  call: '0x0ef1a6895db08bc3621c377993ac068693169256'
  fn: owner()(address)
  is: '0x68669fbc8c551a639a5d64ba571808589cf52094'
  says: the owner that can call the setters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x68669fbc8c551a639a5d64ba571808589cf52094'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x68669fbc8c551a639a5d64ba571808589cf52094'
  is: 39
  says: the owner has sent 39 transactions
  for:
  - action
  - justification
- id: wl-window
  call: '0x0ef1a6895db08bc3621c377993ac068693169256'
  fn: WL()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1682431200
  - 1682436600
  - 2
  - 3369
  - 39000000000000000
  says: the list sale window ended on 2023-04-25
  for:
  - what
- id: pb-window
  call: '0x0ef1a6895db08bc3621c377993ac068693169256'
  fn: PB()(uint256,uint256,uint256,uint256,uint256)
  is:
  - 1682436600
  - 1691076600
  - 500
  - 3453
  - 20000000000000000
  says: the public sale window ended in August 2023
  for:
  - what
- id: max
  call: '0x0ef1a6895db08bc3621c377993ac068693169256'
  fn: maxSupply()(uint256)
  is: 2769
  says: the controller's supply cap
  for:
  - what
- id: supply
  call: '0x9af0e7a3cc886f297fc62ce93ff4d855138e4377'
  fn: totalSupply()(uint256)
  is: 2769
  says: the NFT has minted the whole cap
  for:
  - what
- id: soldout
  call: '0x0ef1a6895db08bc3621c377993ac068693169256'
  data: '0xe62bdc32000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Sold out
  says: a list mint reverts as sold out before any signature is checked
  for:
  - what
- id: setmax
  source: '0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46'
  file: contracts/IAMSLOTHMintController.sol
  lines:
  - 313
  - 316
  has: function setMaxSupply(uint256 _supply) external onlyOwner {
  says: the owner can raise the supply cap
  for:
  - what
- id: setwl
  source: '0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46'
  file: contracts/IAMSLOTHMintController.sol
  lines:
  - 388
  - 404
  has: function setWLConditions(
  says: the owner can set a new list sale window
  for:
  - what
- id: can-mint
  call: '0x9af0e7a3cc886f297fc62ce93ff4d855138e4377'
  data: '0x40c10f1900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0ef1a6895db08bc3621c377993ac068693169256'
  is: 0x
  says: the NFT still accepts a mint from this controller
  for:
  - what
- id: not-controller
  call: '0x9af0e7a3cc886f297fc62ce93ff4d855138e4377'
  data: '0x40c10f1900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Not a Controller
  says: the NFT refuses mints from other addresses
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0ef1a689, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IAMSLOTH mint controller checks list-sale passes with ECDSA against one stored signer (no ERC-1271
    path); the owner (no code, 39 transactions, also the proxy admin''s owner) replaces it with setDesignatedSigner.
    Dormant: every window ended in 2023 and the cap is minted, but the owner can raise the cap and reopen sales;
    the card says dormant. Re-rated LOW to INFORMATIONAL, PQ-17. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OG/Genesis/WLMint require ECDSA recover == designatedSigner (lines 143,175,208; WhiteListSigner.sol:58), no ERC-1271; owner EOA can call setDesignatedSigner (304-307)"
  claims: "66c97afd7393249cf7ad0671230e6ee0e2f34f0461f55e1f6a277e27771e1004"
related: []
---

## What happens

This controller sells IAMSLOTH NFTs to listed buyers only with a pass signed by one stored key, checked with ECDSA. Its sales ended in 2023 and all 2,769 are minted; the owner can reopen them. If the signer's account takes real code, list sales fail until the owner sets a new key.

## Evidence

- The [verified source](https://etherscan.io/address/0x62cfdb6dd41189bdbc93fe0ecc2dfb136b844e46#code) recovers each pass with ECDSA and requires the stored signer.
- The [owner](https://etherscan.io/address/0x68669fbc8c551a639a5d64ba571808589cf52094), an account without code, can replace the signer with setDesignatedSigner.

## Reviewer notes

### Mechanism

The proxy runs IAMSLOTHMintController. OGMint, GenesisMint and WLMint (lines 136-225) require getSigner(whitelist) == designatedSigner; getSigner hashes the pass with EIP-712 and recovers it with ECDSAUpgradeable.recover (WhiteListSigner.sol line 58). There is no ERC-1271 branch. setDesignatedSigner (lines 304-307, onlyOwner) replaces the key. publicMint (lines 232-247) mints without a signature, within the PB window and per-address cap. All four windows ended in 2023 (WL end 1682436600, PB end 1691076600), and checkSupply reverts 'Sold out' because the NFT's totalSupply equals maxSupply (2,769). The owner can reopen with setMaxSupply and setOGConditions/setGenesisConditions/setWLConditions/setPBConditions; the NFT still accepts mint calls from this controller and refuses others ('Not a Controller').

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: getSigner only recovers (WhiteListSigner.sol lines 56-59).
- Ruled out: path closed for good: the windows and supply cap have owner setters (lines 313-316, 388-404) and the owner is an account without code that has sent 39 transactions; the NFT still accepts this controller's mints.
- Ruled out: an unset key: designatedSigner is 0xa4cc419db3f709b2e2f3f9eb06b6cec14dedddc6, an account without code or delegation; it has sent no transaction, so it is presumed live.
- Ruled out: a breakage with nobody migrating: ECDSA.recover forwards all gas to the precompile, no fixed gas amount; and no transaction reached this address in the dossier's data (no leads exist for this row).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

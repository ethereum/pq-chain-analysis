---
id: dn4d-f3bf669d-fixed-signer
format: 2
title: Oculus NFT affiliate mints stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, affiliates lose the referral mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3bf669d7954e02d433eeec2554a5e13e93d9701'
  name: DN4D
  code: verified
  code_url: https://etherscan.io/address/0xf3bf669d7954e02d433eeec2554a5e13e93d9701#code
  copies: 2
  family: 925bee391009ede1f6b9d68b495604ff
  upgradeable: 'no'
  admin: '0x97918ea7f61be24a9f0e9574a2d38a452fcfbd61'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the owner account that signs affiliates free of real code, or deploy a new sale with another signer
  before it migrates.
evidence_level: source
checks:
- id: recover
  source: '0xf3bf669d7954e02d433eeec2554a5e13e93d9701'
  file: DN4D.sol
  line: 2158
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the affiliate signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xf3bf669d7954e02d433eeec2554a5e13e93d9701'
  file: DN4D.sol
  line: 2160
  has: if (signer != affiliateSigner) {
  says: the recovered address must equal the configured affiliate signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: affcall
  source: '0xf3bf669d7954e02d433eeec2554a5e13e93d9701'
  file: DN4D.sol
  lines:
  - 1892
  - 1896
  has: validateAffiliate(affiliate, signature, config.affiliateSigner);
  says: mint checks the signature only when an affiliate is named
  for:
  - what
- id: fixed
  source: '0xf3bf669d7954e02d433eeec2554a5e13e93d9701'
  file: DN4D.sol
  line: 1873
  has: config.affiliateSigner = 0x97918eA7F61BE24a9f0E9574a2d38a452FCfbD61;
  says: the signer is set in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cfg
  call: '0xf3bf669d7954e02d433eeec2554a5e13e93d9701'
  fn: config()(string,string,address,uint32,uint32,uint32,uint32)
  is:
  - ''
  - https://raw.githubusercontent.com/Oculusdn4d/oculus/main/classes
  - '0x97918ea7f61be24a9f0e9574a2d38a452fcfbd61'
  - '4000'
  - '1000'
  - '1500'
  - '500'
  says: the affiliate signer at the block is 0x97918ea7...
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xf3bf669d7954e02d433eeec2554a5e13e93d9701'
  fn: owner()(address)
  is: '0x97918ea7f61be24a9f0e9574a2d38a452fcfbd61'
  says: the owner is the same account as the affiliate signer
  for:
  - action
  - what
- id: signercode
  code: '0x97918ea7f61be24a9f0e9574a2d38a452fcfbd61'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
- id: signernonce
  nonce: '0x97918ea7f61be24a9f0e9574a2d38a452fcfbd61'
  min: 35
  says: 'the signer key has sent transactions: it is live'
  for:
  - action
- id: supply
  call: '0xf3bf669d7954e02d433eeec2554a5e13e93d9701'
  fn: totalSupply()(uint256)
  is: '0'
  says: nothing has been minted at the block
  for:
  - what
- id: name
  call: '0xf3bf669d7954e02d433eeec2554a5e13e93d9701'
  fn: name()(string)
  is: Oculus
  says: the token's name is Oculus
  for:
  - what
- id: "who-sends"
  source: "0xf3bf669d7954e02d433eeec2554a5e13e93d9701"
  file: "DN4D.sol"
  line: 1937
  has: "_safeMint(msg.sender, quantity);"
  says: "mint acts for its sender: affiliates send it with the signature"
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f3bf669d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: DN4D: an affiliate mint pays only on an ECDSA signature from the affiliate signer, which only the
    constructor sets; not a proxy, so nobody can replace that key. Moved to fixed-signer (PQ-17, INFORMATIONAL):
    the old row''s rotation path does not exist, since transferOwnership changes the owner, not the signer. Dormant:
    nothing minted; the owner, a live account, can open invites. The refuter agreed on every part, including the
    move.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateAffiliate (DN4D.sol:2158-2160) requires ECDSA from config.affiliateSigner, written only in the constructor (1873); config() and owner() read 0x97918ea7 at the block"
  claims: "a473130bfee522a15cce43efdd4c8f0e2f20e206c04d42908d07e2f23ffd5ac7"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Affiliate mints need a constructor-set signer (also the owner); plain mints skip the signature; only the referral mint is refused; nothing held behind it"
  claims: "83705ad4b40f3308e3d25ef4e54d76f02fa9401f179ca7a8ae45002db68aea8a"
related: []
---

## What happens

This NFT sale pays an affiliate a share of a mint only when one signer, set at deployment, signed the affiliate's address. If that account takes real code, affiliate mints revert and affiliates can't make it vouch; mints without an affiliate still work.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0xf3bf669d7954e02d433eeec2554a5e13e93d9701#code) recovers the signature with ECDSA and reverts unless it equals the signer set in the constructor.

## Reviewer notes

### Mechanism

mint (DN4D.sol line 1892-1896): when affiliate is non-zero, validateAffiliate(affiliate, signature, config.affiliateSigner) runs. validateAffiliate (lines 2155-2162) hashes the affiliate address as an eth_sign message, recovers the signer with OpenZeppelin ECDSA.recover (line 2158) and reverts InvalidSignature unless it equals config.affiliateSigner (line 2160). config.affiliateSigner is written only in the constructor (line 1873) to 0x97918ea7..., which is also owner() at the block; no other line writes config.affiliateSigner, and the contract is not a proxy. With affiliate = 0 the signature is skipped, so plain mints continue. totalSupply() is 0 at the block: nothing has been minted. Sales open through invites the live owner sets (setInvite), so the path is dormant, not closed. Amended text: affiliates need the key's signature and lose the referral mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: validateAffiliate has none (lines 2149-2163).
- Ruled out: a setter for the signer: the only write of config.affiliateSigner is the constructor (line 1873); setUnrevealedURI and setBaseURI write other config fields.
- Ruled out: a signature checked later after another party relied on it: the affiliate signature is checked in the same mint call that uses it.
- Ruled out: a fixed gas amount: the recovery goes through Solidity's ecrecover, which forwards all gas.
- Ruled out: the dossier lists no copies or dependents; the earlier row counted 2 addresses running this code, which I could not name without the study's tables.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

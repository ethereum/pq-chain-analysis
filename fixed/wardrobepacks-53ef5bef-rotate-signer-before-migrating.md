---
id: wardrobepacks-53ef5bef-rotate-signer-before-migrating
format: 2
title: 'WardrobePacks: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Claims are shut (every window ended). The owner can reopen one; then a signer with real code breaks claims.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  name: WardrobePacks
  code: verified
  code_url: https://etherscan.io/address/0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5#code
  copies: 3
  family: 8cac57bd5226ad6b4d9406828750ec00
  upgradeable: 'no'
  admin: '0x9682434bc17d9167fec337308be82fcd5d58bc85'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setAuthorizedSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  file: src/wardrobe/WardrobePacks.sol
  line: 205
  has: address recovered = digest.recover(signature);
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  file: src/wardrobe/WardrobePacks.sol
  line: 206
  has: if (recovered == address(0) || recovered != authorizedSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  file: src/wardrobe/WardrobePacks.sol
  line: 130
  has: function setAuthorizedSigner
  says: setAuthorizedSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  fn: authorizedSigner()(address)
  is: '0x86d14c725b325ef61c84e8d0de7835539ef2aa26'
  says: The signer it keeps in storage is 0x86d14c725b325ef61c84e8d0de7835539ef2aa26 at the block
  for:
  - action
  - what
- id: signer-code
  code: '0x86d14c725b325ef61c84e8d0de7835539ef2aa26'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - justification
  - what
- id: configured-condition
  source: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  file: src/wardrobe/WardrobePacks.sol
  line: 188
  has: if (!isPackConfigured[packId]) revert PackNotConfigured(packId);
  says: claim reverts for a pack that was never added
  for:
  - what
  - evidence-1
  - notes
- id: claimable-condition
  source: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  file: src/wardrobe/WardrobePacks.sol
  line: 190
  has: if (!pack.isClaimable) revert PackNotClaimable(packId);
  says: claim reverts for a pack that is not claimable
  for:
  - what
  - evidence-1
  - notes
- id: window-condition
  source: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  file: src/wardrobe/WardrobePacks.sol
  line: 192
  has: if (pack.saleEndsAt != 0 && block.timestamp > pack.saleEndsAt) revert SaleNotActive(packId);
  says: claim reverts after a pack's saleEndsAt, before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: packs-added
  logs: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  topic: '0xcf000728ebd78947b27595d9008621f769797aecc3c66026aa7ed6d32089aab3'
  from: 25172116
  count: 5
  says: five packs were added (PackAdded) from the deployment block to the block (ids 1, 2, 3, 10 and 11)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pack-1
  call: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  fn: packInfo(uint256)((string,uint256,uint256,uint64,uint64,bool,uint256,uint8,uint16[3],uint16,uint32,string))
  args:
  - 1
  is:
  - Free Standard
  - 6397
  - 10000
  - 1
  - 1780261390
  - true
  - 0
  - 1
  - - 7000
    - 2500
    - 500
  - 0
  - 0
  - https://v0punks.xyz/api/metadata/pack/1
  says: pack 1 is claimable and its window ended at 1780261390 (2026-05-31), before the block's time
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pack-2
  call: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  fn: packInfo(uint256)((string,uint256,uint256,uint64,uint64,bool,uint256,uint8,uint16[3],uint16,uint32,string))
  args:
  - 2
  is:
  - Bronze Pack
  - 3340
  - 5000
  - 1
  - 1780261390
  - false
  - 100000000000000
  - 3
  - - 6000
    - 3000
    - 1000
  - 20
  - 100
  - https://v0punks.xyz/api/metadata/pack/2
  says: pack 2 is not claimable, and its window ended at 1780261390
  for:
  - what
  - evidence-3
  - notes
- id: pack-3
  call: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  fn: packInfo(uint256)((string,uint256,uint256,uint64,uint64,bool,uint256,uint8,uint16[3],uint16,uint32,string))
  args:
  - 3
  is:
  - Gold Pack
  - 0
  - 1000
  - 1
  - 1780261390
  - false
  - 500000000000000
  - 3
  - - 4000
    - 4000
    - 2000
  - 10
  - 40
  - https://v0punks.xyz/api/metadata/pack/3
  says: pack 3 is not claimable, and its window ended at 1780261390
  for:
  - what
  - evidence-3
  - notes
- id: pack-10
  call: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  fn: packInfo(uint256)((string,uint256,uint256,uint64,uint64,bool,uint256,uint8,uint16[3],uint16,uint32,string))
  args:
  - 10
  is:
  - Free Loyal
  - 8232
  - 10000
  - 1
  - 1780261390
  - true
  - 0
  - 1
  - - 6000
    - 3000
    - 1000
  - 0
  - 0
  - https://v0punks.xyz/api/metadata/pack/10
  says: pack 10 is claimable and its window ended at 1780261390, before the block's time
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pack-11
  call: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  fn: packInfo(uint256)((string,uint256,uint256,uint64,uint64,bool,uint256,uint8,uint16[3],uint16,uint32,string))
  args:
  - 11
  is:
  - Free Diamond
  - 8917
  - 10000
  - 1
  - 1780261390
  - true
  - 0
  - 1
  - - 4500
    - 4000
    - 1500
  - 0
  - 0
  - https://v0punks.xyz/api/metadata/pack/11
  says: pack 11 is claimable and its window ended at 1780261390, before the block's time
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-setter
  source: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  file: src/wardrobe/WardrobePacks.sol
  line: 123
  has: function setSaleWindow(uint256 packId, uint64 onSaleAt, uint64 saleEndsAt) external onlyOwner {
  says: the owner can set a pack's window again
  for:
  - what
  - evidence-2
  - notes
- id: add-pack
  source: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  file: src/wardrobe/WardrobePacks.sol
  lines:
  - 88
  - 101
  has: function addPack(
  says: the owner can add a new pack, claimable or not, with its own window
  for:
  - what
  - evidence-2
  - notes
- id: add-pack-owner
  source: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  file: src/wardrobe/WardrobePacks.sol
  line: 101
  has: ') external onlyOwner {'
  says: only the owner can call addPack
  for:
  - evidence-2
  - notes
- id: owner
  call: '0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5'
  fn: owner()(address)
  is: '0x9682434bc17d9167fec337308be82fcd5d58bc85'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x9682434bc17d9167fec337308be82fcd5d58bc85'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, controlled by its key
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x9682434bc17d9167fec337308be82fcd5d58bc85'
  min: 1
  says: the owner's account has sent transactions, so it can reopen a claim window
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (WardrobePacks.sol:182-206) checks pack window then ECDSA-recovers against authorizedSigner, no 1271; all five packs ended 1780261390; owner-only setSaleWindow/addPack/setAuthorizedSigner"
  claims: "f74c9ee979849a2e70812fdce2a2610219eeaad4cf6ace64a31223f3f59de5e9"
related: []
---

## What happens

WardrobePacks checks the stored signer's ECDSA signature for claims, but claims are shut at the block: every claim window ended on 2026-05-31. The owner can reopen one or add a pack; then a signer that takes real code breaks claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [claim](https://etherscan.io/address/0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5#code) requires a configured, claimable pack inside its window, then recovers the signature with ECDSA against the stored signer.
- [setSaleWindow, addPack and setAuthorizedSigner](https://etherscan.io/address/0x53ef5befc26ac1caf8ce6d7f57f4c82d02fe07d5#code) reopen a window, add a pack and replace the signer; only the owner can call them.
- All five packs' windows ended on 2026-05-31; the owner is [0x9682…bc85](https://etherscan.io/address/0x9682434bc17d9167fec337308be82fcd5d58bc85), an account with an EIP-7702 delegation.

## Reviewer notes

### Mechanism

claim (src/wardrobe/WardrobePacks.sol, line 182) recovers a signer on line 205 and tests it on line 206 against the signer it keeps in storage (authorizedSigner() returns 0x86d14c725b325ef61c84e8d0de7835539ef2aa26). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizedSigner (src/wardrobe/WardrobePacks.sol, line 130) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claim reverts unless the pack is configured (line 188) and claimable (line 190) and, when saleEndsAt is not zero, block.timestamp <= saleEndsAt (line 192). Five packs were added (1, 2, 3, 10, 11); packInfo shows 1, 10 and 11 claimable, 2 and 3 not, and every saleEndsAt is 1780261390 (2026-05-31), before the block's time (2026-11-18). The owner, an account with an EIP-7702 delegation that has sent transactions, can reopen a window with setSaleWindow (line 123) or add a claimable pack with addPack (line 88); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states the ended claim windows and the owner's way to reopen them; migration notice and rating stand.

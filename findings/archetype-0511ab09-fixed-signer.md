---
id: archetype-0511ab09-fixed-signer
format: 2
title: PixelAuras referral mints stop if its fixed affiliate signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, affiliates lose the referral and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0511ab0979b10fb40ee32a97140182727f06c643'
  name: Archetype
  code: verified
  code_url: https://etherscan.io/address/0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15#code
  proxy_of: '0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15'
  copies: 67
  family: 53bfe340bdc71fee1db7a27743c05a4a
  admin: '0x8da621b7e20ee9d5347c4dd261f5e926bffebb3a'
value:
  usd: 7
  whose: users
  basis: held
activity:
  txs_90d: 23
impact: liveness
unfixed: third-party
action: Keep the affiliate signer 0x1f28…9383 without real code (an EIP-7702 delegation still recovers); nobody
  can replace it.
evidence_level: source
checks:
- id: clone
  bytecode: '0x0511ab0979b10fb40ee32a97140182727f06c643'
  has: 363d3d373d3d3d363d73e3aceb398937126cd8bcebbbcfc0b5a08742ab155af4
  says: the address is an EIP-1167 clone of 0xe3ac…ab15 with no upgrade mechanism
  for:
  - action
  - evidence-2
  - justification
- id: gate
  source: '0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15'
  file: contracts/ArchetypeLogic.sol
  line: 215
  has: if (args.affiliate != address(0)) {
  says: the signature is checked only when a referrer is named
  for:
  - what
- id: callaff
  source: '0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15'
  file: contracts/ArchetypeLogic.sol
  line: 221
  has: validateAffiliate(args.affiliate, signature, config.affiliateSigner);
  says: a referral mint checks the signature against the stored affiliate signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15'
  file: contracts/ArchetypeLogic.sol
  line: 471
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 473
  - 474
  has: "if (signer != affiliateSigner) {\n      revert InvalidSignature();"
  says: a referral mint reverts unless the recovered signer is the affiliate signer
  for:
  - evidence-1
  - what
- id: init
  source: '0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15'
  file: contracts/Archetype.sol
  line: 86
  has: config = config_;
  says: initialize writes the config, including the affiliate signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initonce
  source: '0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15'
  file: contracts/Archetype.sol
  line: 63
  has: ) external initializerERC721A {
  says: initialize is guarded by the one-time ERC721A initializer
  for:
  - evidence-2
  - justification
- id: initslot
  storage: '0x0511ab0979b10fb40ee32a97140182727f06c643'
  slot: '0xee151c8401928dc223602bb187aff91b9a56c7cae5476ef1b3287b085a16c85f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the clone's ERC721A initializable flag is set, so initialize cannot run again
  for:
  - action
  - evidence-2
  - justification
- id: cfg
  call: '0x0511ab0979b10fb40ee32a97140182727f06c643'
  data: '0x79502c55'
  is: '0x00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000001f285dd528cf4cde3081c6d48d9df7a4f8fa93830000000000000000000000000000000000000000000000000000000000000378000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000007d000000000000000000000000000000000000000000000000000000000000001f40000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000005268747470733a2f2f6261667962656968633666746a6c706967676977347a6c667372726336366d653779337266633669673666687474736564636232786d73777a6d752e697066732e7733732e6c696e6b2f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  says: 'config: affiliate signer 0x1f28…9383, max supply 888, referral fee 20%, referral discount 5%'
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer is an account without code at the block
  for:
  - notes
- id: invite0
  call: '0x0511ab0979b10fb40ee32a97140182727f06c643'
  data: '0xa5aa4aa40000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000001772aa3f848000000000000000000000000000000000000000000000000000001772aa3f848000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000671bc62000000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000003780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the public invite key 0 sells at 0.0066 ETH from 2024-10-25 with no end date
  for:
  - what
- id: supply
  call: '0x0511ab0979b10fb40ee32a97140182727f06c643'
  fn: totalSupply()(uint256)
  is: 715
  says: 715 tokens are minted at the block
  for:
  - what
- id: supply-before
  call: '0x0511ab0979b10fb40ee32a97140182727f06c643'
  fn: totalSupply()(uint256)
  is: 714
  at: 25574531
  says: 714 tokens were minted the block before the last mint found, 25,574,532 (2026-07-20)
  for:
  - what
- id: ref-logs
  logs: '0x0511ab0979b10fb40ee32a97140182727f06c643'
  topic: '0x8abfbe92bb62ff992ef6347c68d007f25a6e5aea2ad2f05e89f3486947cc0b20'
  from: 21622000
  to: 21623999
  count: 1
  says: a Referral event at block 21,623,053 (2025-01-14), the last referral mint found
  for:
  - what
- id: owner
  call: '0x0511ab0979b10fb40ee32a97140182727f06c643'
  fn: owner()(address)
  is: '0x8da621b7e20ee9d5347c4dd261f5e926bffebb3a'
  says: the owner is 0x8da6…bb3a
  for:
  - notes
- id: ownercode
  code: '0x8da621b7e20ee9d5347c4dd261f5e926bffebb3a'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: "who-sends"
  source: "0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15"
  file: "contracts/Archetype.sol"
  line: 110
  has: "mintTo(auth, quantity, _msgSender(), affiliate, signature);"
  says: "mint acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  call: "0x0511ab0979b10fb40ee32a97140182727f06c643"
  data: "0xbedcf003"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "nothing held is owed to the collection owner; what is left was credited to affiliates"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0511ab09, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Archetype PixelAuras clone: a referral mint (affiliate fee and buyer discount) needs a voucher
    from affiliate signer 0x1f28, written only by the spent initializer, no setter or upgrade; a plain mint is a
    different act, so not PQ-19. LOW signed-shortcut -> INFORMATIONAL PQ-17 fixed-signer notice, liveness, following
    the filed card for 0x13b58991; last referral mint 2025-01-14, last mint 2026-07-20. Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: affiliates hold the key's signature and lose the referral; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "38acbd6bd8a025cbf5b32d7ff78e1b0df54c2a62af466dac7bbbecbdf051ab26"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: affiliates hold the key's signature and lose the referral; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "bda32e28852c9dc6fed176ed2332175a1afae295046dd47a3963110fd2883ccf"
related: []
---

## What happens

PixelAuras sells mints at 0.0066 ETH with no end; a mint that names a referrer needs a signature by an affiliate key fixed at deployment. If that key's account takes real code, referral mints revert and affiliates cannot make it vouch; a 7702 delegation still works. Plain mints need no signature.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0xe3aceb398937126cd8bcebbbcfc0b5a08742ab15#code) recovers the signer with ECDSA and reverts unless it is the configured affiliate signer.
- [The clone](https://etherscan.io/address/0x0511ab0979b10fb40ee32a97140182727f06c643#code) delegates to fixed code; the signer is written only once, by initialize.

## Reviewer notes

### Mechanism

EIP-1167 clone of Archetype 0xe3aceb39 (verified). mint/mintTo/batchMintTo call ArchetypeLogic.validateMint; when an affiliate is named (ArchetypeLogic line 215) it calls validateAffiliate (line 221), which recovers the signer of the affiliate address with Solady ECDSA.recover (line 471) and reverts InvalidSignature unless it equals config.affiliateSigner (lines 473-474). The config, signer included, is written only by initialize (Archetype.sol line 86), guarded by the one-time ERC721A initializer (line 63, flag set). No setter writes affiliateSigner and the clone has no upgrade path. Signer 0x1f285dd5 (no code, nonce 1). Public invite key 0: 0.0066 ETH, start 2024-10-25, no end, limit unlimited, list max 888; 715 minted at the block and at 26,538,999; last mint at block 25,574,532 (2026-07-20, a plain mint: Transfer only, no Referral). Last Referral event found at block 21,623,053 (2025-01-14). Owner 0x8da621b7 (no code) withdrew at block 26,373,719. Amended text: affiliates send the key's signature and lose the referral when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 67 addresses run this code.
- Ruled out: PQ-19: a plain mint is not the same act; the referrer's credit and the buyer's referral discount need the signer's voucher, and the signer cannot give them by a direct call.
- Ruled out: An ERC-1271 or code-first path: validateAffiliate uses plain ECDSA.recover and compares the address.
- Ruled out: A gas row: the recovery forwards all but 1/64 of the gas; no tight referral mint is known (last found January 2025).
- Ruled out: whose: the contract holds 0.0037 ETH and the owner's share is zero, so it is likely referrers' unwithdrawn fees, but the referrers are not established without full log reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).

---
id: archetypeerc721a-9743fa6f-fixed-signer
format: 2
title: girlonline referral mints stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the referral mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  name: ArchetypeErc721a
  code: verified
  code_url: https://etherscan.io/address/0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1#code
  proxy_of: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  copies: 511
  family: b05115a9ece0061e7fb0a5e9845238ce
  upgradeable: 'no'
  admin: '0x59f2459a8d4bcd3a97897d5c2054ee226b10d846'
value:
  usd: 3524
  whose: mixed
  basis: held
activity:
  txs_90d: 123
impact: liveness
unfixed: third-party
action: Keep affiliate signer 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 free of real code (an EIP-7702 delegation
  still recovers).
evidence_level: source
checks:
- id: clone
  bytecode: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  has: 363d3d373d3d3d363d73a4e86e9d918fb8bd642c1a1ea688b7aa557082b15af43d82803e903d91602b57fd5bf3
  says: the address is an EIP-1167 clone of 0xa4e86e9d...82b1 with no upgrade mechanism
  for:
  - evidence-2
  - justification
  - upgradeable
- id: name
  call: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  fn: name()(string)
  is: girlonline
  says: this clone's name() is girlonline
  for:
  - what
- id: gate
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeLogicErc721a.sol
  line: 220
  has: if (args.affiliate != address(0)) {
  says: the signature is checked only when a referrer is named
  for:
  - action
  - justification
  - what
- id: callaff
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeLogicErc721a.sol
  line: 226
  has: validateAffiliate(args.affiliate, signature, config.affiliateSigner);
  says: a referral mint checks the signature against the stored affiliate signer
  for:
  - what
- id: recover
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeLogicErc721a.sol
  line: 544
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeLogicErc721a.sol
  lines:
  - 546
  - 547
  has: "if (signer != affiliateSigner) {\n      revert InvalidSignature();"
  says: a referral mint reverts unless the recovered signer is the affiliate signer
  for:
  - evidence-1
  - what
- id: solady-empty
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: solady/src/utils/ECDSA.sol
  lines:
  - 84
  - 86
  has: "if iszero(returndatasize()) {\n                mstore(0x00, 0x8baa579f) // `InvalidSignature()`.\n     \
    \           revert(0x1c, 0x04)"
  says: the recovery reverts InvalidSignature when the precompile returns nothing
  for:
  - what
- id: init
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeErc721a.sol
  line: 76
  has: config = config_;
  says: initialize writes the config, including the affiliate signer
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: initonce
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeErc721a.sol
  line: 65
  has: ) external initializerERC721A {
  says: initialize is guarded by the one-time ERC721A initializer
  for:
  - evidence-2
- id: initslot
  storage: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  slot: '0xee151c8401928dc223602bb187aff91b9a56c7cae5476ef1b3287b085a16c85f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the clone's ERC721A initializable flag is set, so initialize cannot run again
  for:
  - evidence-2
  - justification
- id: signer
  call: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  fn: config()(string,address,uint32,uint32,uint16,uint16,uint16)
  is:
  - ipfs://bafybeibnzkzh4jc3ad3rghduv2iwpxedr64aki4hpcaiulhzihopv3iwly/
  - '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  - 1414
  - 100
  - 3500
  - 0
  - 500
  says: the affiliate signer is 0x1f28...9383, max supply 1,414, affiliate fee 3,500 bps
  for:
  - action
  - what
- id: signercode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer is an account without code at the block
  for:
  - action
- id: invite0
  call: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  fn: invites(bytes32)(uint128,uint128,uint128,uint32,uint32,uint32,uint32,uint32,uint32,address,bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 20000000000000000
  - 0
  - 0
  - 1764612000
  - 4294967295
  - 4294967295
  - 4294967295
  - 0
  - 1
  - '0x0000000000000000000000000000000000000000'
  - false
  says: the public invite key 0 sells at 0.02 ETH from 2025-12-01 with no end
  for:
  - what
- id: verify0
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeLogicErc721a.sol
  lines:
  - 556
  - 558
  has: "// keys 0-255 and tokenAddress are public\n    if (uint256(auth.key) <= 0xff || auth.key == keccak256(abi.encodePacked(tokenAddress)))\
    \ {\n      return true;"
  says: invite keys 0 to 255 are open to any wallet
  for:
  - what
- id: supply
  call: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  fn: totalSupply()(uint256)
  is: 1043
  says: 1,043 tokens are minted
  for:
  - what
- id: obal
  call: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  fn: ownerBalance()(uint128)
  is: 1949500000000000000
  says: the owner's and platform's ETH share is 1.9495 ETH
  for:
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  is: 1953000000000000000
  says: the contract holds 1.953 ETH
  for:
  - whose
- id: aff1
  call: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  fn: affiliateBalance(address)(uint128)
  args:
  - '0x6775cd8ce2a6edc337a20f844a41258f26368dd3'
  is: 3500000000000000
  says: a referrer is owed 0.0035 ETH
  for:
  - whose
- id: wd
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeLogicErc721a.sol
  line: 418
  has: uint128 wad = _affiliateBalance[msgSender][tokenAddress];
  says: a referrer withdraws its own balance by its own call, with no signature
  for:
  - justification
  - what
  - whose
- id: wdcall
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeLogicErc721a.sol
  line: 427
  has: '(success, ) = msgSender.call{ value: wad }("");'
  says: the ETH is paid by a call with no fixed gas amount
  for:
  - what
- id: ownerwd
  source: '0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1'
  file: contracts/ERC721a/ArchetypeLogicErc721a.sol
  lines:
  - 455
  - 456
  has: "msgSender == owner ||\n        msgSender == PLATFORM ||"
  says: the owner and the platform withdraw the owner balance by their own call
  for:
  - what
  - whose
- id: tx-388c
  tx: '0x388c7ca3b81d6550cc3aa15b662c8e7d4dae00d32d04f3dfc825d84bac11f020'
  to: '0x9743fa6fce7e50e182951dcfdac65c9d95494f97'
  ok: true
  says: a referral mint was sent here at block 26,343,409 and succeeded
  for:
  - evidence-3
- id: "who-sends"
  source: "0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1"
  file: "contracts/ERC721a/ArchetypeErc721a.sol"
  line: 100
  has: "mintTo(auth, quantity, _msgSender(), affiliate, signature);"
  says: "mint acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-9743fa6f-fix, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Archetype clone girlonline: referral mints need the affiliate signer 0x1f28...9383, written once
    at initialize, plain solady ECDSA, no setter or upgrade; public mint open (1,043 of 1,414); plain mints and
    withdrawals need no signature; 1.953 ETH owner/platform plus 0.0035 owed to one referrer (mixed). LOW -> INFORMATIONAL
    PQ-17, liveness; matches archetype-47c6ac05. Refuter agreed with no objection.'
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; owner, platform and referrer ETH leave by their own calls with no signature, so nothing sits behind the signer; buyers send, a separate key signs: third-party holds."
  claims: "7e548a173ceb13f4d19190785483ddbdbd9326ea0cc2becebfc9c55c7d297021"
related: []
---

## What happens

girlonline accepts a mint naming a referrer only if its affiliate signer, fixed at deployment, signed for that referrer with ECDSA. If that signer's account takes real code, referral mints revert and buyers can't make it vouch. The public mint is open and needs no signature.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1#code) recovers the signer with ECDSA and reverts unless it equals the affiliate signer set at initialization.
- This address is an [EIP-1167](https://etherscan.io/address/0x9743fa6fce7e50e182951dcfdac65c9d95494f97#code) clone of 0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1, already initialized, with no setter for the signer.
- [A referral mint](https://etherscan.io/tx/0x388c7ca3b81d6550cc3aa15b662c8e7d4dae00d32d04f3dfc825d84bac11f020) was sent here on 2026-11-04 and succeeded.

## Reviewer notes

### Mechanism

girlonline is an EIP-1167 clone of ArchetypeErc721a 0xa4e86e9d918fb8bd642c1a1ea688b7aa557082b1, which calls the linked ArchetypeLogicErc721a library. mint, mintTo and batchMintTo call validateMint; when an affiliate is named (ArchetypeLogicErc721a.sol line 220) it calls validateAffiliate(args.affiliate, signature, config.affiliateSigner) (line 226), which recovers the signer of the eth-signed hash of the affiliate address with solady ECDSA.recover (no fixed gas amount; InvalidSignature when the precompile returns nothing) and reverts unless it equals config.affiliateSigner (lines 544-547). config is written whole only by initialize (ArchetypeErc721a.sol line 76), guarded by initializerERC721A; the clone's initializable slot is 1, and no owner setter writes affiliateSigner. config() reads affiliateSigner 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 (no code), maxSupply 1,414, affiliateFee 3,500 bps. Public invite key 0 sells at 0.02 ETH from 2025-12-01 with no end; 1,043 minted. The 1.953 ETH held is the owner's and platform's 1.9495 ETH share plus 0.0035 ETH owed to referrer 0x6775cd8ce2a6edc337a20f844a41258f26368dd3; the 45 Referral events (blocks 23,814,200-26,438,999, read in 2,000-block ranges) credit eight referrers, only that one with a balance left. Amended text: buyers need the key's signature and lose the referral mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 511 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: validateAffiliate has none (ArchetypeLogicErc721a.sol lines 536-549).
- Ruled out: a way to replace the signer: affiliateSigner is written only by initialize, which already ran on this clone; the clone has no upgrade mechanism.
- Ruled out: a fixed gas amount: solady ECDSA.recover passes gas() to the precompile.
- Ruled out: locked funds: the owner, the platform and referrers withdraw their shares by their own call with no signature; plain mints need no signature.
- Ruled out: an unused address: the public mint is open, 1,043 tokens are minted, referral mints were sent here in November 2026 and it holds 1.953 ETH, the most of the 511 addresses running this code by the study's value.
- Ruled out: a conflict with filed cards: archetype-47c6ac05-fixed-signer and archetype-13b58991-fixed-signer judge the same affiliate-signer design the same way.
- Ruled out: a gas-limit failure of a real affiliate mint sent here is the separate card archetypeerc721a-9743fa6f-sender-gas-limits, not folded here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).

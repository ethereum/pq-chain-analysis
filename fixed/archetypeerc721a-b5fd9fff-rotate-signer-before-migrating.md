---
id: archetypeerc721a-b5fd9fff-rotate-signer-before-migrating
format: 2
title: Affiliate mints of Mindtopia stop if the affiliate signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the registry owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5fd9fffddd02de0f570d63759367ed830e22134'
  name: ArchetypeErc721a
  code: verified
  code_url: https://etherscan.io/address/0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3#code
  proxy_of: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  copies: 11
  family: 52e1632010ad14d3dfd9c8f8481d3636
  admin: '0x8546394ffe74be6a306d400fdc0122f53293d4b6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the affiliate signer with setAffiliateSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  file: src/AffiliateAuthorization.sol
  line: 31
  has: if (ECDSA.recoverCalldata(digest, authorization[32:]) != affiliateSigner) {
  says: the affiliate authorization is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  file: src/ERC721a/ArchetypeLogicErc721a.sol
  lines:
  - 236
  - 238
  has: AffiliateAuthorization.validate( args.affiliate, msgSender, affiliateAuthorization, affiliateSignerRegistry.affiliateSigner()
    );
  says: validateMint checks the authorization against the registry's affiliate signer
  for:
  - evidence-1
  - what
- id: aff-branch
  source: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  file: src/ERC721a/ArchetypeLogicErc721a.sol
  line: 232
  has: if (args.affiliate != address(0)) {
  says: the signature is checked only when a mint names an affiliate
  for:
  - what
- id: registry
  call: '0xb5fd9fffddd02de0f570d63759367ed830e22134'
  fn: affiliateSignerRegistry()(address)
  is: '0xcedc28efc543b211eab39a57b904dbefe6f844da'
  says: the collection reads its affiliate signer from this registry
  for:
  - what
- id: signer
  call: '0xcedc28efc543b211eab39a57b904dbefe6f844da'
  fn: affiliateSigner()(address)
  is: '0xd3f5e1d931c87c60852bd4265196e1514aab65cc'
  says: the registry's affiliate signer at the block
  for:
  - justification
  - what
- id: signer-code
  code: '0xd3f5e1d931c87c60852bd4265196e1514aab65cc'
  is: empty
  says: the affiliate signer has no code at the block, so its signatures count today
  for:
  - what
- id: setter-src
  source: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  file: src/AffiliateSignerRegistry.sol
  line: 17
  has: function setAffiliateSigner(address newSigner) external onlyOwner {
  says: the registry's owner replaces the affiliate signer
  for:
  - action
  - evidence-2
  - justification
- id: setter-sel
  selector: '0xcedc28efc543b211eab39a57b904dbefe6f844da'
  fn: setAffiliateSigner(address)
  says: the deployed registry has setAffiliateSigner
  for:
  - action
  - evidence-2
  - justification
- id: reg-owner
  call: '0xcedc28efc543b211eab39a57b904dbefe6f844da'
  fn: owner()(address)
  is: '0x62c9de2cc5086c6d52954bd16590ad0145443de9'
  says: who owns the registry at the block
  for:
  - action
  - evidence-2
  - justification
- id: reg-owner-nonce
  nonce: '0x62c9de2cc5086c6d52954bd16590ad0145443de9'
  is: 149
  says: the registry owner has sent transactions, so its key is live
  for:
  - action
  - evidence-2
  - justification
- id: reg-owner-code
  code: '0x62c9de2cc5086c6d52954bd16590ad0145443de9'
  is: empty
  says: the registry owner is an account without code
  for:
  - action
- id: invite
  call: '0xb5fd9fffddd02de0f570d63759367ed830e22134'
  fn: invites(bytes32)(uint128,uint32,uint32,uint32,uint32,uint32,address,bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 700000000000000
  - 1793706000
  - 4294967295
  - 4294967295
  - 4294967295
  - 1
  - '0x0000000000000000000000000000000000000000'
  - false
  says: the public invite started on 2026-11-03 with no end and no per-wallet limit
  for:
  - what
- id: supply
  call: '0xb5fd9fffddd02de0f570d63759367ed830e22134'
  fn: totalSupply()(uint256)
  is: 0
  says: nothing has been minted at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x8546394ffe74be6a306d400fdc0122f53293d4b6'
  is: 146
  says: the collection owner has sent transactions
  for:
  - notes
- id: copy-code
  bytecode: '0xfd4d4db5ae13a636e370a46dc8b6e9eb9cbca136'
  has: 71210fdf8a6b7ce2deb838332f46724b8ad93fc3
  says: Tombo Soda Club is a clone of the same implementation
  for:
  - notes
- id: copy-registry
  call: '0xfd4d4db5ae13a636e370a46dc8b6e9eb9cbca136'
  fn: affiliateSignerRegistry()(address)
  is: '0xcedc28efc543b211eab39a57b904dbefe6f844da'
  says: the copy reads the same registry
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5fd9fff, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: affiliate mints need an ECDSA signature from the signer stored in the shared
    registry 0xcedc28ef, whose live owner can replace it with setAffiliateSigner; public mint stays open without
    a signature. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validate recovers with ECDSA against the registry's signer; the registry's live owner can replace it with setAffiliateSigner"
  claims: "4850144ee9ba51d9dcba3958d88c3eef9d100c452fab525cb6089520b24c13bc"
related: []
---

## What happens

Mindtopia's public mint is open. A mint that names an affiliate needs an ECDSA authorization from the signer in a shared registry. If that signer's account takes real code, affiliate mints revert; mints without an affiliate go on. An EIP-7702 delegation keeps working.

## Evidence

- [validate](https://etherscan.io/address/0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3#code) recovers the affiliate authorization with ECDSA and requires the registry's affiliate signer.
- [setAffiliateSigner](https://etherscan.io/address/0xcedc28efc543b211eab39a57b904dbefe6f844da#code) lets the registry's owner, an account that has sent transactions, replace the signer.

## Reviewer notes

### Mechanism

The address is a minimal clone of ArchetypeErc721a. mintTo and batchMintTo call validateAndCreditMint, which calls ArchetypeLogicErc721a.validateMint with the collection's immutable affiliateSignerRegistry (ArchetypeErc721a.sol line 59). When an affiliate is named (ArchetypeLogicErc721a.sol lines 232-238), AffiliateAuthorization.validate checks a 97-byte authorization: a deadline, then a 65-byte ECDSA signature over an EIP-712 digest of (affiliate, minter, deadline), compared with affiliateSignerRegistry.affiliateSigner() (AffiliateAuthorization.sol line 31). No affiliate means no signature is checked, and a non-empty authorization then reverts (line 239-240). The registry at 0xcedc28ef... stores affiliateSigner 0xd3f5e1d9... (no code, nonce 0, presumed live) and its owner 0x62c9de2c... (no code, nonce 149) can replace it with setAffiliateSigner (AffiliateSignerRegistry.sol line 17, onlyOwner). The registry is shared: the copy Tombo Soda Club reads the same registry. State at the block: public invite (key 0) priced 0.0007 ETH, start 1793706000 (2026-11-03), end and limit at the uint32 maximum; maxSupply 80; totalSupply 0; affiliate fee and discount 0 and not locked; the address holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: validate uses only ECDSA.recoverCalldata (AffiliateAuthorization.sol line 31).
- Ruled out: a closed path: the public invite started on 2026-11-03 with no end, 0 of 80 minted, and the clone owner 0x8546394f... (nonce 146) configured invites in November 2026.
- Ruled out: an unset or contract signer: the registry's affiliateSigner 0xd3f5e1d9... has no code at the block.
- Ruled out: a rated issue from this notice: replay 0xd13dd6e8... of the copy Tombo Soda Club (0xfd4d4db5..., same clone target 0x71210fdf..., same registry, 329 minted, 0 ETH, owner 0x65247ee6... nonce 145) fails under EIP-8151 alone; it is a different address and a sender-gas-limits question, handled in its own row, not folded here.
- Ruled out: copies: the family has 11 addresses; only Tombo Soda Club was found here (no log reads). Both hold 0 ETH, so this address, whose owner has sent transactions, keeps its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

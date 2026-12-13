---
id: archetypeerc721a-fd4d4db5-sender-gas-limits
format: 2
title: Affiliate mints of Tombo Soda Club fail when sent with a tight gas limit
status: candidate
severity: LOW
justification: 'The sender''s gas limit decides it: the code fixes no gas amount, so a higher limit fixes it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfd4d4db5ae13a636e370a46dc8b6e9eb9cbca136'
  name: ArchetypeErc721a
  label: Tombo Soda Club
  code: verified
  code_url: https://etherscan.io/address/0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3#code
  proxy_of: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  copies: 1
  admin: '0x65247ee6ceab2b82347b61109e3df6144afb1897'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate under EIP-8151 the gas limit that mints naming an affiliate are sent with; the code passes all
  remaining gas on.
evidence_level: source
checks:
- id: clone
  bytecode: '0xfd4d4db5ae13a636e370a46dc8b6e9eb9cbca136'
  has: 363d3d373d3d3d363d7371210fdf8a6b7ce2deb838332f46724b8ad93fc35af4
  says: the address is a minimal clone of the ArchetypeErc721a implementation
  for:
  - what
- id: ecdsa
  source: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  file: src/AffiliateAuthorization.sol
  line: 31
  has: if (ECDSA.recoverCalldata(digest, authorization[32:]) != affiliateSigner) {
  says: the affiliate authorization is recovered with ECDSA and compared with the signer
  for:
  - evidence-1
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
  - action
  - what
- id: gasall
  source: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 122
  - 123
  has: staticcall( gas(), // Amount of gas left for the transaction.
  says: the recovery passes all remaining gas to the precompile; no gas amount is fixed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: registry
  call: '0xfd4d4db5ae13a636e370a46dc8b6e9eb9cbca136'
  fn: affiliateSignerRegistry()(address)
  is: '0xcedc28efc543b211eab39a57b904dbefe6f844da'
  says: the collection reads its affiliate signer from this shared registry
  for:
  - what
- id: signer
  call: '0xcedc28efc543b211eab39a57b904dbefe6f844da'
  fn: affiliateSigner()(address)
  is: '0xd3f5e1d931c87c60852bd4265196e1514aab65cc'
  says: the registry's affiliate signer at the block is set
  for:
  - what
- id: signer-code
  code: '0xd3f5e1d931c87c60852bd4265196e1514aab65cc'
  is: empty
  says: the affiliate signer has no code, so its signatures recover today and under EIP-8151
  for:
  - what
- id: invite0
  call: '0xfd4d4db5ae13a636e370a46dc8b6e9eb9cbca136'
  fn: invites(bytes32)(uint128,uint32,uint32,uint32,uint32,uint32,address,bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 5000000000000000
  - 1794101400
  - 4294967295
  - 100
  - 4294967295
  - 1
  - '0x0000000000000000000000000000000000000000'
  - false
  says: the public list (key 0) costs 0.005 ETH, started 2026-11-08, has no end and allows 100 per wallet
  for:
  - what
- id: invite2
  call: '0xfd4d4db5ae13a636e370a46dc8b6e9eb9cbca136'
  fn: invites(bytes32)(uint128,uint32,uint32,uint32,uint32,uint32,address,bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  is:
  - 0
  - 1794103200
  - 4294967295
  - 3
  - 225
  - 1
  - '0x0000000000000000000000000000000000000000'
  - false
  says: list key 2 is free, 3 per wallet, capped at 225
  for:
  - what
- id: list2
  call: '0xfd4d4db5ae13a636e370a46dc8b6e9eb9cbca136'
  fn: listSupply(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: 225
  says: list key 2 has minted its cap of 225
  for:
  - what
- id: supply
  call: '0xfd4d4db5ae13a636e370a46dc8b6e9eb9cbca136'
  fn: totalSupply()(uint256)
  is: 329
  says: 329 tokens are minted at the block
  for:
  - what
- id: config
  call: '0xfd4d4db5ae13a636e370a46dc8b6e9eb9cbca136'
  fn: config()(string,uint32,uint32,uint16,uint16,uint16)
  is:
  - ipfs://bafybeidmdtalgo7tplhl3bjjmgipama7acvejytqa4jqvjajs3v6nrgkpe/
  - 10000
  - 100
  - 0
  - 0
  - 500
  says: the collection's maximum supply is 10,000
  for:
  - what
- id: setinvite
  source: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  file: src/ERC721a/ArchetypeErc721a.sol
  line: 511
  has: function setInvite(bytes32 _key, bytes32 _cid, Invite calldata _invite) external _onlyOwner {
  says: the owner can set any list again
  for:
  - notes
- id: owner
  call: '0xfd4d4db5ae13a636e370a46dc8b6e9eb9cbca136'
  fn: owner()(address)
  is: '0x65247ee6ceab2b82347b61109e3df6144afb1897'
  says: the collection's owner at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x65247ee6ceab2b82347b61109e3df6144afb1897'
  is: 145
  says: the owner has sent transactions, so its key is live
  for:
  - notes
- id: tx
  tx: '0xd13dd6e81388c84a118e4925cd844a7d82838009e2e5ec1f5c39f962cfb15eab'
  to: '0xfd4d4db5ae13a636e370a46dc8b6e9eb9cbca136'
  ok: true
  says: the mint was sent to this clone and succeeded
  for:
  - evidence-2
- id: referral
  logs: '0xfd4d4db5ae13a636e370a46dc8b6e9eb9cbca136'
  topic: '0x3ac021fde39f2f10a20f7db86bebde08b2920234662da48a7e999da900e3517e'
  from: 26374661
  to: 26374661
  topics:
  - '0x000000000000000000000000b2aef4ebd50d979c5c5e212ace1f77ece6f51c3b'
  count: 1
  has: '0000000000000000000000000000000000000000000000000000000000000003'
  says: that mint emitted a Referral for affiliate 0xb2aef4eb... with three mints, so it named an affiliate
  for:
  - evidence-2
- id: sender-nonce
  nonce: '0xf39fbf3bd9f7bfda4fd5cb30df587c9f6d6abbbe'
  is: 5081
  says: the mint's sender has sent 5,081 transactions
  for:
  - notes
- id: sender-code
  code: '0xf39fbf3bd9f7bfda4fd5cb30df587c9f6d6abbbe'
  is: delegation
  says: the mint's sender is an account with an EIP-7702 delegation
  for:
  - notes
- id: lib
  bytecode: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  has: ef61279d60b2b2e064b453250b02746b915f513b
  says: the implementation holds the logic library's address as a constant
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fd4d4db5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Kept LOW PQ-18, candidate: Tombo Soda Club affiliate mints give the ECDSA recovery all remaining
    gas; mint 0xd13dd6e8 used 194,645 of 197,357 (2,712 spare, under 3,100). Live: list 0 open, 329 of 10,000 minted;
    list 2 full, reopenable by the live owner. The replay is recorded under 0xb5fd9fff''s row, with no more-gas
    run. Refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: affiliate recovery gets all gas; step 6: live, list 0 open with 329 of 10,000, list 2 full and reopenable by the live owner"
  claims: "67b97ee803c10b2d014448717db12bcd16de354cefe47fe3a2f0f5ddd402e310"
related: []
---

## What happens

Tombo Soda Club checks an ECDSA authorization from a shared registry's signer when a mint names an affiliate, and gives the recovery all remaining gas. EIP-8151 makes that recovery cost more, so such a mint sent with a tight gas limit fails. Its paid public sale is open; the free list is full.

## Evidence

- [validate](https://etherscan.io/address/0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3#code) recovers the affiliate authorization with ECDSA, passing all remaining gas to the precompile.
- [A mint of three tokens](https://etherscan.io/tx/0xd13dd6e81388c84a118e4925cd844a7d82838009e2e5ec1f5c39f962cfb15eab) sent to this collection named an affiliate and succeeded.

## Reviewer notes

### Mechanism

The address is a minimal clone of ArchetypeErc721a (0x71210fdf...). mint and mintTo call validateAndCreditMint, which calls the linked library's validateMint (0xef61279d..., a constant in the implementation). When a mint names an affiliate (lines 232-238), AffiliateAuthorization.validate recovers a 65-byte signature over an EIP-712 digest with solady recoverCalldata and compares it with the registry's affiliateSigner (line 31). recoverCalldata calls the precompile with gas() (ECDSA.sol lines 122-123), so only the gas the sender leaves decides whether the higher EIP-8151 cost fits. Mints without an affiliate recover nothing. Transaction 0xd13dd6e8... (block 26,374,661) called mint on list key 2, quantity 3, with an affiliate; its receipt shows 194,645 gas used of a 197,357 limit, 2,712 to spare. State at the block: list key 0 at 0.005 ETH, open since 2026-11-08, no end, 100 per wallet; list key 2 free and full (225 of 225), reopenable by the owner 0x65247ee6... (nonce 145) with setInvite; 329 of 10,000 minted; the signer 0xd3f5e1d9... has no code; the clone holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: recoverCalldata forwards gas() to the precompile (ECDSA.sol lines 122-123).
- Ruled out: a closed path: list key 0 is open with no end and 329 of 10,000 minted; the live owner can reopen list key 2 with setInvite.
- Ruled out: another signed step: the transaction calls this clone's mint directly, whose only recovery is the affiliate authorization; its signer 0xd3f5e1d9... has no code.
- Ruled out: a replay not cited: the fork engine's replay of 0xd13dd6e8... succeeded as on chain and reverted under EIP-8151 alone, but it is not in this row's dossier.
- Ruled out: the affiliate signer's migration notice: the registry 0xcedc28ef... is shared with Mindtopia (0xb5fd9fff...), whose card covers it.
- Ruled out: copies: Mindtopia (0xb5fd9fff...) runs the same clone target with nothing minted and no failing transaction.

### Questions

- The replay of 0xd13dd6e8... (today ok, eip8151 reverted) is in another row's dossier, with no eip8151_more_gas run: can the reader add it here with that run, so a replay check backs the failure, the fix and the extra gas used?
- Who sets the gas limit of these mints: the sender 0xf39fbf3b... (nonce 5,081, an EIP-7702 delegated account) or the mint site it used?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

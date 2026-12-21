---
id: archetypeerc721a-069a36df-sender-gas-limits
format: 2
title: 'BSBL BABYS: affiliate mints with tight gas limits break under EIP-8151'
status: candidate
severity: LOW
justification: 'A sender''s gas limit: the recovery gets all but 1/64 of the remaining gas, so a new estimate after
  activation fixes it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x069a36df165662d021343a64ccda7220c9dfdd93'
  name: ArchetypeErc721a
  code: verified
  code_url: https://etherscan.io/address/0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3#code
  proxy_of: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  copies: 1
  admin: '0xcbf9cda12d5f52223b3bb05d809987496621bcd7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have senders of affiliate mints, and any mint page that sets their gas, re-estimate the gas limit after
  EIP-8151 activates.
evidence_level: onchain
checks:
- id: clone
  bytecode: '0x069a36df165662d021343a64ccda7220c9dfdd93'
  has: 363d3d373d3d3d363d7371210fdf8a6b7ce2deb838332f46724b8ad93fc35af43d82803e903d91602b57fd5bf3
  says: this address is an EIP-1167 clone of 0x71210fdf...3fc3
  for:
  - notes
- id: name
  call: '0x069a36df165662d021343a64ccda7220c9dfdd93'
  fn: name()(string)
  is: BSBL BABYS
  says: this clone's name() is BSBL BABYS
  for:
  - what
- id: lib-link
  bytecode: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  has: 73ef61279d60b2b2e064b453250b02746b915f513b
  says: the implementation is linked to the library 0xef61279d...513b
  for:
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
- id: validate
  source: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  file: src/ERC721a/ArchetypeLogicErc721a.sol
  lines:
  - 236
  - 238
  has: affiliateSignerRegistry.affiliateSigner()
  says: validateMint checks the authorization against the registry's affiliate signer
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  file: src/AffiliateAuthorization.sol
  line: 31
  has: if (ECDSA.recoverCalldata(digest, authorization[32:]) != affiliateSigner) {
  says: the authorization is recovered with ECDSA and compared with the signer
  for:
  - evidence-1
  - what
- id: ecdsa-gas
  source: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  file: lib/solady/src/utils/ECDSA.sol
  line: 123
  has: gas(), // Amount of gas left for the transaction.
  says: the recovery passes all remaining gas to the precompile
  for:
  - evidence-1
  - justification
  - what
- id: lib-gas
  bytecode: '0xef61279d60b2b2e064b453250b02746b915f513b'
  has: 6020600160805f805b5afa
  says: the library's recovery is a STATICCALL given GAS
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xcedc28efc543b211eab39a57b904dbefe6f844da'
  fn: affiliateSigner()(address)
  is: '0xd3f5e1d931c87c60852bd4265196e1514aab65cc'
  says: the registry's affiliate signer at the block
  for:
  - what
- id: signer-code
  code: '0xd3f5e1d931c87c60852bd4265196e1514aab65cc'
  is: empty
  says: the affiliate signer has no code at the block
  for:
  - what
- id: tx-0942
  tx: '0x09422f186f9c6c8c9d81c0468ee2c0219fa20c3333c084d7f084d8d1eb4278ac'
  to: '0x069a36df165662d021343a64ccda7220c9dfdd93'
  ok: true
  says: the tight affiliate mint was sent straight here and succeeded
  for:
  - action
  - evidence-2
  - what
- id: sender-code
  code: '0x43e47385f6b3f8bdbe02c210bf5c74b6c34ff441'
  is: empty
  says: its sender has no code
  for:
  - what
- id: inv-key
  call: '0x069a36df165662d021343a64ccda7220c9dfdd93'
  fn: invites(bytes32)(uint128,uint32,uint32,uint32,uint32,uint32,address,bool)
  args:
  - '0x2b249d1d8504b3ce6c8e9bc60299e5a2c860de9db2863edf97dbdeacb45f6014'
  is:
  - 0
  - 1794683940
  - 4294967295
  - 1
  - 200
  - 1
  - '0x0000000000000000000000000000000000000000'
  - false
  says: the allowlist invite is free, started 2026-11-14 with no end, one per wallet, capped at 200
  for:
  - what
- id: list-supply
  call: '0x069a36df165662d021343a64ccda7220c9dfdd93'
  fn: listSupply(bytes32)(uint256)
  args:
  - '0x2b249d1d8504b3ce6c8e9bc60299e5a2c860de9db2863edf97dbdeacb45f6014'
  is: 34
  says: 34 of the allowlist's 200 are minted
  for:
  - what
- id: inv-pub
  call: '0x069a36df165662d021343a64ccda7220c9dfdd93'
  fn: invites(bytes32)(uint128,uint32,uint32,uint32,uint32,uint32,address,bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is:
  - 10000000000000000
  - 1794429720
  - 4294967295
  - 20
  - 4294967295
  - 1
  - '0x0000000000000000000000000000000000000000'
  - false
  says: the public invite costs 0.01 ETH, started 2026-11-11 with no end, 20 per wallet
  for:
  - what
- id: config
  call: '0x069a36df165662d021343a64ccda7220c9dfdd93'
  fn: config()(string,uint32,uint32,uint16,uint16,uint16)
  is:
  - https://www.scatter.art/api/instareveal/wdl9zepa5b6dhqsm2reqhu0k/
  - 3333
  - 100
  - 500
  - 1000
  - 250
  says: maxSupply is 3,333 and maxBatchSize 100
  for:
  - what
- id: supply
  call: '0x069a36df165662d021343a64ccda7220c9dfdd93'
  fn: totalSupply()(uint256)
  is: 258
  says: 258 are minted at the block
  for:
  - what
- id: set-invite
  source: '0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3'
  file: src/ERC721a/ArchetypeErc721a.sol
  line: 511
  has: function setInvite(bytes32 _key, bytes32 _cid, Invite calldata _invite) external _onlyOwner {
  says: the owner can change or close an invite
  for:
  - what
- id: owner
  call: '0x069a36df165662d021343a64ccda7220c9dfdd93'
  fn: owner()(address)
  is: '0xcbf9cda12d5f52223b3bb05d809987496621bcd7'
  says: the collection's owner at the block
  for:
  - what
- id: owner-nonce
  nonce: '0xcbf9cda12d5f52223b3bb05d809987496621bcd7'
  is: 40
  says: the owner's key has sent transactions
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
- who: r-069a36df, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Kept LOW PQ-18, candidate: BSBL BABYS affiliate mints give the ECDSA recovery all remaining gas;
    mint 0x09422f18 used 159,244 of 161,675 (2,431 spare, under 3,100). Live: allowlist 34 of 200, public mint open.
    No replay on record. Refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: affiliate recovery gets all gas; step 6: live, allowlist 34 of 200 and public mint open"
  claims: "31ea962f09f7510f0f0a70b0027662d675ec5430639fb7300e96ef453ae07e2b"
related: []
---

## What happens

BSBL BABYS checks the affiliate signer's signature on mints that name an affiliate, giving ecrecover all remaining gas. Its allowlist and public mints are open at the block. A real one sent here on 2026-11-15 used all but 2,431 of its gas limit, less than the 3,100 a recovery adds under EIP-8151.

## Evidence

- [validateMint](https://etherscan.io/address/0x71210fdf8a6b7ce2deb838332f46724b8ad93fc3#code) recovers the affiliate signer with ECDSA, which gives the precompile all but 1/64 of the remaining gas.
- [A real affiliate mint](https://etherscan.io/tx/0x09422f186f9c6c8c9d81c0468ee2c0219fa20c3333c084d7f084d8d1eb4278ac) sent here succeeded with a gas limit of 161,675 and used 159,244.

## Reviewer notes

### Mechanism

EIP-1167 clone of ArchetypeErc721a 0x71210fdf...3fc3, with the library 0xef61279d...513b run by DELEGATECALL. mint and mintTo reach validateMint; when an affiliate is named (line 232) it calls AffiliateAuthorization.validate with the registry's affiliateSigner (lines 236-238), which recovers with solady ECDSA.recoverCalldata (line 31): a STATICCALL to address 1 given GAS. Mint 0x09422f18 (block 26,422,816, allowlist key 0x2b249d1d...6014, quantity 1, value 0) from 0x43e47385...f441 (no code): limit 161,675, gasUsed 159,244; logs only this clone's Referral and Transfer. The signer is touched nowhere else, so the recovery is cold (+3,100). Not re-runnable as a check: eth_call at block 26,422,815 from that sender with the same calldata passes with limit 161,165 and reverts with 161,164: 510 above the least that passes. No replay is on record. Guards at the block: allowlist invite (1 per wallet, cap 200, 34 used, started 2026-11-14, no end); public invite (0.01 ETH, 20 per wallet, started 2026-11-11, no end); maxSupply 3,333 with 258 minted, not locked. The owner 0xcbf9cda1...cd7 (no code, nonce 40) can change or close either invite with setInvite (line 511).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: solady ECDSA.recoverCalldata passes gas() to the precompile (ECDSA.sol line 123; the library's bytecode has GAS before STATICCALL).
- Ruled out: a bundled step that checks the same signer: the mint is sent straight to this clone; its receipt logs only this clone's Referral and Transfer events.
- Ruled out: a failure from code at the signer or sender: the affiliate signer 0xd3f5e1d9...65cc and the sender have no code at the block.
- Ruled out: a closed path: both invites are open at the block (limit above 0, start passed, no end) and supply is below maxSupply.
- Ruled out: the affiliate signer's migration notice (the registry owner 0x62c9de2c...de9, nonce 149, can replace it): a separate issue, not folded here, as on the Mindtopia clone 0xb5fd9fff.
- Ruled out: the sibling clone 0xfd4d4db5, which received the tight mint 0xd13dd6e8: its own row.

### Questions

- Replay 0x09422f186f9c6c8c9d81c0468ee2c0219fa20c3333c084d7f084d8d1eb4278ac with runs today, eip8151 and eip8151_more_gas: none is on record, so that it reverts under EIP-8151 rests on the on-chain gas figures and the eth_call bisect, and that more gas fixes it rests on the code forwarding all but 1/64 of the gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

---
id: onlybotstoken-fcf5306e-rotate-signer-before-migrating
format: 2
title: 'OnlyBotsToken: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Its current batch is sold out at the block. If an admin adds one, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcf5306ec78088dd85bb484816a1e37161b005e6'
  name: OnlyBotsToken
  code: verified
  code_url: https://etherscan.io/address/0xfcf5306ec78088dd85bb484816a1e37161b005e6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6861080a5dd99f5633a3612cfe34487d3e578c58'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Replace the signer with setAuthSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfcf5306ec78088dd85bb484816a1e37161b005e6'
  file: OnlyBotsToken.sol
  line: 263
  has: address recoveredSigner = ecrecover(hash, _v, _r, _s);
  says: authorize recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfcf5306ec78088dd85bb484816a1e37161b005e6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfcf5306ec78088dd85bb484816a1e37161b005e6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfcf5306ec78088dd85bb484816a1e37161b005e6'
  file: OnlyBotsToken.sol
  line: 264
  has: if (recoveredSigner != authSigner) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfcf5306ec78088dd85bb484816a1e37161b005e6'
  file: OnlyBotsToken.sol
  line: 170
  has: function setAuthSigner
  says: setAuthSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfcf5306ec78088dd85bb484816a1e37161b005e6'
  fn: authSigner()(address)
  is: '0xd81c1fd351b11b12ebdf8a8e2eedef076fef4343'
  says: The signer it keeps in storage is 0xd81c1fd351b11b12ebdf8a8e2eedef076fef4343 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xd81c1fd351b11b12ebdf8a8e2eedef076fef4343'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xfcf5306ec78088dd85bb484816a1e37161b005e6'
  file: 'OnlyBotsToken.sol'
  lines: [241, 244]
  has: 'uint256 tokenId = totalSupply() + 1; if (tokenId < 1 || tokenId > (batchOffset + batchSize)) { revert InvalidTokenId(tokenId);'
  says: 'mint reverts once the current batch is sold out'
  for: [what, justification, notes]
- id: shut-condition-2
  source: '0xfcf5306ec78088dd85bb484816a1e37161b005e6'
  file: 'OnlyBotsToken.sol'
  lines: [443, 446]
  has: 'MintStatus storage status = statuses[to]; if (!status.authorized) { revert AddressNotAuthorized(to);'
  says: 'a mint needs the authorization that authorize records'
  for: [what, notes]
- id: shut-flag
  call: '0xfcf5306ec78088dd85bb484816a1e37161b005e6'
  fn: 'getCurrentBatchInfo()(uint256,uint256,uint256)'
  is: [16, 0, 0]
  says: 'the current batch (index 16) has no token left at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xfcf5306ec78088dd85bb484816a1e37161b005e6'
  file: 'OnlyBotsToken.sol'
  lines: [135, 139]
  has: 'function appendDataContract( OnlyBotsData _onlyBotsAddress, uint256 _expectedIndex, string calldata _cid ) external onlyRole(ADMIN_ROLE) {'
  says: 'an admin can open a new batch with appendDataContract'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xfcf5306ec78088dd85bb484816a1e37161b005e6'
  fn: 'getRoleMember(bytes32,uint256)(address)'
  args: ['0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775', 0]
  is: '0x6861080a5dd99f5633a3612cfe34487d3e578c58'
  says: 'the admin is 0x6861080a5dd99f5633a3612cfe34487d3e578c58'
  for: [what, evidence-2, notes]
- id: shut-owner-count
  call: '0xfcf5306ec78088dd85bb484816a1e37161b005e6'
  fn: 'getRoleMemberCount(bytes32)(uint256)'
  args: ['0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775']
  is: 1
  says: 'it is the only admin'
  for: [notes]
- id: shut-owner-code
  code: '0x6861080a5dd99f5633a3612cfe34487d3e578c58'
  is: empty
  says: 'the admin is an account without code'
  for: [what, evidence-2, notes]
- id: shut-owner-nonce
  nonce: '0x6861080a5dd99f5633a3612cfe34487d3e578c58'
  is: 171
  says: 'the admin has sent transactions (171 at the block)'
  for: [what, evidence-2, notes]
- id: shut-paused
  call: '0xfcf5306ec78088dd85bb484816a1e37161b005e6'
  fn: 'paused()(bool)'
  is: false
  says: 'the pause that guards authorize is off at the block'
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authorize (OnlyBotsToken.sol:263-264) ecrecovers and matches authSigner (setAuthSigner :170); batch 16 sold out; live sole admin EOA can reopen with appendDataContract (:135)"
  claims: "b9ab71b4d1f7d0528f59f1432b7b1ba295cf21488322f6b174c4e963028a1023"
related: []
---

## What happens

OnlyBotsToken's authorize checks the stored signer's ECDSA signature before a wallet may mint, and at the block mint is shut: the batch is sold out. An admin can add a batch; then a signer with real code blocks new wallets. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [authorize](https://etherscan.io/address/0xfcf5306ec78088dd85bb484816a1e37161b005e6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthSigner and appendDataContract](https://etherscan.io/address/0xfcf5306ec78088dd85bb484816a1e37161b005e6#code) change the signer and add a batch; the current one is sold out at the block. Only an admin can call them.
- The signer at the block is [0xd81c…4343](https://etherscan.io/address/0xd81c1fd351b11b12ebdf8a8e2eedef076fef4343), an account without code.

## Reviewer notes

### Mechanism

authorize (OnlyBotsToken.sol, line 250) recovers a signer on line 263 and tests it on line 264 against the signer it keeps in storage (authSigner() returns 0xd81c1fd351b11b12ebdf8a8e2eedef076fef4343). Neither isValidSignature selector is in the code, so that account is never asked. setAuthSigner (OnlyBotsToken.sol, line 170) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: authorize only records a wallet (it checks nothing but the pause, which is off), and the mint it unlocks (line 444) reverts because getCurrentBatchInfo() shows batch 16 with no token left (line 242). The only admin, an account without code that has sent transactions, can add a batch with appendDataContract (line 135); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.

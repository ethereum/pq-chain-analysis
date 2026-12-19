---
id: pieversemasterkey-059a3e32-rotate-signer-before-migrating
format: 2
title: 'PieVerseMasterKey: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Private sales have ended. If the owner opens a new one, a signer with real code breaks its signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  name: PieVerseMasterKey
  code: verified
  code_url: https://etherscan.io/address/0x059a3e32072bf9472c1728b47c8cf19b05c6523c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x32d9a95aad39be3f96681381bd7bca640cb7f19c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setWhitelistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  file: PieVerseMasterKey.sol
  line: 2082
  has: address recoveredAddress = ECDSA.recover(hash, signature);
  says: mintTokens recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  file: PieVerseMasterKey.sol
  line: 2083
  has: require(whitelistSigner == recoveredAddress, "bad signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  file: PieVerseMasterKey.sol
  line: 1941
  has: function setWhitelistSigner
  says: setWhitelistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  fn: whitelistSigner()(address)
  is: '0xd7afbffbf9e16dcdb9d7cc6da16ee74482343dcb'
  says: The signer it keeps in storage is 0xd7afbffbf9e16dcdb9d7cc6da16ee74482343dcb at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xd7afbffbf9e16dcdb9d7cc6da16ee74482343dcb'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  file: PieVerseMasterKey.sol
  lines:
  - 2052
  - 2055
  has: 'categories[_categoryId].endTime >= block.timestamp, "Sale has ended"'
  says: mintTokens, the signed entry, reverts once the category's sale window has ended
  for:
  - what
  - justification
  - notes
- id: guard-private
  source: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  file: PieVerseMasterKey.sol
  line: 2072
  has: if(categories[_categoryId].isPrivate)
  says: mintTokens checks the signature only for a private category
  for:
  - what
  - notes
- id: guard-state
  call: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  fn: categories(uint256)(uint256,uint256,uint256,uint256,uint256,bool,bool,uint256)
  args:
  - 1
  is:
  - 1
  - 1661569200
  - 1661817600
  - 10
  - 500
  - true
  - true
  - 120000000000000000
  says: Private category 1 ended at 1661817600 (2022-08-30), before the block, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-0
  call: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  fn: categories(uint256)(uint256,uint256,uint256,uint256,uint256,bool,bool,uint256)
  args:
  - 0
  is:
  - 0
  - 1661558400
  - 1661687940
  - 250
  - 250
  - true
  - true
  - 0
  says: Private category 0 ended at 1661687940 (2022-08-28), before the block, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-last
  call: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  fn: categories(uint256)(uint256,uint256,uint256,uint256,uint256,bool,bool,uint256)
  args:
  - 4
  reverts: true
  says: There is no category 4
  for:
  - what
  - notes
- id: guard-state-2
  call: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  fn: categories(uint256)(uint256,uint256,uint256,uint256,uint256,bool,bool,uint256)
  args:
  - 2
  is:
  - 2
  - 1661774400
  - 1664496000
  - 10
  - 541
  - false
  - true
  - 120000000000000000
  says: Category 2 is public, so it takes no signature
  for:
  - what
  - notes
- id: guard-state-3
  call: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  fn: categories(uint256)(uint256,uint256,uint256,uint256,uint256,bool,bool,uint256)
  args:
  - 3
  is:
  - 3
  - 1661774400
  - 1697262644
  - 10
  - 359
  - false
  - true
  - 120000000000000000
  says: Category 3 is public, so it takes no signature
  for:
  - what
  - notes
- id: guard-update
  source: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  file: PieVerseMasterKey.sol
  line: 2025
  has: 'require(categories[_categoryId].startTime > block.timestamp, "Sale has started already.");'
  says: updateCategory refuses a category whose sale has started, so it cannot reopen categories 0 and 1
  for:
  - notes
- id: guard-setter
  source: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  file: PieVerseMasterKey.sol
  lines:
  - 1966
  - 1974
  has: 'function addCategory( uint256 _startTime, uint256 _endTime, uint256 _maxPerAddress, uint256 _categoryTokenCap, bool _isPrivate, bool _isActive, uint256 _price ) external onlyOwner {'
  says: The owner can open a new private category with addCategory
  for:
  - what
  - evidence-2
  - notes
- id: guard-room
  call: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  fn: totalQtyMinted()(uint256)
  is: 651
  says: 651 of the 1,000 tokens are minted, so addCategory still has room for a new category
  for:
  - what
  - notes
- id: guard-max
  call: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  fn: maxQty()(uint256)
  is: 1000
  says: The supply cap is 1,000 tokens
  for:
  - what
  - notes
- id: owner
  call: '0x059a3e32072bf9472c1728b47c8cf19b05c6523c'
  fn: owner()(address)
  is: '0x32d9a95aad39be3f96681381bd7bca640cb7f19c'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x32d9a95aad39be3f96681381bd7bca640cb7f19c'
  is: empty
  says: The owner's account has no code
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0x32d9a95aad39be3f96681381bd7bca640cb7f19c'
  min: 1
  says: The owner has sent transactions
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
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintTokens (PieVerseMasterKey.sol:2046-2083) checks whitelistSigner for private categories; 0 and 1 ended in 2022 and cannot be updated; the owner EOA can addCategory (349 left)"
  claims: "b49ee3d009403d2663ea932b92064495a68ed30b8b0cac317e2cf18206622383"
related: []
---

## What happens

PieVerseMasterKey checks the signer's ECDSA signature for private-category mints, but every private sale has ended. The owner can open a new private category; then a signer that takes real code breaks its mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintTokens](https://etherscan.io/address/0x059a3e32072bf9472c1728b47c8cf19b05c6523c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistSigner and addCategory](https://etherscan.io/address/0x059a3e32072bf9472c1728b47c8cf19b05c6523c#code) change the signer and open a new private sale; the signed sales are off, and only the owner can call them.
- The signer at the block is [0xd7af…3dcb](https://etherscan.io/address/0xd7afbffbf9e16dcdb9d7cc6da16ee74482343dcb), an account without code.

## Reviewer notes

### Mechanism

mintTokens (PieVerseMasterKey.sol, line 2046) recovers a signer on line 2082 and tests it on line 2083 against the signer it keeps in storage (whitelistSigner() returns 0xd7afbffbf9e16dcdb9d7cc6da16ee74482343dcb). Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigner (PieVerseMasterKey.sol, line 1941) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintTokens checks the signature only for a private category (line 2072) and reverts once a category's window has ended (line 2053). Private categories 0 and 1 ended in August 2022, categories 2 and 3 are public, and there is no category 4; updateCategory refuses a category whose sale has started. The owner, an account without code that has sent transactions, can open a new private category with addCategory (line 1966, onlyOwner); 651 of 1,000 tokens are minted, so the cap leaves room. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.

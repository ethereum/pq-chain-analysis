---
id: magicfolk-6ff6836a-rotate-signer-before-migrating
format: 2
title: 'MagicFolk: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Both sales are dormant; an admin can reopen them and replace the signer before it migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e'
  name: MagicFolk
  code: verified
  code_url: https://etherscan.io/address/0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7e9788608c9d5aad9660ae362c6bdc11b15e6292'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e'
  file: magic-on-chain/contracts/utils/SigVer.sol
  line: 58
  has: return msgHash.toEthSignedMessageHash().recover(signature) == _signer;
  says: _verifySigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e'
  file: magic-on-chain/contracts/tokens/MagicFolk.sol
  line: 229
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: private-sale-closed
  call: '0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e'
  fn: privateSaleActive()(bool)
  is: false
  says: The private sale is disabled.
  for: [what, justification, evidence-2, notes]
- id: public-sale-closed
  call: '0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e'
  fn: publicSaleActive()(bool)
  is: false
  says: The public sale is disabled.
  for: [what, justification, evidence-2, notes]
- id: private-sale-guard
  source: '0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e'
  file: magic-on-chain/contracts/tokens/MagicFolk.sol
  line: 365
  has: require(_privateSaleActive()
  says: Signed private minting requires an active private sale.
  for: [what, justification, notes]
- id: public-sale-guard
  source: '0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e'
  file: magic-on-chain/contracts/tokens/MagicFolk.sol
  line: 327
  has: require(_publicSaleActive()
  says: Public minting requires an active public sale.
  for: [what, justification, notes]
- id: reopen-private-sale
  source: '0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e'
  file: magic-on-chain/contracts/tokens/MagicFolk.sol
  lines: [284, 287]
  has: _privateSale = !_privateSale;
  says: The default admin can reopen the private sale while the public sale is off.
  for: [what, justification, evidence-2, action, notes]
- id: live-admin-role
  call: '0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x7e9788608c9d5aad9660ae362c6bdc11b15e6292']
  is: true
  says: The recorded admin holds the default admin role.
  for: [what, justification, evidence-2, action, notes]
- id: admin-account
  code: '0x7e9788608c9d5aad9660ae362c6bdc11b15e6292'
  is: empty
  says: The admin is an account without code.
  for: [what, justification, evidence-2, action, notes]
- id: current-supply
  call: '0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e'
  fn: totalSupply()(uint256)
  is: 1896
  says: The collection has remaining mint capacity.
  for: [notes]
- id: migration-mints
  call: '0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e'
  fn: _migrationMints()(uint256)
  is: 539
  says: The sale counter subtracts the migration allocation.
  for: [notes]
- id: team-mints
  call: '0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e'
  fn: _teamMinted()(uint256)
  is: 49
  says: The sale counter subtracts the team allocation.
  for: [notes]
- id: sale-cap
  call: '0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e'
  fn: MAX_MINT()(uint256)
  is: 4318
  says: The signed sale allocation exceeds its used count.
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: SigVer.sol:58 compares the ECDSA-recovered address with the stored _signer, and no isValidSignature selector exists; setSignerAddress (MagicFolk.sol:229) is admin-only and admin 0x7e97 holds the role."
  claims: "2e25faa90122dd3b92432a98c05f95df0678c74cb03ff98f121d82e805dda955"
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SigVer.sol:58 and safeMintPrivate require the stored signer's ECDSA signature; checked sale flags, capacity and admin role establish dormancy with reopening and signer rotation available."
  claims: "ad137d77bbe3917d339705947070e7ac76b4c265d5ae818da1321af9d5124718"
related: []
---

## What happens

MagicFolk's signed minting is dormant because both sales are disabled. An admin can reopen a sale and replace its signer. If reopened with a signer that has moved to real code, its signatures fail; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySigner](https://etherscan.io/address/0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [Sale controls](https://etherscan.io/address/0x6ff6836ad7552c6f1d624dda85dbc881fe3de64e#code) show both sales disabled; a live admin can reopen the private sale and replace the signer.

## Reviewer notes

### Mechanism

_verifySigner (magic-on-chain/contracts/utils/SigVer.sol, line 53) recovers a signer on line 58 and tests it on line 58 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (magic-on-chain/contracts/tokens/MagicFolk.sol, line 229) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Both sale getters return false. safeMintPrivate and safeMintPublic require their respective sale flags. togglePrivateSale can reopen the private branch while the public branch is off; the recorded admin holds DEFAULT_ADMIN_ROLE and has no code.
- Supply is 1896, team mints 49 and migration mints 539. With no external burn, _soldOut's count is 1308, below MAX_MINT 4318. A fresh recipient has unused signed allowance; minting has no external dependency beyond its recipient callback.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading finds both sales dormant, with remaining capacity and a live admin able to reopen them.

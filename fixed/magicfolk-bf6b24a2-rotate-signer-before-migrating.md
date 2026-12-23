---
id: magicfolk-bf6b24a2-rotate-signer-before-migrating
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
  address: '0xbf6b24a251167b8daf7fe524046b119b2f60c114'
  name: MagicFolk
  code: verified
  code_url: https://etherscan.io/address/0xbf6b24a251167b8daf7fe524046b119b2f60c114#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7e9788608c9d5aad9660ae362c6bdc11b15e6292'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbf6b24a251167b8daf7fe524046b119b2f60c114'
  file: magic-on-chain/contracts/utils/SigVer.sol
  line: 58
  has: return msgHash.toEthSignedMessageHash().recover(signature) == _signer;
  says: _verifySigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbf6b24a251167b8daf7fe524046b119b2f60c114'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbf6b24a251167b8daf7fe524046b119b2f60c114'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbf6b24a251167b8daf7fe524046b119b2f60c114'
  file: magic-on-chain/contracts/tokens/MagicFolk.sol
  line: 213
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xc80f2f0598db841f48afa998fb70122e37361f4a'
  is: empty
  says: The configured signer has no code.
  for:
  - action
  - evidence-3
  - justification
  - what
- id: configured-signer
  call: '0xbf6b24a251167b8daf7fe524046b119b2f60c114'
  fn: _signer()(address)
  is: '0xc80f2f0598db841f48afa998fb70122e37361f4a'
  says: This is the configured signing account.
  for: [evidence-3, notes]
- id: private-sale-closed
  call: '0xbf6b24a251167b8daf7fe524046b119b2f60c114'
  fn: privateSaleActive()(bool)
  is: false
  says: The private sale is disabled.
  for: [what, justification, evidence-2, notes]
- id: public-sale-closed
  call: '0xbf6b24a251167b8daf7fe524046b119b2f60c114'
  fn: publicSaleActive()(bool)
  is: false
  says: The public sale is disabled.
  for: [what, justification, evidence-2, notes]
- id: private-sale-guard
  source: '0xbf6b24a251167b8daf7fe524046b119b2f60c114'
  file: magic-on-chain/contracts/tokens/MagicFolk.sol
  line: 362
  has: require(_privateSaleActive()
  says: Signed private minting requires an active private sale.
  for: [what, justification, notes]
- id: public-sale-guard
  source: '0xbf6b24a251167b8daf7fe524046b119b2f60c114'
  file: magic-on-chain/contracts/tokens/MagicFolk.sol
  line: 322
  has: require(_publicSaleActive()
  says: Public minting requires an active public sale.
  for: [what, justification, notes]
- id: reopen-private-sale
  source: '0xbf6b24a251167b8daf7fe524046b119b2f60c114'
  file: magic-on-chain/contracts/tokens/MagicFolk.sol
  lines: [279, 283]
  has: _privateSale = !_privateSale;
  says: The default admin can reopen the private sale while the public sale is off.
  for: [what, justification, evidence-2, action, notes]
- id: live-admin-role
  call: '0xbf6b24a251167b8daf7fe524046b119b2f60c114'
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
  call: '0xbf6b24a251167b8daf7fe524046b119b2f60c114'
  fn: totalSupply()(uint256)
  is: 594
  says: The collection has remaining mint capacity.
  for: [notes]
- id: team-mints
  call: '0xbf6b24a251167b8daf7fe524046b119b2f60c114'
  fn: _teamMinted()(uint256)
  is: 101
  says: The sale counter subtracts the team allocation.
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned checks and source confirm dormant, reopenable private minting trusts a replaceable ECDSA signer, with no equivalent unsigned private mint or duplicate finding."
  claims: "21b01f1d2789b0b6747b82a593d79e2c0a6d8fbd4be75cfb658664ac9cfbacf5"
related: []
---

## What happens

MagicFolk's signed minting is dormant because both sales are disabled. An admin can reopen a sale and replace its signer. If reopened with a signer that has moved to real code, its signatures fail; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySigner](https://etherscan.io/address/0xbf6b24a251167b8daf7fe524046b119b2f60c114#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [Sale controls](https://etherscan.io/address/0xbf6b24a251167b8daf7fe524046b119b2f60c114#code) show both sales disabled; a live admin can reopen the private sale and replace the signer.
- Its configured signer is [0xc80f…1f4a](https://etherscan.io/address/0xc80f2f0598db841f48afa998fb70122e37361f4a), an account without code.

## Reviewer notes

### Mechanism

_verifySigner (magic-on-chain/contracts/utils/SigVer.sol, line 53) recovers a signer on line 58 and tests it on line 58 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (magic-on-chain/contracts/tokens/MagicFolk.sol, line 213) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Both sale getters return false. safeMintPrivate and safeMintPublic require their respective sale flags. togglePrivateSale can reopen the private branch while the public branch is off; the recorded admin holds DEFAULT_ADMIN_ROLE and has no code.
- Supply is 594 and team mints 101. There is no external burn; the sale counter is 493, below its fixed allocation. A fresh recipient has unused signed allowance; _safeMint increments the ID, mints and sets local stats without an external dependency beyond the recipient callback.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading finds both sales dormant, with remaining capacity and a live admin able to reopen them.

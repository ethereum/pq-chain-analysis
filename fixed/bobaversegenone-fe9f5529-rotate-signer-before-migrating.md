---
id: bobaversegenone-fe9f5529-rotate-signer-before-migrating
format: 2
title: 'BobaverseGenOne: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist mint is paused. If the owner unpauses it, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe9f55295d711eb2f00686be5654a28003cd631e'
  name: BobaverseGenOne
  code: verified
  code_url: https://etherscan.io/address/0xfe9f55295d711eb2f00686be5654a28003cd631e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x269055c9f3fc51319cc9e933d4da3d879a45ff30'
value:
  usd: 993
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfe9f55295d711eb2f00686be5654a28003cd631e'
  file: contracts/BobaverseGenOne.sol
  line: 103
  has: require((getSigner(msg.sender, _limit, _signature) == signer), "Invalid Signature");
  says: mintWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfe9f55295d711eb2f00686be5654a28003cd631e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfe9f55295d711eb2f00686be5654a28003cd631e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xfe9f55295d711eb2f00686be5654a28003cd631e'
  file: contracts/BobaverseGenOne.sol
  line: 71
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xd3c30cad88f5572c861e2e8244bec49223cf625a'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xfe9f55295d711eb2f00686be5654a28003cd631e'
  file: 'contracts/BobaverseGenOne.sol'
  line: 101
  has: 'require(!pausedWhitelist, "Whitelist Paused");'
  says: mintWhitelist, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xfe9f55295d711eb2f00686be5654a28003cd631e'
  fn: 'pausedWhitelist()(bool)'
  is: true
  says: At the block pausedWhitelist() is true, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xfe9f55295d711eb2f00686be5654a28003cd631e'
  file: 'contracts/BobaverseGenOne.sol'
  lines:
  - 59
  - 60
  has: 'function setPausedWhitelist(bool newState) external onlyOwner {'
  says: The owner can unpause it with setPausedWhitelist
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xfe9f55295d711eb2f00686be5654a28003cd631e'
  fn: 'owner()(address)'
  is: '0x269055c9f3fc51319cc9e933d4da3d879a45ff30'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(!pausedWhitelist, \"Whitelist Paused\");') that fails at the block ( fn: 'pausedWhitelist()(bool)'  is: true ); the owner, an account without code, can reopen it ('function setPausedWhitelist(bool newState) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "5b9469313bcb9bd02add7fc600c3c61702356951f58dd2d699acfc2268da2b91"
related: []
---

## What happens

BobaverseGenOne checks the signer's ECDSA signature for whitelist mints, but the whitelist mint is paused. The owner can unpause it; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintWhitelist](https://etherscan.io/address/0xfe9f55295d711eb2f00686be5654a28003cd631e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPausedWhitelist](https://etherscan.io/address/0xfe9f55295d711eb2f00686be5654a28003cd631e#code) change the signer and unpause the whitelist mint, which is paused; only the owner can call them.
- The address recovered in its latest signature check on record is [0xd3c3…625a](https://etherscan.io/address/0xd3c30cad88f5572c861e2e8244bec49223cf625a), an account without code.

## Reviewer notes

### Mechanism

mintWhitelist (contracts/BobaverseGenOne.sol, line 98) recovers a signer on line 103 and tests it on line 103 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/BobaverseGenOne.sol, line 71) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: pausedWhitelist() is true, so mintWhitelist, the signed entry, reverts at line 101. The owner, an account without code that has sent transactions, can unpause it with setPausedWhitelist (line 59); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.

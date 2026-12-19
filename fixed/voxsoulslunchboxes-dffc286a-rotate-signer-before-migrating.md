---
id: voxsoulslunchboxes-dffc286a-rotate-signer-before-migrating
format: 2
title: 'VoxSoulsLunchboxes: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Minting is paused. If the owner unpauses it, a signer with real code stops lunchbox mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdffc286a5310d829783211035e47cdec12ddacca'
  name: VoxSoulsLunchboxes
  code: verified
  code_url: https://etherscan.io/address/0xdffc286a5310d829783211035e47cdec12ddacca#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbed0b97cfc92c4345910304787fb0ff2775b675'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Replace the signer with setImportantAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdffc286a5310d829783211035e47cdec12ddacca'
  file: contracts/signing.sol
  line: 38
  has: return (recoverSigner(message, sig) == importantAddress);
  says: isValidData recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdffc286a5310d829783211035e47cdec12ddacca'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdffc286a5310d829783211035e47cdec12ddacca'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xdffc286a5310d829783211035e47cdec12ddacca'
  file: contracts/signing.sol
  line: 17
  has: function setImportantAddress
  says: setImportantAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdffc286a5310d829783211035e47cdec12ddacca'
  fn: importantAddress()(address)
  is: '0xddb7dc32fd0a0f65e6ac01c4dc551e10741a9abc'
  says: The signer it keeps in storage is 0xddb7dc32fd0a0f65e6ac01c4dc551e10741a9abc at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xddb7dc32fd0a0f65e6ac01c4dc551e10741a9abc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard
  source: '0xdffc286a5310d829783211035e47cdec12ddacca'
  file: 'contracts/souls.sol'
  line: 214
  has: ') public payable nonReentrant whenNotPaused {'
  says: 'mintLunchbox runs only when not paused, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0xdffc286a5310d829783211035e47cdec12ddacca'
  fn: 'paused()(bool)'
  is: 'true'
  says: 'The contract is paused at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0xdffc286a5310d829783211035e47cdec12ddacca'
  file: 'contracts/souls.sol'
  line: 138
  has: 'function unpause() public onlyOwner {'
  says: 'The owner can unpause'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0xdffc286a5310d829783211035e47cdec12ddacca'
  fn: 'owner()(address)'
  is: '0xcbed0b97cfc92c4345910304787fb0ff2775b675'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0xcbed0b97cfc92c4345910304787fb0ff2775b675'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0xcbed0b97cfc92c4345910304787fb0ff2775b675'
  min: 167
  says: 'The account''s transaction count at the block'
  for:
  - notes
- id: guard-batch
  source: '0xdffc286a5310d829783211035e47cdec12ddacca'
  file: 'contracts/souls.sol'
  line: 239
  has: ') public payable nonReentrant whenNotPaused {'
  says: 'batchMintLunchboxes also runs only when not paused'
  for:
  - what
  - evidence-1
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: mintLunchbox/batchMintLunchboxes whenNotPaused (souls.sol:214,239), paused; owner without code can unpause and set the signer"
  claims: "708e78926c04bb7bc4c6007ff436ab298f20d24facbc5c95b44ea2a8052e601a"
related: []
---

## What happens

VoxSoulsLunchboxes' mintLunchbox and batchMintLunchboxes are dormant: the contract is paused. The owner can unpause it; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mintLunchbox and batchMintLunchboxes](https://etherscan.io/address/0xdffc286a5310d829783211035e47cdec12ddacca#code) run only when not paused, then check an ECDSA signature against the stored signer.
- [unpause and setImportantAddress](https://etherscan.io/address/0xdffc286a5310d829783211035e47cdec12ddacca#code) reopen minting and replace the signer; only the owner can call them.
- The contract is paused; the owner is [0xcbed…b675](https://etherscan.io/address/0xcbed0b97cfc92c4345910304787fb0ff2775b675), an account without code.

## Reviewer notes

### Mechanism

isValidData (contracts/signing.sol, line 28) recovers a signer on line 38 and tests it on line 38 against the signer it keeps in storage (importantAddress() returns 0xddb7dc32fd0a0f65e6ac01c4dc551e10741a9abc). Neither isValidSignature selector is in the code, so that account is never asked. setImportantAddress (contracts/signing.sol, line 17) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused is true and mintLunchbox (line 214) and batchMintLunchboxes (line 239) need it false. The owner, an account without code that has sent transactions, can call unpause (line 138); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused mint and the owner's unpause that reopens it; migration notice and rating stand.

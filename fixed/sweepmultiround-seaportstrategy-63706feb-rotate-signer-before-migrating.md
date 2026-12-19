---
id: sweepmultiround-seaportstrategy-63706feb-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sweep has ended. If the owner reopens funding by an upgrade, a signer with real code breaks it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63706febe9c35ac2f31f997bced99b2b9beeb3cb'
  name: SweepMultiRound_SeaportStrategy
  code: verified
  code_url: https://etherscan.io/address/0xf5486536d54285210cdab3df4dc4817e688e9ee8#code
  proxy_of: '0xf5486536d54285210cdab3df4dc4817e688e9ee8'
  copies: 2
  family: 60a2c4bba37331cc90cbd6128b3c8860
  upgradeable: 'yes'
  admin: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
value:
  usd: 11
  basis: held
activity:
  txs_90d: 73
impact: liveness
action: Replace the signer with setKeeper before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf5486536d54285210cdab3df4dc4817e688e9ee8'
  file: src/base/RoundStorage.sol
  line: 302
  has: return ECDSA.recover(hashFundingBatch(batch), signature) == keeper;
  says: _isKeeperSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf5486536d54285210cdab3df4dc4817e688e9ee8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf5486536d54285210cdab3df4dc4817e688e9ee8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf5486536d54285210cdab3df4dc4817e688e9ee8'
  file: src/core/AdminControls.sol
  line: 120
  has: function setKeeper
  says: setKeeper changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x63706febe9c35ac2f31f997bced99b2b9beeb3cb'
  fn: keeper()(address)
  is: '0x94d84a02448856005124c678dd435fe3b87f54c7'
  says: The signer it keeps in storage is 0x94d84a02448856005124c678dd435fe3b87f54c7 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x94d84a02448856005124c678dd435fe3b87f54c7'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xf5486536d54285210cdab3df4dc4817e688e9ee8'
  file: 'src/core/TicketPurchase.sol'
  line: 20
  has: 'if (round.status != RoundStatus.Active || batch.roundId != currentRoundId) revert RoundNotActive();'
  says: 'fundTickets, the signed entry, reverts unless the current round is active'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x63706febe9c35ac2f31f997bced99b2b9beeb3cb'
  data: '0x606a528300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x3df07da5'
  says: 'a simulated fundTickets for round 16 reverts with RoundNotActive at the block'
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-round
  call: '0x63706febe9c35ac2f31f997bced99b2b9beeb3cb'
  fn: 'currentRoundId()(uint256)'
  is: 16
  says: 'the current round is round 16'
  for:
  - what
  - notes
- id: guard-state-ended
  call: '0x63706febe9c35ac2f31f997bced99b2b9beeb3cb'
  fn: 'sweepCompleted()(bool)'
  is: true
  says: 'the sweep is completed at the block'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-ended-set
  source: '0xf5486536d54285210cdab3df4dc4817e688e9ee8'
  file: 'src/core/PurchaseManager.sol'
  line: 46
  has: 'sweepCompleted = true;'
  says: 'a bought final round completes the sweep'
  for:
  - what
  - notes
- id: guard-ended-blocks
  source: '0xf5486536d54285210cdab3df4dc4817e688e9ee8'
  file: 'src/core/AdminControls.sol'
  line: 175
  has: 'if (sweepCompleted) revert SweepEnded();'
  says: 'openRound and setRoundParams cannot activate a round once the sweep is completed'
  for:
  - what
  - notes
- id: guard-advance
  source: '0xf5486536d54285210cdab3df4dc4817e688e9ee8'
  file: 'src/core/AdminControls.sol'
  line: 56
  has: 'if (round.status != RoundStatus.Failed) revert InvalidRound();'
  says: 'advanceToNextRound needs a failed round'
  for:
  - notes
- id: guard-setter
  source: '0xf5486536d54285210cdab3df4dc4817e688e9ee8'
  file: 'src/base/RoundStorage.sol'
  line: 413
  has: 'function _authorizeUpgrade(address) internal override onlyOwner { }'
  says: 'only the owner can upgrade the contract, the way to reopen funding'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-setter-2
  source: '0xf5486536d54285210cdab3df4dc4817e688e9ee8'
  file: 'dependencies/openzeppelin-contracts-5.6.1/contracts/proxy/utils/UUPSUpgradeable.sol'
  line: 88
  has: 'function upgradeToAndCall(address newImplementation, bytes memory data) public payable virtual onlyProxy {'
  says: 'upgradeToAndCall replaces the code behind the proxy'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x63706febe9c35ac2f31f997bced99b2b9beeb3cb'
  fn: 'owner()(address)'
  is: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
  says: 'the owner who can upgrade the contract'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner-code
  code: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
  is: delegation
  target: '0x69007702764179f14f51cdce752f4f775d74e139'
  says: 'the owner is an account with an EIP-7702 delegation: an ECDSA key controls it'
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
  min: 828
  says: 'the owner has sent transactions'
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: fundTickets needs an Active current round (TicketPurchase.sol:20) and reverts at the block; sweepCompleted is true and blocks _setRoundParams, so only an owner UUPS upgrade (live owner) reopens it"
  claims: "3a104db6df2cfa1b7609a5848ae878d749eea858381a3ac1bb50cc45cb48923a"
related: []
---

## What happens

This contract checks the keeper's ECDSA signature when tickets are funded, but the sweep has ended. The owner can reopen funding only by upgrading the contract; then a keeper that takes real code breaks it. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_isKeeperSignature](https://etherscan.io/address/0xf5486536d54285210cdab3df4dc4817e688e9ee8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setKeeper and upgradeToAndCall](https://etherscan.io/address/0xf5486536d54285210cdab3df4dc4817e688e9ee8#code) change the signer and the code; only the owner can call them. Ticket funding is off: the sweep has ended.
- The signer at the block is [0x94d8…54c7](https://etherscan.io/address/0x94d84a02448856005124c678dd435fe3b87f54c7), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

_isKeeperSignature (src/base/RoundStorage.sol, line 301) recovers a signer on line 302 and tests it on line 302 against the signer it keeps in storage (keeper() returns 0x94d84a02448856005124c678dd435fe3b87f54c7). Neither isValidSignature selector is in the code, so that account is never asked. setKeeper (src/core/AdminControls.sol, line 120) writes it. The signer's account holds an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentRoundId() is 16 and sweepCompleted() is true (set when a final round is bought, PurchaseManager.sol line 46), so fundTickets, the signed entry, reverts at TicketPurchase.sol line 20 (a simulated call reverts with RoundNotActive). openRound and setRoundParams revert once the sweep is completed (AdminControls.sol line 175), and advanceToNextRound needs a failed round (line 56). The owner, an account with an EIP-7702 delegation that has sent transactions, can reopen it only by an upgrade (_authorizeUpgrade, RoundStorage.sol line 413); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.

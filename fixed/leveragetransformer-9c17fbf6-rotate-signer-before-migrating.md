---
id: leveragetransformer-9c17fbf6-rotate-signer-before-migrating
format: 2
title: 'LeverageTransformer: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The vault bars this transformer. If its 2-of-3 Safe allows it again, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c17fbf6abfe39cc0d597e6786f6388e59dcc126'
  name: LeverageTransformer
  code: verified
  code_url: https://etherscan.io/address/0x9c17fbf6abfe39cc0d597e6786f6388e59dcc126#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc5f5e4e6dbd759a9ac9890de04035b792af641c3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setTrustedSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x9c17fbf6abfe39cc0d597e6786f6388e59dcc126'
  file: contracts/rb7.sol
  line: 711
  has: if (!isTrustedSigner[hash.recover(params.signature)]) revert InvalidSignature();
  says: _verifySignatureMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9c17fbf6abfe39cc0d597e6786f6388e59dcc126'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9c17fbf6abfe39cc0d597e6786f6388e59dcc126'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9c17fbf6abfe39cc0d597e6786f6388e59dcc126'
  file: contracts/rb7.sol
  line: 444
  has: function setTrustedSigner
  says: setTrustedSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vault-allowlist
  call: '0xa2754543f69dc036764bbfad16d2a74f5cd15667'
  fn: transformerAllowList(address)(bool)
  args: ['0x9c17fbf6abfe39cc0d597e6786f6388e59dcc126']
  is: false
  says: The vault does not allow this transformer at the block
  for:
  - what
  - evidence-2
  - evidence-3
  - justification
  - notes
- id: vault-gate
  source: '0xa2754543f69dc036764bbfad16d2a74f5cd15667'
  file: src/V3Vault.sol
  lines: [528, 530]
  has: 'if (tokenId == 0 || !transformerAllowList[transformer]) { revert TransformNotAllowed(); }'
  says: transform reverts TransformNotAllowed unless the transformer is allow-listed
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: vault-setter
  source: '0xa2754543f69dc036764bbfad16d2a74f5cd15667'
  file: src/V3Vault.sol
  line: 858
  has: 'function setTransformer(address transformer, bool active) external onlyOwner {'
  says: The vault's owner can allow-list the transformer
  for:
  - what
  - action
  - evidence-2
  - notes
- id: vault-owner
  call: '0xa2754543f69dc036764bbfad16d2a74f5cd15667'
  fn: owner()(address)
  is: '0xff2dc15bb5ffd7d2a1e9dc6bb63b6c78a3d72145'
  says: The vault's owner is the TimelockController
  for:
  - what
  - action
  - evidence-3
  - notes
- id: timelock-delay
  call: '0xff2dc15bb5ffd7d2a1e9dc6bb63b6c78a3d72145'
  fn: getMinDelay()(uint256)
  is: 172800
  says: The timelock's minimum delay is 2 days
  for:
  - what
  - evidence-3
  - notes
- id: proposer-safe
  call: '0xff2dc15bb5ffd7d2a1e9dc6bb63b6c78a3d72145'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1', '0xaac25e85e752425dd1a92674ceeaf603758d3124']
  is: true
  says: The Safe holds PROPOSER_ROLE
  for:
  - action
  - evidence-3
  - notes
- id: executor-safe
  call: '0xff2dc15bb5ffd7d2a1e9dc6bb63b6c78a3d72145'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63', '0xaac25e85e752425dd1a92674ceeaf603758d3124']
  is: true
  says: The Safe holds EXECUTOR_ROLE
  for:
  - action
  - evidence-3
  - notes
- id: proposer-not-open
  call: '0xff2dc15bb5ffd7d2a1e9dc6bb63b6c78a3d72145'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1', '0x0000000000000000000000000000000000000000']
  is: false
  says: PROPOSER_ROLE is not open to everyone
  for:
  - notes
- id: executor-not-open
  call: '0xff2dc15bb5ffd7d2a1e9dc6bb63b6c78a3d72145'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63', '0x0000000000000000000000000000000000000000']
  is: false
  says: EXECUTOR_ROLE is not open to everyone
  for:
  - notes
- id: safe-threshold
  call: '0xaac25e85e752425dd1a92674ceeaf603758d3124'
  fn: getThreshold()(uint256)
  is: 2
  says: The Safe needs 2 of its 3 owners to act
  for:
  - action
  - evidence-3
  - notes
- id: safe-code
  code: '0xaac25e85e752425dd1a92674ceeaf603758d3124'
  is: contract
  says: The Safe is a live contract
  for:
  - notes
- id: role-grant-count
  logs: '0xff2dc15bb5ffd7d2a1e9dc6bb63b6c78a3d72145'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23391941
  to: 23391941
  count: 5
  says: All 5 of the timelock's RoleGranted events were emitted at its deploy block; none later revoked or granted a different holder
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: rb7.sol:711 checks the ECDSA-recovered signer against stored isTrustedSigner; no 1271 selector in code; owner-only setTrustedSigner (line 444) rotates it, and the owner is a live 7702 account"
  claims: "301f1dc77d65575b59a22ebe756604d14577c47b1901431b61f01c7d8dd90046"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rb7.sol:711 ECDSA-only isTrustedSigner, setTrustedSigner:444 rotates; revertVault is V3Vault, allowList false but timelocked Safe can reopen via setTransformer:858"
  claims: "711b5c0475da2cd8150be2f6869627b964943fcd98e1c48289823d5e57919f19"
related: []
---

## What happens

LeverageTransformer's mint functions are onlyVault, reached only via the vault's transform(), which it refuses for this transformer. Its owning Safe (2 of 3) can schedule setTransformer on a 2-day timelock to allow it; mint then needs the signer's ECDSA signature, refused if it takes real code.

## Evidence

- [LeverageTransformer](https://etherscan.io/address/0x9c17fbf6abfe39cc0d597e6786f6388e59dcc126#code) gates leverageMint/Up/Down/Close to onlyVault, reached only via the Vault's transform().
- [V3Vault.transform](https://etherscan.io/address/0xa2754543f69dc036764bbfad16d2a74f5cd15667#code) reverts TransformNotAllowed unless transformerAllowList[transformer] is set; setTransformer sets it, only the vault's owner.
- transformerAllowList is false for this transformer; the vault's owner is a [2-of-3 Safe](https://etherscan.io/address/0xaac25e85e752425dd1a92674ceeaf603758d3124) behind a 2-day TimelockController.

## Reviewer notes

### Mechanism

_verifySignatureMint (contracts/rb7.sol, line 702) recovers a signer on line 711 and tests it on line 711 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (contracts/rb7.sol, line 444) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: V3Vault.transformerAllowList(this transformer) (line 154) is false, so transform() (line 528) always reverts TransformNotAllowed before ever reaching onlyVault's leverageMint/Up/Down/Close. The vault's owner is TimelockController 0xff2dc15bb5ffd7d2a1e9dc6bb63b6c78a3d72145 (getMinDelay 172,800s); its only PROPOSER_ROLE and EXECUTOR_ROLE holder is Safe 0xaac25e85e752425dd1a92674ceeaf603758d3124 (threshold 2 of 3 live owners); the zero address holds neither role. That Safe can schedule and, after 2 days, execute setTransformer (line 858) to reopen the path; it is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states V3Vault bars this transformer and the owning 2-of-3 Safe's timelocked setTransformer that reopens it; migration notice and rating stand.

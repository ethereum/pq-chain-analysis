---
id: safupoolv8-a170f093-rotate-signer-before-migrating
format: 2
title: 'SAFUPoolV8: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'It is paused with nothing staked at the block. If the owner unpauses it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa170f0937dec353c1806eac0c3d559524d458641'
  name: SAFUPoolV8
  code: verified
  code_url: https://etherscan.io/address/0xa170f0937dec353c1806eac0c3d559524d458641#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setOracle before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa170f0937dec353c1806eac0c3d559524d458641'
  file: contracts/SAFUPoolV8.sol
  line: 422
  has: require(ECDSA.recover(ethHash, sig) == oracle, "invalid oracle sig");
  says: submitClaim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa170f0937dec353c1806eac0c3d559524d458641'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa170f0937dec353c1806eac0c3d559524d458641'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa170f0937dec353c1806eac0c3d559524d458641'
  file: contracts/SAFUPoolV8.sol
  line: 928
  has: function setOracle
  says: setOracle changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa170f0937dec353c1806eac0c3d559524d458641'
  fn: oracle()(address)
  is: '0x5a648f7037f32817996fc12d660425b5b9b1bdfb'
  says: The signer it keeps in storage is 0x5a648f7037f32817996fc12d660425b5b9b1bdfb at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x5a648f7037f32817996fc12d660425b5b9b1bdfb'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xa170f0937dec353c1806eac0c3d559524d458641'
  file: 'contracts/SAFUPoolV8.sol'
  line: 406
  has: ') external whenNotPaused {'
  says: 'submitClaim reverts while the contract is paused'
  for: [what, justification, notes]
- id: shut-condition-stake
  source: '0xa170f0937dec353c1806eac0c3d559524d458641'
  file: 'contracts/SAFUPoolV8.sol'
  line: 428
  has: 'require(s.amount > 0,            "wallet not staked");'
  says: 'submitClaim reverts unless the claimed wallet has a stake'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xa170f0937dec353c1806eac0c3d559524d458641'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: submitClaim is shut'
  for: [what, justification, evidence-2, notes]
- id: shut-flag-stake
  call: '0xa170f0937dec353c1806eac0c3d559524d458641'
  fn: 'totalStaked()(uint256)'
  is: 0
  says: 'nothing is staked at the block, so no wallet can be claimed for'
  for: [what, justification, evidence-2, notes]
- id: shut-setter
  source: '0xa170f0937dec353c1806eac0c3d559524d458641'
  file: 'contracts/SAFUPoolV8.sol'
  line: 963
  has: 'function unpause() external onlyOwner { _unpause(); }'
  says: 'the owner can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-setter-stake
  source: '0xa170f0937dec353c1806eac0c3d559524d458641'
  file: 'contracts/SAFUPoolV8.sol'
  lines: [256, 259]
  has: 'function stakeETH('
  says: 'once unpaused, any account can stake with stakeETH'
  for: [what, evidence-2, notes]
- id: shut-cap
  call: '0xa170f0937dec353c1806eac0c3d559524d458641'
  fn: 'maxPoolSize()(uint256)'
  is: 60000000000000000000
  says: 'the pool cap leaves room for a stake (60 ETH, nothing staked)'
  for: [what, notes]
- id: shut-staker
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args: ['0x28c6c06298d514db089934071355e5743bf21d60']
  is: 808372370443491800
  says: 'an account holds more than the 0.01 ETH minimum stake at the block'
  for: [what, notes]
- id: shut-staker-code
  code: '0x28c6c06298d514db089934071355e5743bf21d60'
  is: empty
  says: 'that account has no code, so a key can send the stake'
  for: [what, notes]
- id: shut-owner
  call: '0xa170f0937dec353c1806eac0c3d559524d458641'
  fn: 'owner()(address)'
  is: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
  says: 'the owner, who may call unpause'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
  is: empty
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-owner-nonce
  nonce: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
  min: 1
  says: 'the owner has sent transactions'
  for: [what, notes]
- id: shut-no-renounce
  source: '0xa170f0937dec353c1806eac0c3d559524d458641'
  file: 'contracts/SAFUPoolV8.sol'
  lines: [948, 949]
  has: 'revert("SAFU: renounce disabled");'
  says: 'the owner cannot be renounced, so the pause is not permanent'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: submitClaim recovers only the stored oracle (line 422), setOracle rotates it; paused with nothing staked, but the live owner (nonce 38) can unpause and anyone can stake 0.01 ETH (lines 256-264)"
  claims: "92a9d10b9ce7b4aae054f48e76afd49a5ea49b44735d30171a9cc409e435c6bc"
related: []
---

## What happens

SAFUPoolV8's submitClaim checks the stored oracle's ECDSA signature; at the block it is shut: paused, with nothing staked. The owner can unpause it and anyone can then stake; then a signer with real code breaks it. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [submitClaim](https://etherscan.io/address/0xa170f0937dec353c1806eac0c3d559524d458641#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOracle](https://etherscan.io/address/0xa170f0937dec353c1806eac0c3d559524d458641#code) changes the signer; only the owner can call it. Claims are shut at the block, paused with nothing staked, until the owner calls [unpause](https://etherscan.io/address/0xa170f0937dec353c1806eac0c3d559524d458641#code) and someone stakes.
- The signer at the block is [0x5a64…bdfb](https://etherscan.io/address/0x5a648f7037f32817996fc12d660425b5b9b1bdfb), an account without code.

## Reviewer notes

### Mechanism

submitClaim (contracts/SAFUPoolV8.sol, line 398) recovers a signer on line 422 and tests it on line 422 against the signer it keeps in storage (oracle() returns 0x5a648f7037f32817996fc12d660425b5b9b1bdfb). Neither isValidSignature selector is in the code, so that account is never asked. setOracle (contracts/SAFUPoolV8.sol, line 928) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block, so submitClaim reverts (line 406), and totalStaked() is 0, so line 428 refuses every wallet. The owner, an account without code that has sent transactions, can unpause it (line 963); then any account with 0.01 ETH can stake with stakeETH (line 256) under the 60 ETH pool cap. renounceOwnership reverts (line 949); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#513) states the shut signed path and how it reopens; migration notice and rating stand.

---
id: mutantkongzlab-030a868a-rotate-signer-before-migrating
format: 2
title: 'MutantKongzLab: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Presale is shut: supply equals the cap. The owner can raise the cap; then a signer with real code breaks presale buys.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x030a868aa956ab97f6ed4431663ea0f7db0f9aed'
  name: MutantKongzLab
  code: verified
  code_url: https://etherscan.io/address/0x030a868aa956ab97f6ed4431663ea0f7db0f9aed#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0eecf11819a8929513d6ddfd50219caacfbc494d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 130
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x030a868aa956ab97f6ed4431663ea0f7db0f9aed'
  file: contracts/MutantKongzLab.sol
  line: 124
  has: return ECDSA.recover(ECDSA.toEthSignedMessageHash(abi.encodePacked(_msgSender())), signature_) == _signer;
  says: isInWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x030a868aa956ab97f6ed4431663ea0f7db0f9aed'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x030a868aa956ab97f6ed4431663ea0f7db0f9aed'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x030a868aa956ab97f6ed4431663ea0f7db0f9aed'
  file: contracts/MutantKongzLab.sol
  line: 40
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x0eecf11819a8929513d6ddfd50219caacfbc494d'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - notes
  - justification
  - what
- id: supply-condition
  source: '0x030a868aa956ab97f6ed4431663ea0f7db0f9aed'
  file: contracts/MutantKongzLab.sol
  line: 105
  has: require(qty + totalSupply <= maxSupply, "Sold out");
  says: buying reverts unless it stays within maxSupply
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: supply-now
  call: '0x030a868aa956ab97f6ed4431663ea0f7db0f9aed'
  fn: totalSupply()(uint256)
  is: 5000
  says: 5,000 tokens exist at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap-now
  call: '0x030a868aa956ab97f6ed4431663ea0f7db0f9aed'
  fn: maxSupply()(uint256)
  is: 5000
  says: the cap is 5,000 at the block, so no positive buy fits
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap-setter
  source: '0x030a868aa956ab97f6ed4431663ea0f7db0f9aed'
  file: contracts/MutantKongzLab.sol
  lines:
  - 56
  - 57
  has: function setMaxSupply(uint newSupply) external onlyOwner { maxSupply = newSupply;
  says: the owner can raise the cap
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x030a868aa956ab97f6ed4431663ea0f7db0f9aed'
  fn: owner()(address)
  is: '0x0eecf11819a8929513d6ddfd50219caacfbc494d'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x0eecf11819a8929513d6ddfd50219caacfbc494d'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x0eecf11819a8929513d6ddfd50219caacfbc494d'
  min: 1
  says: the owner's account has sent transactions, so it can raise the cap
  for:
  - what
  - action
  - notes
- id: presale-open
  call: '0x030a868aa956ab97f6ed4431663ea0f7db0f9aed'
  fn: presaleOpen()(bool)
  is: true
  says: the presale flag is on, so only the supply cap shuts it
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
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: every claim settled by checks: line 124 recovers against stored _signer, no 1271 selector, setSigner/setMaxSupply onlyOwner, supply=cap=5000, live owner reopens dormant path"
  claims: "9463808cbd3b39b2f4e2ce7f35825acaafc6f9b34bf86d3d48541afc7f68e240"
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: line 124 recovers against stored _signer with no 1271 path; setSigner/setMaxSupply onlyOwner, owner live; supply=cap=5000 leaves path dormant, not closed"
  claims: "5985fc6aa8b3fc963b2952750d73510af0262bccfb8cc70ab66f9dc3b3d0af82"
related: []
---

## What happens

MutantKongzLab checks the stored signer's ECDSA signature for presale buys, but buyPresale is shut at the block: the supply has reached its cap of 5,000. The owner can raise the cap; then a signer that takes real code breaks presale buys. EIP-7702 delegations still work.

## Evidence

- [buyPresale](https://etherscan.io/address/0x030a868aa956ab97f6ed4431663ea0f7db0f9aed#code) recovers the signature with ECDSA against the stored signer, then buys only within maxSupply.
- [setMaxSupply and setSigner](https://etherscan.io/address/0x030a868aa956ab97f6ed4431663ea0f7db0f9aed#code) raise the cap and replace the signer; only the owner can call them.
- Supply and cap are both 5,000 at the block; the owner is [0x0eec…494d](https://etherscan.io/address/0x0eecf11819a8929513d6ddfd50219caacfbc494d), an account without code.

## Reviewer notes

### Mechanism

isInWhitelist (contracts/MutantKongzLab.sol, line 123) recovers a signer on line 124 and tests it on line 124 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/MutantKongzLab.sol, line 40) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _buy requires qty + totalSupply <= maxSupply (line 105), and totalSupply() and maxSupply() are both 5,000 at the block, though presaleOpen is true. The owner, an account without code that has sent transactions, can raise the cap with setMaxSupply (line 56); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states the full supply cap and the owner's way to raise it; migration notice and rating stand.

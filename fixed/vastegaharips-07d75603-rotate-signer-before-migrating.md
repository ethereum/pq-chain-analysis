---
id: vastegaharips-07d75603-rotate-signer-before-migrating
format: 2
title: 'VastegaHarips: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is shut at the block (stage supply full). The owner can set a new stage; then a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07d756032e27b29bcd607aaad44b51a8475853b5'
  name: VastegaHarips
  code: verified
  code_url: https://etherscan.io/address/0x07d756032e27b29bcd607aaad44b51a8475853b5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x415d6d13d38f0fc8f4c532b44e3192707d1b56e4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Replace the signer with setOperator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x07d756032e27b29bcd607aaad44b51a8475853b5'
  file: VastegaHarips/contracts/VastegaHarips.sol
  line: 131
  has: require(ecrecover(hash, v, r, s) == operator, "INVALID_SIGNER");
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x07d756032e27b29bcd607aaad44b51a8475853b5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x07d756032e27b29bcd607aaad44b51a8475853b5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x07d756032e27b29bcd607aaad44b51a8475853b5'
  file: VastegaHarips/contracts/VastegaHarips.sol
  line: 85
  has: function setOperator
  says: setOperator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x07d756032e27b29bcd607aaad44b51a8475853b5'
  fn: operator()(address)
  is: '0xc4215f9292cf36bee6d126e16628620c57141ccf'
  says: The signer it keeps in storage is 0xc4215f9292cf36bee6d126e16628620c57141ccf at the block
  for:
  - action
  - notes
  - what
- id: signer-code
  code: '0xc4215f9292cf36bee6d126e16628620c57141ccf'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: wl-branch
  source: '0x07d756032e27b29bcd607aaad44b51a8475853b5'
  file: VastegaHarips/contracts/VastegaHarips.sol
  line: 59
  has: if (stage.wlRequired) {
  says: mint checks the signature only while the stage requires the allow list
  for:
  - what
  - notes
- id: supply-condition
  source: '0x07d756032e27b29bcd607aaad44b51a8475853b5'
  file: VastegaHarips/contracts/VastegaHarips.sol
  line: 57
  has: 'require(supply+amount_ <= stage.max_supply, "Vastega: Stage supply overflow");'
  says: mint reverts unless the supply plus the amount stays within the stage's supply
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply-now
  call: '0x07d756032e27b29bcd607aaad44b51a8475853b5'
  fn: supply()(uint256)
  is: 555
  says: 555 tokens are minted at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: stage-now
  call: '0x07d756032e27b29bcd607aaad44b51a8475853b5'
  fn: stage()(bool,uint256,uint256,uint256)
  is:
  - true
  - 1
  - 0
  - 555
  says: stage 1 requires the allow list and caps supply at 555, so no positive mint fits
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: stage-setter
  source: '0x07d756032e27b29bcd607aaad44b51a8475853b5'
  file: VastegaHarips/contracts/VastegaHarips.sol
  lines:
  - 96
  - 98
  has: ') public onlyOwner { require(max_supply_ <= MAX_SUPPLY, "Vastega: stage supply exceeds MAX_SUPPLY"); stage = Stage(wlRequired_, id_, price_, max_supply_);'
  says: the owner can set a new stage with a supply up to MAX_SUPPLY
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: max-supply
  source: '0x07d756032e27b29bcd607aaad44b51a8475853b5'
  file: VastegaHarips/contracts/VastegaHarips.sol
  line: 21
  has: uint256 constant public MAX_SUPPLY = 5555;
  says: a stage's supply can go up to 5,555
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x07d756032e27b29bcd607aaad44b51a8475853b5'
  fn: owner()(address)
  is: '0x415d6d13d38f0fc8f4c532b44e3192707d1b56e4'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x415d6d13d38f0fc8f4c532b44e3192707d1b56e4'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x415d6d13d38f0fc8f4c532b44e3192707d1b56e4'
  min: 1
  says: the owner's account has sent transactions, so it can set a new stage
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (VastegaHarips.sol:57-66,131) checks ecrecover == operator with no 1271 path; supply and stage cap both 555 at the block; owner-only setStage (<=5555) and setOperator (85) hold"
  claims: "9716ad4c14a729fe14c9d7ce929a331a9733ac60f815dda1dac0652e03812a07"
related: []
---

## What happens

VastegaHarips checks the stored signer's ECDSA signature for allow-list mints, but mints are shut at the block: its stage's 555-token supply is full. The owner can set a new stage (up to 5,555); then a signer that takes real code breaks mints. EIP-7702 delegations work. The signer can be replaced.

## Evidence

- [mint](https://etherscan.io/address/0x07d756032e27b29bcd607aaad44b51a8475853b5#code) requires the supply plus the amount to stay within the stage's supply, then recovers the signature with ECDSA against the stored signer.
- [setStage and setOperator](https://etherscan.io/address/0x07d756032e27b29bcd607aaad44b51a8475853b5#code) set a new stage (up to 5,555) and replace the signer; only the owner can call them.
- Supply and the stage's cap are both 555 at the block; the owner is [0x415d…56e4](https://etherscan.io/address/0x415d6d13d38f0fc8f4c532b44e3192707d1b56e4), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (VastegaHarips/contracts/VastegaHarips.sol, line 112) recovers a signer on line 131 and tests it on line 131 against the signer it keeps in storage (operator() returns 0xc4215f9292cf36bee6d126e16628620c57141ccf). Neither isValidSignature selector is in the code, so that account is never asked. setOperator (VastegaHarips/contracts/VastegaHarips.sol, line 85) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2023-11-22, recovering 0xc421…1ccf; 18 transactions called the address in the 90 days before the block.
- The signature path is dormant: mint requires supply + amount <= stage.max_supply (line 57), and supply() and stage().max_supply are both 555 at the block (stage 1, allow list required, line 59), so only an empty mint passes and it mints nothing. The owner, an account without code that has sent transactions, can set a new stage with a supply up to MAX_SUPPLY 5,555 with setStage (line 91); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#518) states the full stage supply and the owner's way to set a new stage; migration notice and rating stand.

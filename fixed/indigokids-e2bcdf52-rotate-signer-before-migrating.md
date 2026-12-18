---
id: indigokids-e2bcdf52-rotate-signer-before-migrating
format: 2
title: 'IndigoKids: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signed presale branch is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2bcdf522ee0135e1ef55c2911d09309dc150709'
  name: IndigoKids
  code: verified
  code_url: https://etherscan.io/address/0xe2bcdf522ee0135e1ef55c2911d09309dc150709#code
  copies: 1
  upgradeable: 'no'
  admin: '0x75ab02a1db5297be9b33e131c7b33563200521de'
value:
  usd: 875
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe2bcdf522ee0135e1ef55c2911d09309dc150709'
  file: IndigoKids.sol
  line: 1697
  has: require(ECDSA.recover(keccak256(abi.encodePacked(msg.sender, nonce)), signature) == _signer, "INDIGO//FAILED_S
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe2bcdf522ee0135e1ef55c2911d09309dc150709'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe2bcdf522ee0135e1ef55c2911d09309dc150709'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe2bcdf522ee0135e1ef55c2911d09309dc150709'
  file: IndigoKids.sol
  line: 1744
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x75ab02a1db5297be9b33e131c7b33563200521de'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xe2bcdf522ee0135e1ef55c2911d09309dc150709'
  file: 'IndigoKids.sol'
  line: 1695
  has: 'if(state == Status.PRESALE_LIVE) {'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe2bcdf522ee0135e1ef55c2911d09309dc150709'
  fn: 'state()(uint8)'
  is: 2
  says: 'state at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xe2bcdf522ee0135e1ef55c2911d09309dc150709'
  file: 'IndigoKids.sol'
  lines: [1719, 1720]
  has: 'function setSaleState(Status _state) external onlyOwner { state = _state;'
  says: 'the owner can set the presale state with setSaleState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe2bcdf522ee0135e1ef55c2911d09309dc150709'
  fn: 'owner()(address)'
  is: '0x75ab02a1db5297be9b33e131c7b33563200521de'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (state() read; IndigoKids.sol:1695); the owner can reopen it with setSaleState (line 1719); recovery against the signer, no 1271 selector."
  claims: "a9a3abce1ed764b5611fc824becd3ae7e80ff4b5c699db7ed63b5445ec004bbd"
related: []
---

## What happens

IndigoKids's mint checks the stored signer's ECDSA signature and is shut at the block: the public sale is live, so the signed presale branch is skipped. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0xe2bcdf522ee0135e1ef55c2911d09309dc150709#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setSaleState](https://etherscan.io/address/0xe2bcdf522ee0135e1ef55c2911d09309dc150709#code) change the signer and reopen mint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x75ab…21de](https://etherscan.io/address/0x75ab02a1db5297be9b33e131c7b33563200521de), an account without code.

## Reviewer notes

### Mechanism

mint (IndigoKids.sol, line 1688) recovers a signer on line 1697 and tests it on line 1697 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (IndigoKids.sol, line 1744) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: state() is 2 at the block, so mint reverts (line 1695). The owner, an account without code that has sent transactions, can set the presale state with setSaleState (line 1719); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.

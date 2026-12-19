---
id: usedtoilets-5b15e944-rotate-signer-before-migrating
format: 2
title: 'UsedToilets: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is closed. If the owner opens the presale, a signer with real code stops its mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b15e94477148f12a4914c2f267f10af0e8e93aa'
  name: UsedToilets
  code: verified
  code_url: https://etherscan.io/address/0x5b15e94477148f12a4914c2f267f10af0e8e93aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x08f763458bd0f258c13e842c34b3009f7adb6a8c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 74
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5b15e94477148f12a4914c2f267f10af0e8e93aa'
  file: UsedToilets.sol
  line: 2069
  has: require(ECDSA.recover(keccak256(abi.encodePacked(msg.sender)), _signature) == signer, "Signature Invalid");
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5b15e94477148f12a4914c2f267f10af0e8e93aa'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5b15e94477148f12a4914c2f267f10af0e8e93aa'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5b15e94477148f12a4914c2f267f10af0e8e93aa'
  file: UsedToilets.sol
  line: 2091
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x5b15e94477148f12a4914c2f267f10af0e8e93aa'
  file: 'UsedToilets.sol'
  line: 2067
  has: 'require(saleState == State.PRESALE, "Presale unavailable");'
  says: 'presaleMint needs saleState PRESALE before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0x5b15e94477148f12a4914c2f267f10af0e8e93aa'
  fn: 'saleState()(uint8)'
  is: '0'
  says: 'saleState is 0, CLOSED (State lists CLOSED, PRESALE, PUBLIC), at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0x5b15e94477148f12a4914c2f267f10af0e8e93aa'
  file: 'UsedToilets.sol'
  line: 2099
  has: 'function setSaleState(uint256 _saleState) external onlyOwner() {'
  says: 'The owner can set the sale state to PRESALE'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0x5b15e94477148f12a4914c2f267f10af0e8e93aa'
  fn: 'owner()(address)'
  is: '0x08f763458bd0f258c13e842c34b3009f7adb6a8c'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0x08f763458bd0f258c13e842c34b3009f7adb6a8c'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0x08f763458bd0f258c13e842c34b3009f7adb6a8c'
  min: 24
  says: 'The account''s transaction count at the block'
  for:
  - notes
- id: enum
  source: '0x5b15e94477148f12a4914c2f267f10af0e8e93aa'
  file: 'UsedToilets.sol'
  has: 'enum State { CLOSED,'
  lines:
  - 2031
  - 2032
  says: 'State 0 is CLOSED'
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: presaleMint needs PRESALE (UsedToilets.sol:2067), state CLOSED; owner without code can setSaleState and setSigner"
  claims: "e1f39f204b914cd17b8c65ebad29505b83f90b6d9754a4041f319cc3b04b12f0"
related: []
---

## What happens

UsedToilets' presaleMint is dormant: the sale state is CLOSED. The owner can set it to PRESALE; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [presaleMint](https://etherscan.io/address/0x5b15e94477148f12a4914c2f267f10af0e8e93aa#code) needs the sale state PRESALE, then checks an ECDSA signature against the stored signer.
- [setSaleState and setSigner](https://etherscan.io/address/0x5b15e94477148f12a4914c2f267f10af0e8e93aa#code) reopen the presale and replace the signer; only the owner can call them.
- The sale state is CLOSED; the owner is [0x08f7…6a8c](https://etherscan.io/address/0x08f763458bd0f258c13e842c34b3009f7adb6a8c), an account without code.

## Reviewer notes

### Mechanism

presaleMint (UsedToilets.sol, line 2066) recovers a signer on line 2069 and tests it on line 2069 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (UsedToilets.sol, line 2091) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState is 0 (CLOSED) and presaleMint (line 2067) needs PRESALE. The owner, an account without code that has sent transactions, can set it with setSaleState (line 2099); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the CLOSED sale state and the owner's setSaleState that reopens the presale; migration notice and rating stand.

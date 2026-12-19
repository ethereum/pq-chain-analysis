---
id: presale-325535cb-rotate-signer-before-migrating
format: 2
title: 'Presale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The presale window closed in 2022. If the operator opens a new one, a signer with real code breaks purchases."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x325535cb0e960cb524ecf1f13b9028de8708553a'
  name: Presale
  code: verified
  code_url: https://etherscan.io/address/0x325535cb0e960cb524ecf1f13b9028de8708553a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6645bd84c31fc9030cad6b65a1537afd2f33ea1b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x325535cb0e960cb524ecf1f13b9028de8708553a'
  file: Presale.sol
  line: 819
  has: address signatory = ecrecover(digest, v, r, s);
  says: purchase recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x325535cb0e960cb524ecf1f13b9028de8708553a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x325535cb0e960cb524ecf1f13b9028de8708553a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x325535cb0e960cb524ecf1f13b9028de8708553a'
  file: Presale.sol
  line: 820
  has: require(signatory != address(0), "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x325535cb0e960cb524ecf1f13b9028de8708553a'
  file: Presale.sol
  line: 827
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x325535cb0e960cb524ecf1f13b9028de8708553a'
  fn: signer()(address)
  is: '0x3bf07f5c239217bdf9165d114036ae5788ff8e5e'
  says: The signer it keeps in storage is 0x3bf07f5c239217bdf9165d114036ae5788ff8e5e at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3bf07f5c239217bdf9165d114036ae5788ff8e5e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-condition
  source: '0x325535cb0e960cb524ecf1f13b9028de8708553a'
  file: Presale.sol
  line: 789
  has: require(block.timestamp > presaleStart && block.timestamp < presaleStart.add(presaleDuration),"cannot purchase");
  says: purchase, the function that recovers signatory, runs only inside the presale window
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-start
  call: '0x325535cb0e960cb524ecf1f13b9028de8708553a'
  fn: presaleStart()(uint256)
  is: '1637412555'
  says: presaleStart is 2021-11-20
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-duration
  call: '0x325535cb0e960cb524ecf1f13b9028de8708553a'
  fn: presaleDuration()(uint256)
  is: '15552000'
  says: presaleDuration is 180 days, so the window ends 2022-05-19, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-setter
  source: '0x325535cb0e960cb524ecf1f13b9028de8708553a'
  file: Presale.sol
  lines:
  - 836
  - 840
  has: function setPresaleStart(uint256 _start) external onlyOperator {
  says: The operator can set a new presale window
  for:
  - what
  - action
  - evidence-2
  - notes
- id: operator
  call: '0x325535cb0e960cb524ecf1f13b9028de8708553a'
  fn: operator()(address)
  is: '0x6645bd84c31fc9030cad6b65a1537afd2f33ea1b'
  says: The operator can reopen the presale window and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: operator-nonce
  nonce: '0x6645bd84c31fc9030cad6b65a1537afd2f33ea1b'
  min: 1
  says: The operator account has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: purchase recovers via ecrecover (line 819) and requires signatory == signer (line 821); setSigner (827) replaces it; signer 0x3bf0\u20268e5e has no code; no 1271 selectors."
  claims: "d86b075470ba282f1d5c741c155a185eb9f21440cf34d9ff0410d8d8de9b160f"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase requires signatory==signer (Presale.sol:819-821) in a window that ended 2022-05-19; operator can setPresaleStart/Duration and setSigner"
  claims: "360a834224f84684f6973f55cf6629d95cbbcfacc8c1c4187b5405452c06282a"
related: []
---

## What happens

Presale's only signed function, purchase, is closed: its window ran 2021-11-20 to 2022-05-19. The operator can set a new window; purchase then needs the stored signer's EIP-712 signature and fails if that signer takes real code. EIP-7702 delegations still work; the signer can be replaced first.

## Evidence

- [purchase](https://etherscan.io/address/0x325535cb0e960cb524ecf1f13b9028de8708553a#code) runs only inside the presale window and recovers signatory with ecrecover against the stored signer.
- [setSigner and setPresaleStart/Duration](https://etherscan.io/address/0x325535cb0e960cb524ecf1f13b9028de8708553a#code) replace the signer and reopen the window; only the operator can call them.
- The window ran 2021-11-20 to 2022-05-19; the operator is [0x6645…ea1B](https://etherscan.io/address/0x6645bd84c31fc9030cad6b65a1537afd2f33ea1b).

## Reviewer notes

### Mechanism

purchase (Presale.sol, line 780) recovers a signer on line 819 and tests it on line 820 against the signer it keeps in storage (signer() returns 0x3bf07f5c239217bdf9165d114036ae5788ff8e5e). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Presale.sol, line 827) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleStart() is 1637412555 and presaleDuration() is 15552000, so the window required by purchase (line 789) ended 2022-05-19. The operator, which has sent transactions (nonce 34) and whose account runs an EIP-7702 delegation rather than ordinary code, can reopen the window with setPresaleStart/setPresaleDuration (lines 836, 840); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the expired presale window and the operator's way to reopen it; migration notice and rating stand.

---
id: bikdataeth-c07c0ab1-rotate-signer-before-migrating
format: 2
title: 'BikdataETH: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No token is registered. If the owner registers a token, a signer with real code breaks signed claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc07c0ab16e2bb657f4fc5de682786f5534f71215'
  name: BikdataETH
  code: verified
  code_url: https://etherscan.io/address/0xc07c0ab16e2bb657f4fc5de682786f5534f71215#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa1c13071afc8d67b44397898c3ec2d5b085ca9de'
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
  source: '0xc07c0ab16e2bb657f4fc5de682786f5534f71215'
  file: BikdataETH.sol
  line: 419
  has: address src = verifySignature(messageHash, signature);
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc07c0ab16e2bb657f4fc5de682786f5534f71215'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc07c0ab16e2bb657f4fc5de682786f5534f71215'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc07c0ab16e2bb657f4fc5de682786f5534f71215'
  file: BikdataETH.sol
  line: 420
  has: 'require(signer == src, " claim: unauthorized");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc07c0ab16e2bb657f4fc5de682786f5534f71215'
  file: BikdataETH.sol
  line: 446
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc07c0ab16e2bb657f4fc5de682786f5534f71215'
  fn: signer()(address)
  is: '0x5de78e8992827e9ae637c3a3bdc8de710eb38bc5'
  says: The signer it keeps in storage is 0x5de78e8992827e9ae637c3a3bdc8de710eb38bc5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5de78e8992827e9ae637c3a3bdc8de710eb38bc5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xc07c0ab16e2bb657f4fc5de682786f5534f71215'
  file: 'BikdataETH.sol'
  line: 413
  has: 'require (tokenViewById[_tokeId] != address(0) && amount > 0,"Incorrect params");'
  says: 'claim, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xc07c0ab16e2bb657f4fc5de682786f5534f71215'
  fn: 'tokenViewById(uint256)(address)'
  args:
  - '1'
  is: '0x0000000000000000000000000000000000000000'
  says: 'At the block tokenViewById(1) is zero, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xc07c0ab16e2bb657f4fc5de682786f5534f71215'
  file: 'BikdataETH.sol'
  lines:
  - 396
  - 399
  has: 'function addToken(address[] memory _token) public onlyOwner{'
  says: 'The owner can register a token with addToken'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xc07c0ab16e2bb657f4fc5de682786f5534f71215'
  fn: 'owner()(address)'
  is: '0xa1c13071afc8d67b44397898c3ec2d5b085ca9de'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: token-list-empty
  call: '0xc07c0ab16e2bb657f4fc5de682786f5534f71215'
  fn: 'tokenList(uint256)(address)'
  args:
  - '0'
  reverts: true
  says: 'tokenList is empty: tokenList(0) reverts'
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim recovers via ECDSA (line 419) and requires the stored signer (line 420), no 1271 selector; setSigner is onlyOwner with a live owner; signer 0x5de7\u20268bc5 has no code."
  claims: "73b6abb4572b5e472d9221544754bbf3db1736b8d235db7bb223597d297bf10d"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: claim, the signed entry, reverts unless this guard holds; At the block tokenViewById(1) is zero, so the guard fails; The owner can register a token with addToken; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "483913f531124d4eabc55f8f26304621b1fd4302cb794569399f2668b8e849ad"
related: []
---

## What happens

BikdataETH checks the signer's ECDSA signature for signed claims, but no token is registered. The owner can register a token; then a signer that takes real code breaks signed claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [claim](https://etherscan.io/address/0xc07c0ab16e2bb657f4fc5de682786f5534f71215#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and addToken](https://etherscan.io/address/0xc07c0ab16e2bb657f4fc5de682786f5534f71215#code) change the signer and register a token; none is; only the owner can call them.
- The signer at the block is [0x5de7…8bc5](https://etherscan.io/address/0x5de78e8992827e9ae637c3a3bdc8de710eb38bc5), an account without code.

## Reviewer notes

### Mechanism

claim (BikdataETH.sol, line 412) recovers a signer on line 419 and tests it on line 420 against the signer it keeps in storage (signer() returns 0x5de78e8992827e9ae637c3a3bdc8de710eb38bc5). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (BikdataETH.sol, line 446) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: no token is registered (tokenViewById(1) is zero and tokenList is empty), and addToken numbers tokens from 1, so claim, the signed entry, reverts at line 413. The owner, an account without code that has sent transactions, can register tokens with addToken (line 396); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.

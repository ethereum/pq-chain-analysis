---
id: goals-9237d985-fixed-signer
format: 2
title: 'GOALS: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the free mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9237d985a18a34857af7bc54182fe621b5fdb79c'
  name: GOALS
  code: verified
  code_url: https://etherscan.io/address/0x9237d985a18a34857af7bc54182fe621b5fdb79c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa8ae4fc7da2e7ae3191ed04dd514b18b5559a044'
value:
  usd: 144
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x9237d985a18a34857af7bc54182fe621b5fdb79c'
  file: contracts/GOALS.sol
  line: 119
  has: address signatory = ecrecover(digest, v, r, s);
  says: freemint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9237d985a18a34857af7bc54182fe621b5fdb79c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9237d985a18a34857af7bc54182fe621b5fdb79c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9237d985a18a34857af7bc54182fe621b5fdb79c'
  file: contracts/GOALS.sol
  line: 120
  has: require(signatory == admin, "Invalid signatory");
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x9237d985a18a34857af7bc54182fe621b5fdb79c'
  file: contracts/GOALS.sol
  line: 33
  has: address private admin = 0x0C484fc3e5412440E2bA69DF95e69b3C4D0CF0D0;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x0c484fc3e5412440e2ba69df95e69b3c4d0cf0d0'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x9237d985a18a34857af7bc54182fe621b5fdb79c'
  file: 'GOALS.sol'
  line: 114
  has: 'require(premintStartTime == 0 || block.timestamp < premintStartTime, "premint started already.");'
  says: 'freemint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x9237d985a18a34857af7bc54182fe621b5fdb79c'
  fn: 'premintStartTime()(uint32)'
  is: 1669640700
  says: 'premintStartTime at the block: freemint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x9237d985a18a34857af7bc54182fe621b5fdb79c'
  file: 'GOALS.sol'
  lines: [50, 51]
  has: 'function setPremintStartTime(uint32 newTime) public onlyOwner { premintStartTime = newTime;'
  says: 'the owner can move the premint start with setPremintStartTime'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x9237d985a18a34857af7bc54182fe621b5fdb79c'
  fn: 'owner()(address)'
  is: '0xa8ae4fc7da2e7ae3191ed04dd514b18b5559a044'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: "who-sends"
  source: "0x9237d985a18a34857af7bc54182fe621b5fdb79c"
  file: "contracts/GOALS.sol"
  line: 128
  has: "_safeMint(msg.sender, mintableAmount);"
  says: "freemint acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0x9237d985a18a34857af7bc54182fe621b5fdb79c"
  file: "contracts/GOALS.sol"
  line: 90
  has: "function withdraw() public onlyOwner {"
  says: "the owner sends the ETH held to fixed team wallets"
  for:
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: freemint is shut at the block (premintStartTime() read; GOALS.sol:114); the owner can reopen it with setPremintStartTime (line 50); recovery against the signer, no 1271 selector."
  claims: "296adb42ba014bb9800396d4d24181f2db1a46653ec22071cc5439a9898d6563"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "3a3a718853204d01742ae3e7e565c828182d54768faba778bfc2f05fc7a2419d"
related: []
---

## What happens

GOALS's freemint checks the ECDSA signature of a signer fixed at deployment and is shut at the block: the free mint closed when the premint started in November 2022. If the owner reopens it, a signer with real code breaks it; Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [freemint](https://etherscan.io/address/0x9237d985a18a34857af7bc54182fe621b5fdb79c#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block freemint is shut; the owner can reopen it with [setPremintStartTime](https://etherscan.io/address/0x9237d985a18a34857af7bc54182fe621b5fdb79c#code).
- The address recovered in its latest signature check on record is [0x0c48…f0d0](https://etherscan.io/address/0x0c484fc3e5412440e2ba69df95e69b3c4d0cf0d0), an account without code.

## Reviewer notes

### Mechanism

freemint (contracts/GOALS.sol, line 111) recovers a signer on line 119 and tests it on line 120 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. admin is written on line 33 of contracts/GOALS.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: claimants need the key's signature and lose the free mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: premintStartTime() is 1669640700 (November 2022), so freemint reverts at line 114. The owner, an account without code that has sent transactions, can move it with setPremintStartTime (line 50); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).

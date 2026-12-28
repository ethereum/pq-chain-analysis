---
id: dogepoundchristmas-91e12328-fixed-signer
format: 2
title: 'DogePoundChristmas: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91e12328a89db3771451a38781e45f20b8097e39'
  name: DogePoundChristmas
  code: verified
  code_url: https://etherscan.io/address/0x91e12328a89db3771451a38781e45f20b8097e39#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbd992598ab8a4a646e51ad21b4f6149d8c164ac5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 35
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x91e12328a89db3771451a38781e45f20b8097e39'
  file: contracts/DogePoundChristmas.sol
  line: 160
  has: address signatory = ecrecover(digest, v, r, s);
  says: claimDPC recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x91e12328a89db3771451a38781e45f20b8097e39'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x91e12328a89db3771451a38781e45f20b8097e39'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x91e12328a89db3771451a38781e45f20b8097e39'
  file: contracts/DogePoundChristmas.sol
  line: 161
  has: require(signatory == admin, "Invalid signatory");
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x91e12328a89db3771451a38781e45f20b8097e39'
  file: contracts/DogePoundChristmas.sol
  line: 27
  has: address private admin = 0xBbfEaEaEe7D61F4be4074e2053D194C52c45Aa28;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xbbfeaeaee7d61f4be4074e2053d194c52c45aa28'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x91e12328a89db3771451a38781e45f20b8097e39'
  file: 'DogePoundChristmas.sol'
  line: 153
  has: 'require(isSale, "Sale must be active to mint");'
  says: 'claimDPC reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x91e12328a89db3771451a38781e45f20b8097e39'
  fn: 'isSale()(bool)'
  is: false
  says: 'isSale at the block: claimDPC is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x91e12328a89db3771451a38781e45f20b8097e39'
  file: 'DogePoundChristmas.sol'
  lines: [87, 88]
  has: 'function setSaleStatus(bool _isSale) external onlyOwner { isSale = _isSale;'
  says: 'the owner can turn it on with setSaleStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x91e12328a89db3771451a38781e45f20b8097e39'
  fn: 'owner()(address)'
  is: '0xbd992598ab8a4a646e51ad21b4f6149d8c164ac5'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: "who-sends"
  source: "0x91e12328a89db3771451a38781e45f20b8097e39"
  file: "contracts/DogePoundChristmas.sol"
  line: 166
  has: "_safeMint(msg.sender, currentMintCount + i);"
  says: "claimDPC acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: claimDPC is shut at the block (isSale() read; DogePoundChristmas.sol:153); the owner can reopen it with setSaleStatus (line 87); recovery against the signer, no 1271 selector."
  claims: "5c1df48123f53d5a3e120906037ff6a79ee7d871836eae5269bc729fb51d1280"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "eb2799541995739e9da633534c0d6c8dfa7bb4564f8202e749032f2403f9ba6d"
related: []
---

## What happens

DogePoundChristmas's claimDPC checks the ECDSA signature of a signer fixed at deployment and is shut at the block: isSale is off. If the owner reopens it, a signer with real code breaks it; Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [claimDPC](https://etherscan.io/address/0x91e12328a89db3771451a38781e45f20b8097e39#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block isSale is off; the owner can turn it on with [setSaleStatus](https://etherscan.io/address/0x91e12328a89db3771451a38781e45f20b8097e39#code).
- The address recovered in its latest signature check on record is [0xbbfe…aa28](https://etherscan.io/address/0xbbfeaeaee7d61f4be4074e2053d194c52c45aa28), an account without code.

## Reviewer notes

### Mechanism

claimDPC (contracts/DogePoundChristmas.sol, line 152) recovers a signer on line 160 and tests it on line 161 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. admin is written on line 27 of contracts/DogePoundChristmas.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: claimants need the key's signature and lose the claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isSale() is false at the block, so claimDPC reverts (line 153). The owner, an account without code that has sent transactions, can turn it on with setSaleStatus (line 87); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

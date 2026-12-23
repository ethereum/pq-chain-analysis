---
id: partyspudclub-991be426-fixed-signer
format: 2
title: 'PartySpudClub: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the free and discounted mints and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x991be42680e2546ec01ebeb6790baa522681bf61'
  name: PartySpudClub
  code: verified
  code_url: https://etherscan.io/address/0x991be42680e2546ec01ebeb6790baa522681bf61#code
  copies: 2
  family: 3b629cdc2190155b4c6d333dcdae5b37
  upgradeable: 'no'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x991be42680e2546ec01ebeb6790baa522681bf61'
  file: contracts/PartySpudClub.sol
  line: 342
  has: address signer = ecrecover(digest, voucher.v, voucher.r, voucher.s);
  says: _isVerifiedVoucher recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x991be42680e2546ec01ebeb6790baa522681bf61'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x991be42680e2546ec01ebeb6790baa522681bf61'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x991be42680e2546ec01ebeb6790baa522681bf61'
  file: contracts/PartySpudClub.sol
  line: 343
  has: 'require(signer != address(0), ''ECDSA: invalid voucher'');'
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x991be42680e2546ec01ebeb6790baa522681bf61'
  file: contracts/PartySpudClub.sol
  line: 87
  has: adminSigner = _adminSigner;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x991be42680e2546ec01ebeb6790baa522681bf61'
  fn: adminSigner()(address)
  is: '0xc1d7dbd73af45f7bcd5bed3049dc9da4c75c79a0'
  says: A signer fixed at deployment is 0xc1d7dbd73af45f7bcd5bed3049dc9da4c75c79a0 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc1d7dbd73af45f7bcd5bed3049dc9da4c75c79a0'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x991be42680e2546ec01ebeb6790baa522681bf61"
  file: "contracts/PartySpudClub.sol"
  line: 260
  has: "abi.encode(VoucherType.FreeMint, allotted, msg.sender)"
  says: "claimFreeMintTokens acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0x991be42680e2546ec01ebeb6790baa522681bf61"
  file: "contracts/PartySpudClub.sol"
  line: 205
  has: "(bool success, ) = address_.call{value: amt_}('');"
  says: "the sale proceeds go to the team addresses; no function returns them to buyers"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the free and discounted mints; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "1c8f4d197a1abb7964dee523e44deda9f695e67d3f3b056d13087673dbbc2225"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the free and discounted mints; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "8a1a55a6a73723fabd485eb1b648cb735c76ab35c084f8044e0ababb947a5860"
related: []
---

## What happens

PartySpudClub checks an ECDSA signature in _isVerifiedVoucher and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Claimants cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [_isVerifiedVoucher](https://etherscan.io/address/0x991be42680e2546ec01ebeb6790baa522681bf61#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x991be42680e2546ec01ebeb6790baa522681bf61#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0xc1d7…79a0](https://etherscan.io/address/0xc1d7dbd73af45f7bcd5bed3049dc9da4c75c79a0), an account without code.

## Reviewer notes

### Mechanism

_isVerifiedVoucher (contracts/PartySpudClub.sol, line 337) recovers a signer on line 342 and tests it on line 343 against a signer fixed at deployment (adminSigner() returns 0xc1d7dbd73af45f7bcd5bed3049dc9da4c75c79a0). Neither isValidSignature selector is in the code, so that account is never asked. adminSigner is written on line 87 of contracts/PartySpudClub.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: claimants send the key's signature and lose the free and discounted mints when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: claims are on at the block; the owner sets the phases.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).

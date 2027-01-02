---
id: depositor-062dfae0-fixed-signer
format: 2
title: 'Depositor: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, depositors lose the deposit and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x062dfae0dd91882b3ef7a00bbfe524964674dfa6'
  name: Depositor
  code: verified
  code_url: https://etherscan.io/address/0x062dfae0dd91882b3ef7a00bbfe524964674dfa6#code
  copies: 4
  family: '8019b607481b3d6a54fec5a9b0793e38'
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x062dfae0dd91882b3ef7a00bbfe524964674dfa6'
  file: contracts/Depositor.sol
  line: 283
  has: address recoveredSigner = ECDSA.recover(ethSignedHash, _signature);
  says: _verifyAML recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x062dfae0dd91882b3ef7a00bbfe524964674dfa6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x062dfae0dd91882b3ef7a00bbfe524964674dfa6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x062dfae0dd91882b3ef7a00bbfe524964674dfa6'
  file: contracts/Depositor.sol
  line: 285
  has: if (recoveredSigner == address(0)) revert InvalidAmlSignature();
  says: the recovered address must be a signer fixed at initialization
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x062dfae0dd91882b3ef7a00bbfe524964674dfa6'
  file: contracts/Depositor.sol
  line: 119
  has: amlSigner = _amlSignerAddress;
  says: the signer is written here, once, at initialization
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x062dfae0dd91882b3ef7a00bbfe524964674dfa6'
  fn: amlSigner()(address)
  is: '0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc'
  says: A signer fixed at initialization is 0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0x062dfae0dd91882b3ef7a00bbfe524964674dfa6'
  file: contracts/Depositor.sol
  line: 264
  has: '!isDestination(_destinationAddress)'
  says: 'Verified condition: !isDestination(_destinationAddress)'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x062dfae0dd91882b3ef7a00bbfe524964674dfa6'
  file: contracts/Depositor.sol
  line: 217
  has: onlyRole(DESTINATION_MANAGER_ROLE)
  says: 'Verified condition: onlyRole(DESTINATION_MANAGER_ROLE)'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x062dfae0dd91882b3ef7a00bbfe524964674dfa6'
  file: contracts/Depositor.sol
  line: 228
  has: destinationAddresses.push(_destination)
  says: 'Verified condition: destinationAddresses.push(_destination)'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  call: '0x062dfae0dd91882b3ef7a00bbfe524964674dfa6'
  fn: getDestinationAddresses()(address[])
  is: []
  says: The approved destination list is empty
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x062dfae0dd91882b3ef7a00bbfe524964674dfa6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x224ddcd460adf9de7c6e6271e8a93026e66a0cec23d4223bbe4cdea09e0b7d34'
  - '0xe2b39391d60bc5d5c44872ef8fca1dce614e4237'
  is: true
  says: A destination manager still holds the role
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: "who-sends"
  source: "0x062dfae0dd91882b3ef7a00bbfe524964674dfa6"
  file: "contracts/Depositor.sol"
  line: 181
  has: "msg.sender, // The user (owner)"
  says: "depositWithPermit acts for its sender: depositors send it with the signature"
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
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: No destination is approved for deposits. A destination manager can add one."
  claims: "209a20fcffabf6a8f68d1b7101deeba7626144aba875df005d140b508d8c722a"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyAML compares ECDSA.recover to amlSigner written once at initialization (lines 119, 283-286), no 1271 or writer; destination list empty but manager role live; signer no code; depositors lose, unfixed third-party"
  claims: "fb8059352564a6ddf6a1bc6718d0ba1d490c57e469ddae99a0a114269950aa34"
related: []
---

## What happens

Depositor has no approved destination, so a signed deposit cannot complete. A destination manager can add an address. If the signer then takes real code its ECDSA signatures fail. Depositors cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [deposit path](https://etherscan.io/address/0x062dfae0dd91882b3ef7a00bbfe524964674dfa6#code) rejects destinations outside the list. A destination manager can add one.
- The signer is written [once, at initialization](https://etherscan.io/address/0x062dfae0dd91882b3ef7a00bbfe524964674dfa6#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x03f8…d2dc](https://etherscan.io/address/0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc), an account without code.

## Reviewer notes

### Mechanism

_verifyAML (contracts/Depositor.sol, line 278) recovers a signer on line 283 and tests it on line 285 against a signer fixed at initialization (amlSigner() returns 0x03f85f2b3c5afcdb9a1eef38e0e1326c8240d2dc). Neither isValidSignature selector is in the code, so that account is never asked. amlSigner is written on line 119 of contracts/Depositor.sol (once, at initialization); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: depositors need the key's signature and lose the deposit when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The list is empty; a code-free account holds the destination manager role.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

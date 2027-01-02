---
id: dversotickets-c7def0ca-fixed-signer
format: 2
title: 'DversoTickets: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist ticket and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  name: DversoTickets
  code: verified
  code_url: https://etherscan.io/address/0xc7def0cae5c41cd96aea9db84bb57fca812df5b8#code
  copies: 2
  family: 'c997218746fca0cecd2998926c313304'
  upgradeable: 'no'
  admin: '0x7d33c493e2453df879d8277f2dfacba5626fb461'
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
  source: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  file: contracts/Tickets.sol
  line: 101
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  file: contracts/Tickets.sol
  line: 45
  has: address private signerAddress = 0x5211063C82D0CD0aB516a063206D50AA919eac75;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-1
  source: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  file: contracts/Tickets.sol
  line: 73
  has: public onlyOwner
  says: The owner controls ticket settings
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  file: contracts/Tickets.sol
  line: 77
  has: tokenSupplies[tokenId] = supply
  says: The setter updates the selected supply
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  file: contracts/Tickets.sol
  line: 75
  has: tokenEnabled[tokenId] = _enabled
  says: The setter changes whether the ticket is enabled
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  source: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  file: contracts/Tickets.sol
  line: 74
  has: maxTokenPW[tokenId] = maxPerWallet
  says: The setter controls the wallet limit
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  source: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  file: contracts/Tickets.sol
  line: 111
  has: if (tokenWhitelist[id])
  says: Only whitelist tickets take the signed branch
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  source: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  file: contracts/Tickets.sol
  line: 114
  has: tokenSupplies[id] > 0
  says: The selected ticket must have an allocation
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-7
  source: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  file: contracts/Tickets.sol
  line: 115
  has: tokenEnabled[id]
  says: The selected ticket must be enabled
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-8
  call: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  fn: tokenEnabled(uint256)(bool)
  args:
  - 1
  is: false
  says: Ticket 1 is disabled
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-9
  call: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  fn: tokenWhitelist(uint256)(bool)
  args:
  - 1
  is: true
  says: Ticket 1 requires a signature
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-10
  call: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  fn: maxTokenPW(uint256)(uint256)
  args:
  - 1
  is: 0
  says: Ticket 1 has no wallet allowance
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-11
  call: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  fn: tokenSupplies(uint256)(uint256)
  args:
  - 1
  is: 0
  says: Ticket 1 has no allocation
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-12
  call: '0xc7def0cae5c41cd96aea9db84bb57fca812df5b8'
  fn: owner()(address)
  is: '0x7d33c493e2453df879d8277f2dfacba5626fb461'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: "who-sends"
  source: "0xc7def0cae5c41cd96aea9db84bb57fca812df5b8"
  file: "contracts/Tickets.sol"
  line: 121
  has: "_mint(msg.sender, id, 1, data);"
  says: "mint acts for its sender: allowlisted buyers send it with the signature"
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
  note: "tools/verify_card.py, another model, from --prepare: The configured whitelist ticket is disabled and has no allocation. The owner can reopen it."
  claims: "1c6114b07587f7809a0384818b6bb53aeeb1b6fbe69dbe3f77e395ab09255b72"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAddressSigner compares ECDSA recover to deployment constant signerAddress (lines 45, 101), no 1271 or writer; ticket 1 disabled with zero supply, owner can enable; signer no code; buyers lose, unfixed third-party"
  claims: "e7f0ae5214b5ed91ab5ea1cce74690d2a9060e55bbdf4c109aeac2851f1b686a"
related: []
---

## What happens

DversoTickets cannot mint its configured whitelist ticket. The owner can enable ticket 1 and give it a supply and a per-wallet limit. If the signer then takes real code its ECDSA signatures fail. Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [ticket mint](https://etherscan.io/address/0xc7def0cae5c41cd96aea9db84bb57fca812df5b8#code) checks the selected ticket’s whitelist flag, supply, enabled flag and wallet limit.
- The signer is written [at deployment](https://etherscan.io/address/0xc7def0cae5c41cd96aea9db84bb57fca812df5b8#code); the verified source has no function that writes it afterwards.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/Tickets.sol, line 99) recovers a signer on line 101 and tests it on line 101 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 45 of contracts/Tickets.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the whitelist ticket when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ticket 1 is the constructor-configured ticket. Its whitelist flag remains set, but the owner disabled it and cleared its limits.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

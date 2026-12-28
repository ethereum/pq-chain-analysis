---
id: vesting-df0eb812-fixed-signer
format: 2
title: 'Buyers'' tokens lock if a project''s signing key takes real code'
status: confirmed
severity: CRITICAL
justification: 'Tokens leave only with a project key''s signature; nobody can replace the key or make it vouch, and no owner can pay.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd'
  name: Vesting
  code: verified
  code_url: https://etherscan.io/address/0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd#code
  copies: 1
  admin: '0xda5dfc9469196d695b020ee960377a57680bc2a8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Have every project''s key sign its buyers'' open claims before its account takes real code.'
evidence_level: source
checks:
- id: name
  source: '0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd'
  file: contracts/Vesting.sol
  line: 8
  has: contract Vesting is Ownable {
  says: the contract is named Vesting
  for:
  - name
- id: tge
  source: '0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd'
  file: contracts/Vesting.sol
  line: 61
  has: function TGE(
  says: the TGE function header
  for:
  - evidence-1
  - what
- id: tge-check
  source: '0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd'
  file: contracts/Vesting.sol
  lines:
  - 67
  - 71
  has: _validate(v, r, s, message, signer);
  says: TGE passes the project's stored signer to the signature check
  for:
  - evidence-1
  - what
- id: recover
  source: '0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd'
  file: contracts/Vesting.sol
  lines:
  - 146
  - 151
  has: recoveredAddress == signer
  says: the address recovered with ecrecover must equal the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: regis
  source: '0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd'
  file: contracts/Vesting.sol
  lines:
  - 53
  - 58
  has: projects[idCounter] = pr;
  says: registerProject stores the signer in a new project entry
  for:
  - notes
- id: count
  storage: '0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd'
  slot: '0x05'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the project counter reads 1
  for:
  - what
- id: signer
  storage: '0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd'
  slot: '0xa6eef7e35abe7026729641147f7915573c7e97b47efa546f5f6e3230263bcb4a'
  is: '0x000000000000000000000000c38b74526c8bf385111e75c5230388b7ec4e8d72'
  says: the signer field of project 0 reads this address
  for:
  - justification
  - what
- id: parts
  storage: '0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd'
  slot: '0xa6eef7e35abe7026729641147f7915573c7e97b47efa546f5f6e3230263bcb4d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the participant count field of project 0 reads 2
  for:
  - what
- id: limit
  storage: '0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd'
  slot: '0xa6eef7e35abe7026729641147f7915573c7e97b47efa546f5f6e3230263bcb4e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the participant limit field of project 0 reads 2
  for:
  - what
- id: signer-code
  code: '0xc38b74526c8bf385111e75c5230388b7ec4e8d72'
  is: empty
  says: the signer address has no code
  for:
  - action
  - justification
  - what
- id: signer-nonce
  nonce: '0xc38b74526c8bf385111e75c5230388b7ec4e8d72'
  is: 0
  says: the signer address has sent no transaction
  for:
  - justification
  - what
- id: fn-purchase
  source: '0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd'
  file: contracts/Vesting.sol
  line: 81
  has: function purchaseIDO(
  says: the purchaseIDO function header
  for:
  - what
- id: guard-purchase
  source: '0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd'
  file: contracts/Vesting.sol
  line: 84
  has: participantsCount<projects[pi.id].participantsLimit
  says: purchaseIDO requires the participant count below the limit
  for:
  - what
- id: fn-claim
  source: '0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd'
  file: contracts/Vesting.sol
  line: 117
  has: function claimIDO(
  says: the claimIDO function header
  for:
  - what
- id: guard-claim
  source: '0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd'
  file: contracts/Vesting.sol
  line: 118
  has: projects[id].token!=address(0)
  says: claimIDO requires the project's token to be set
  for:
  - what
- id: token
  storage: '0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd'
  slot: '0xa6eef7e35abe7026729641147f7915573c7e97b47efa546f5f6e3230263bcb4b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the token field of project 0 reads zero
  for:
  - what
- id: "who-sends"
  source: "0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd"
  file: "contracts/Vesting.sol"
  lines: [117, 131]
  has: "IERC20(idoToken).transfer(sender,amount);"
  says: "claimIDO pays its sender: the buyer brings the signature"
  for:
  - what
  - justification
  - notes
- id: "paid-first"
  source: "0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd"
  file: "contracts/Vesting.sol"
  lines: [81, 113]
  has: "transferFrom(sender,multiSig,userAmount)"
  says: "a buyer pays the multisig at purchase, before any claim"
  for:
  - what
  - justification
  - notes
- id: "no-replace"
  source: "0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd"
  file: "contracts/Vesting.sol"
  lines: [53, 58]
  has: "projects[idCounter] = pr;"
  says: "the owner can only add projects, each with its own signer"
  for:
  - what
  - justification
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
- who: r-0xdf0eb812, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Project signatures are checked with ECDSA against a stored signer whose
    account has no code and has sent no transaction.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: tge-check/recover (Vesting.sol 67-71,146-151) show ecrecover against projects[id].signer; signer/signer-code/signer-nonce, parts/limit and token reads and guards state purchase/claim closed."
  claims: "0e93ab71fc6c791692f0bf1745fd6915abae70e341d187d62a47b3afedb6955b"
- who: "skylenet:T-01a2bdbf-3570-7270-af83-b1cc2c0808c3, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TGE and claimIDO compare ecrecover with the project signer; only registerProject writes it; project 0 has no deposit yet (token = 0), and claimIDO is the only token exit."
  claims: "51b30c6be6dfda0fabfc3bc103a225fc5c913b030a123b273e82c5c838333f9b"
related: []
---

## What happens

A project sells tokens here: buyers pay with purchaseIDO, the project deposits with TGE, and buyers collect with claimIDO, each with an ECDSA signature of the key stored for that project. If its account takes real code, deposited tokens stay locked for good, and buyers can't make it vouch.

## Evidence

- [TGE](https://etherscan.io/address/0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd#code) passes the project's stored signer to the signature check.
- [The signature check](https://etherscan.io/address/0xdf0eb8122e093e2bbed372c1f0c89657dbee36fd#code) requires the recovered address to equal that signer.

## Reviewer notes

### Mechanism

tge and tge-check show TGE reading the project's signer and passing it to the check; recover shows the recovered address compared with it. regis shows where a project's signer is stored; count and signer read project 0's entry; signer-code and signer-nonce read that address. fn-purchase, guard-purchase, fn-claim, guard-claim and token give the guards of the two functions and project 0's token read. The buyer sends the claim and brings the signature. claimIDO is the only function that sends tokens out, and only registerProject writes a project's signer, for a new project. The money itself goes to the team's multisig at purchase. They can't make the key vouch, and no function replaces it: unfixed third-party (patterns.md, PQ-17). Rated CRITICAL: people who did nothing would lose, and no update path exists. Project 0 has two buyers of two and no deposit yet; until TGE, the project can still send its tokens directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: purchaseIDO and claimIDO appear only as the guard lines and read values of what-3; nothing else about them is claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to CRITICAL: someone other than the signer loses and can't make it vouch (#6011).

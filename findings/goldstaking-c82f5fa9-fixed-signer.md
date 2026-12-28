---
id: goldstaking-c82f5fa9-fixed-signer
format: 2
title: The stake signer must stay free of real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, stakers lose the stake and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc82f5fa9d0428eaa26e3ae748ae49873d1c95bf5'
  name: GoldStaking
  code: verified
  code_url: https://etherscan.io/address/0xc82f5fa9d0428eaa26e3ae748ae49873d1c95bf5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1642463fe605a54e2cac23601fda99815622a4be'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signing account free of real code, or deploy a replacement contract with a new signer first.
evidence_level: source
checks:
- id: name
  source: '0xc82f5fa9d0428eaa26e3ae748ae49873d1c95bf5'
  file: GoldStaking.sol
  line: 27
  has: contract GoldStaking is Ownable
  says: the contract's declared name
  for:
  - name
- id: recover
  source: '0xc82f5fa9d0428eaa26e3ae748ae49873d1c95bf5'
  file: GoldStaking.sol
  line: 285
  has: address signatory = ecrecover(digest, v, r, s);
  says: stake recovers the signature with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require
  source: '0xc82f5fa9d0428eaa26e3ae748ae49873d1c95bf5'
  file: GoldStaking.sol
  line: 286
  has: require(signatory == admin, "Invalid signatory");
  says: the recovered address must equal admin
  for:
  - evidence-1
  - what
- id: ctor
  source: '0xc82f5fa9d0428eaa26e3ae748ae49873d1c95bf5'
  file: GoldStaking.sol
  lines:
  - 99
  - 101
  has: admin = _admin;
  says: the constructor assigns admin
  for:
  - evidence-2
  - justification
  - what
- id: admin-slot
  storage: '0xc82f5fa9d0428eaa26e3ae748ae49873d1c95bf5'
  slot: '0x1'
  is: '0x00000000000000000000000004b9aaca1ad41cb19f6c21aa512cec2765d87698'
  says: storage slot 1 holds the address 0x04b9aaca1ad41cb19f6c21aa512cec2765d87698
  for:
  - what
- id: admin-code
  code: '0x04b9aaca1ad41cb19f6c21aa512cec2765d87698'
  is: empty
  says: that account has no code
  for:
  - action
  - what
- id: admin-nonce
  nonce: '0x04b9aaca1ad41cb19f6c21aa512cec2765d87698'
  is: 0
  says: that account's nonce reads 0
  for:
  - what
- id: stop-req
  source: '0xc82f5fa9d0428eaa26e3ae748ae49873d1c95bf5'
  file: GoldStaking.sol
  line: 263
  has: 'require(stakeStopTime == 0, "Stake: Not started yet");'
  says: stake requires stakeStopTime to read 0
  for:
  - what
- id: stop-read
  call: '0xc82f5fa9d0428eaa26e3ae748ae49873d1c95bf5'
  fn: stakeStopTime()(uint256)
  is: 0
  says: stakeStopTime reads 0
  for:
  - what
- id: "who-sends"
  source: "0xc82f5fa9d0428eaa26e3ae748ae49873d1c95bf5"
  file: "GoldStaking.sol"
  line: 264
  has: "require(tx.origin == msg.sender, \"Only EOA\");"
  says: "stake acts for its sender: stakers send it with the signature"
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
- who: r-0xc82f5fa9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: stake recovers its signer with ecrecover and compares it with the stored
    admin, which is assigned in the constructor. (candidate); the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stake (GoldStaking.sol:285-286) ecrecovers and requires admin; ctor assigns admin; admin has no code, nonce 0; stakeStopTime guard line 263 and read 0 all checked."
  claims: "6c25601e7e2a73a2097db9158da2b13fc5243a2d778245ba85945767839e9e17"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stake recovers ecrecover and requires signatory == admin set only in constructor (lines 48, 99-101, 285-286), no setter; stakeStopTime 0 so staking open; admin no code; stakers lose, unfixed third-party"
  claims: "fff0165f9967b9cd7f92af1bcd0ebead8246e923c2965871a8aae5d0c5e116cf"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stake recovers ecrecover and requires signatory == admin set only in constructor (lines 48, 99-101, 285-286), no setter; stakeStopTime 0 so staking open; admin no code; stakers lose, unfixed third-party"
  claims: "0815c8a378c2b029544a8e855458e1d620df80f8e3afc7817abe91ac40772bcc"
related: []
---

## What happens

Staking gold needs an ECDSA signature from the admin address set at deployment, with no setter. If that account takes real code, staking stops and stakers can't make it vouch; an EIP-7702 delegation keeps working. Staking is open at the block.

## Evidence

- [stake](https://etherscan.io/address/0xc82f5fa9d0428eaa26e3ae748ae49873d1c95bf5#code) recovers the signature and requires the result to equal admin.
- [The constructor](https://etherscan.io/address/0xc82f5fa9d0428eaa26e3ae748ae49873d1c95bf5#code) assigns admin.

## Reviewer notes

### Mechanism

recover and require show stake's signature check against admin; ctor shows the assignment; admin-slot, admin-code and admin-nonce read the signer account; stop-req and stop-read show the stakeStopTime guard. Amended text: stakers need the key's signature and lose the stake when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: not claimed; the recover check shows the ecrecover line only.
- Ruled out: a setter for admin: the verified source writes admin only in the constructor (ctor); no other assignment exists in GoldStaking.sol.
- Ways out need no signature: claimReward (line 408) and withdrawDevice (571) check only that the caller staked the token. A search of the verified source finds no other write of admin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.

---
id: hourglasstoken-178e55c4-signed-shortcut-lost
format: 2
title: Hourglass holders lose signed approvals after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Under EIP-8151, migrating holders lose permit but retain direct approval.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x178e55c4fcfcd64251721ee15212bdbb2e90e6c7'
  name: HourglassToken
  code: verified
  code_url: https://etherscan.io/address/0x178e55c4fcfcd64251721ee15212bdbb2e90e6c7#code
  copies: 3
  family: 034d1097a42f2f20ac1c7936d9b5f238
  upgradeable: 'no'
  admin: '0x8a421c3a25e8158b9ac815ae1319fbcf83f6bd6c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to prepare direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: inheritance
  source: '0x178e55c4fcfcd64251721ee15212bdbb2e90e6c7'
  file: src/token/HourglassToken.sol
  lines:
  - 4
  - 24
  has: contract HourglassToken is ERC20, TwoStepOwnable
  says: HourglassToken inherits Solmate ERC20 and sets its metadata in the constructor.
  for:
  - notes
- id: permit
  source: '0x178e55c4fcfcd64251721ee15212bdbb2e90e6c7'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 116
  - 160
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: Permit checks the deadline and ECDSA holder signature, consumes a nonce and sets allowance without a contract-signature
    fallback.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x178e55c4fcfcd64251721ee15212bdbb2e90e6c7'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 74
  has: allowance[msg.sender][spender] = amount;
  says: Direct approval sets the caller's allowance without signature verification or a role restriction.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x178e55c4fcfcd64251721ee15212bdbb2e90e6c7'
  fn: name()(string)
  is: Hourglass
  says: The token identifies itself as Hourglass.
  for:
  - what
- id: supply
  call: '0x178e55c4fcfcd64251721ee15212bdbb2e90e6c7'
  fn: totalSupply()(uint256)
  is: 0
  says: The token has zero supply at the pinned block.
  for:
  - what
- id: direct-call
  call: '0x178e55c4fcfcd64251721ee15212bdbb2e90e6c7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: A read-only direct approval succeeds at the pinned block.
  for:
  - action
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-178e55c4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-150, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hourglass inherits permit and approve unchanged. Holders moving to real code lose only the signed
    approval shortcut under the proposal, so INFORMATIONAL PQ-19 applies. Prepare direct approval calls. Reader
    added the inheritance source check; zero supply does not close either approval path.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Hourglass inherits the checked permit and approve methods unchanged; permit needs holder recovery while direct approval remains available regardless of token supply."
  claims: "cda15128a32fd65fa8c1a9269bc4a11ec73d659f022c5b1143c74eb44aa1ff96"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Hourglass inherits the checked permit and approve methods unchanged; permit needs holder recovery while direct approval remains available regardless of token supply."
  claims: "cda15128a32fd65fa8c1a9269bc4a11ec73d659f022c5b1143c74eb44aa1ff96"
related: []
---

## What happens

Hourglass permits approvals by ECDSA signature. Under EIP-8151, holders moving to real code lose permit but can still call approve directly; EIP-7702 delegation keeps working. The token supply is zero at the block.

## Evidence

- [permit](https://etherscan.io/address/0x178e55c4fcfcd64251721ee15212bdbb2e90e6c7#code) requires recovery of the holder before setting an allowance.
- [approve](https://etherscan.io/address/0x178e55c4fcfcd64251721ee15212bdbb2e90e6c7#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

HourglassToken inherits Solmate ERC20 without overriding permit or approve. ERC20.sol lines 116-160 check the deadline, hash the domain and permit fields including the holder nonce, recover the signer, require it to equal the holder, and set allowance. Under EIP-8151 recovery of a holder with real code fails this check. Lines 68-74 let the holder set allowance directly. No pause, supply requirement, role gate or external dependency guards either approval path. The totalSupply read is zero, but permit and approve are not conditional on supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 fallback: the complete inherited permit path contains none.
- Ruled out: Closed path: the deadline is supplied per permit, and neither approval function has a global enable flag or supply gate.
- Ruled out: Stored signer migration: permit checks the holder supplied in the call, not a privileged stored key.
- Ruled out: Later rechecking: permit consumes the nonce and sets an allowance in the same call; approve can replace the allowance directly.
- Ruled out: The dossier contains no replay evidence of activation-only failure; no such claim is made.
- Ruled out: The zero supply does not establish absence of other assets or permanently closed approval paths. No claim that the contract holds nothing is made.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

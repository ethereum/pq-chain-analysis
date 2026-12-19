---
id: governorolas-060d0cbd-signed-shortcut-lost
format: 2
title: OLAS governance voters lose signed votes once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed votes stop counting for voters whose accounts take real code; they can still vote directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x060d0cbddfb0498d610e2ef55c01516b5b1251e6'
  name: GovernorOLAS
  project: autonolas
  code: verified
  code_url: https://etherscan.io/address/0x060d0cbddfb0498d610e2ef55c01516b5b1251e6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 29
impact: liveness
action: Tell voters whose accounts will take real code to vote with castVote from their own address, not by signature.
evidence_level: source
checks:
- id: bysig
  source: '0x060d0cbddfb0498d610e2ef55c01516b5b1251e6'
  file: node_modules/@openzeppelin/contracts/governance/Governor.sol
  lines:
  - 446
  - 459
  has: address voter = ECDSA.recover(
  says: castVoteBySig takes the voter from an ECDSA recovery of the signed ballot and casts the vote for it
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x060d0cbddfb0498d610e2ef55c01516b5b1251e6'
  file: node_modules/@openzeppelin/contracts/governance/Governor.sol
  lines:
  - 413
  - 416
  has: address voter = _msgSender();
  says: castVote casts the vote for the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: zero
  source: '0x060d0cbddfb0498d610e2ef55c01516b5b1251e6'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 153
  - 154
  has: if (signer == address(0)) {
  says: a recovery that returns no address is an invalid signature, so the signed vote reverts
  for:
  - what
- id: sel-direct
  selector: '0x060d0cbddfb0498d610e2ef55c01516b5b1251e6'
  fn: castVote(uint256,uint8)
  says: the deployed code has castVote
  for:
  - action
- id: no1271
  bytecode: '0x060d0cbddfb0498d610e2ef55c01516b5b1251e6'
  has: 1626ba7e
  absent: true
  says: the code never asks a voter through ERC-1271
  for:
  - what
- id: no1271oz
  bytecode: '0x060d0cbddfb0498d610e2ef55c01516b5b1251e6'
  has: 0b135d3f
  absent: true
  says: nor through the shifted ERC-1271 selector
  for:
  - what
- id: token
  call: '0x060d0cbddfb0498d610e2ef55c01516b5b1251e6'
  fn: token()(address)
  is: '0x4039B809E0C0Ad04F6Fc880193366b251dDf4B40'
  says: voting weight comes from Voting Escrow OLAS, the holders' locked tokens
  for:
  - what
  - whose
- id: team
  source: '0x060d0cbddfb0498d610e2ef55c01516b5b1251e6'
  file: contracts/GovernorOLAS.sol
  line: 16
  has: Smart contract for Autonolas governance
  says: the verified source names Autonolas as the team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-060d0cbd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Governor OLAS (verified, Autonolas per source line 16): castVoteBySig and castVoteWithReasonAndParamsBySig
    take the voter from ECDSA.recover (Governor.sol 446-459), with no ERC-1271 selector in either form, while castVote
    (413-416) lets the same voter vote directly. A voter whose account takes real code loses only the signed vote:
    a migration notice under PQ-19, INFORMATIONAL (re-rated from the study''s LOW). whose is users: token() is the
    Voting Escrow OLAS wrapper. The refuter agreed on every part, including the project slug; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Governor.sol 446-459 castVoteBySig takes voter from ECDSA.recover; castVote (413-416) uses msg sender; no ERC-1271 selector; GovernorOLAS overrides no vote function"
  claims: "0ce4f522f5bd1f4f3dbeb9b2ae76b391f628210b8b59f68f3e2b584418268bac"
related: []
---

## What happens

Governor OLAS lets holders of Voting Escrow OLAS vote on proposals directly or by an ECDSA-signed ballot that anyone submits. A voter whose account takes real code can no longer vote by signature; an EIP-7702 delegation keeps working, and a direct vote still counts.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x060d0cbddfb0498d610e2ef55c01516b5b1251e6#code) takes the voter from an ECDSA recovery of the ballot; castVote takes the caller.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol 446-460) and castVoteWithReasonAndParamsBySig (465-492) set the voter to ECDSA.recover of the EIP-712 ballot hash and pass it to _castVote. ECDSA.recover reverts when the recovered address is zero (ECDSA.sol 153-154), which is what ecrecover gives under EIP-8151 for a signer with real code, so the signed vote reverts. castVote, castVoteWithReason and castVoteWithReasonAndParams (413-441) use the caller as the voter, so the same voter can still vote directly. Voting weight comes from token() = Voting Escrow OLAS at the block. GovernorOLAS does not override the vote functions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with code: the runtime code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a proxy or upgrade: the scaffold reads no proxy and upgradeable no; the governor is not a proxy.
- Ruled out: a rated issue: no fixed gas amount (ECDSA.recover uses the precompile with all gas), and a signed ballot is used in the same call that checks it, so no party holds it for later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

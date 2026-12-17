---
id: jbprojects-b9ee9d82-signed-shortcut-lost
format: 2
title: Project owners whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: An owner loses only the signed way to delegate, and only by moving its account to real code; delegate
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9ee9d8203467f6ec0eac81163d210bd1a7d3b55'
  name: JBProjects
  code: verified
  code_url: https://etherscan.io/address/0xb9ee9d8203467f6ec0eac81163d210bd1a7d3b55#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe9be6df23c7f9caba3005da2fa2d8714d340d0af'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell project owners that delegateBySig stops once their account takes real code; a direct delegate call
  keeps working.
evidence_level: source
checks:
- id: inherits
  source: '0xb9ee9d8203467f6ec0eac81163d210bd1a7d3b55'
  file: contracts/JBProjects.sol
  line: 27
  has: contract JBProjects is IJBProjects, JBOperatable, ERC721Votes, Ownable {
  says: the contract inherits ERC721Votes
  for:
  - what
- id: recover
  source: '0xb9ee9d8203467f6ec0eac81163d210bd1a7d3b55'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 103
  - 119
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  source: '0xb9ee9d8203467f6ec0eac81163d210bd1a7d3b55'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 118
  has: 'require(nonce == _useNonce(signer), "Votes: invalid nonce");'
  says: the recovered address is the account whose nonce is used and whose votes are delegated
  for:
  - evidence-1
  - justification
  - what
- id: delegate-body
  source: '0xb9ee9d8203467f6ec0eac81163d210bd1a7d3b55'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 95
  - 98
  has: address account = _msgSender();
  says: delegate moves the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-fn
  selector: '0xb9ee9d8203467f6ec0eac81163d210bd1a7d3b55'
  fn: delegate(address)
  says: the runtime code has delegate
  for:
  - action
  - evidence-2
  - justification
- id: sig-fn
  selector: '0xb9ee9d8203467f6ec0eac81163d210bd1a7d3b55'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has delegateBySig
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xb9ee9d8203467f6ec0eac81163d210bd1a7d3b55'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb9ee9d8203467f6ec0eac81163d210bd1a7d3b55'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: count
  call: '0xb9ee9d8203467f6ec0eac81163d210bd1a7d3b55'
  fn: count()(uint256)
  is: '3'
  says: 3 projects have been created at this address
  for:
  - what
- id: name
  call: '0xb9ee9d8203467f6ec0eac81163d210bd1a7d3b55'
  fn: name()(string)
  is: Juicebox Projects
  says: the token's name is Juicebox Projects
  for:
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
- who: r-b9ee9d82, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "4c6d6ea5f5e776bb664e9515bf68c00c857f840f2a5a714c35cb6eb6efe6b47b"
related: []
---

## What happens

This Juicebox Projects NFT lets a project owner delegate its votes with an ECDSA-signed message or with a direct delegate call; it has 3 projects. An owner whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xb9ee9d8203467f6ec0eac81163d210bd1a7d3b55#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0xb9ee9d8203467f6ec0eac81163d210bd1a7d3b55#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

JBProjects inherits ERC721Votes (JBProjects.sol line 27). delegateBySig (Votes.sol lines 103-120) requires block.timestamp <= expiry (line 111), recovers the signer from the EIP-712 digest with ECDSA.recover (line 112), requires the nonce to equal the signer's next nonce (line 118) and delegates the signer's voting units. There is no pause, role or owner check on this path; the only guards are the signer's own expiry and nonce. delegate (lines 95-98) delegates msg.sender's votes directly. Under EIP-8151 the recovery returns no address for an account with real code, so its signature can no longer delegate; a delegated EIP-7702 account still recovers. The recovery uses the Solidity ecrecover builtin, which forwards all gas, so nothing fixes a gas amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature selector is in the runtime code, and delegateBySig has no such branch.
- Ruled out: another signed function: the only recovery in the source is in delegateBySig; JBProjects itself recovers nothing.
- Ruled out: an unused address: count() is 3 at the block, and the address is not a proxy implementation (the tool found no proxy slots and the contract has its own state).
- Ruled out: a path closed at the block: no pause or role stands between the entry and the recovery; only the signer's expiry and nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

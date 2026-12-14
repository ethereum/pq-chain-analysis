---
id: jberc20-13925909-signed-shortcut-lost
format: 2
title: Holders lose signed permit and delegation once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed permit and delegation stop for holders whose accounts take real code; direct calls stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13925909b15ac8e4b2768b5180cc766826556869'
  name: JBERC20
  code: verified
  code_url: https://etherscan.io/address/0x6db9cf17222d8de2012fe13b9fa5bb7981fa0b17#code
  proxy_of: '0x6db9cf17222d8de2012fe13b9fa5bb7981fa0b17'
  copies: 9
  family: 0a3102c53b0106c4858416b3d8366767
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve and delegate by direct call, and sign no permit or delegation, before moving the account to
  real code.
evidence_level: source
checks:
- id: permit
  source: '0x6db9cf17222d8de2012fe13b9fa5bb7981fa0b17'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: match
  source: '0x6db9cf17222d8de2012fe13b9fa5bb7981fa0b17'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 62
  has: if (signer != owner) {
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - what
- id: delegatesig
  source: '0x6db9cf17222d8de2012fe13b9fa5bb7981fa0b17'
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  line: 155
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-2
  - what
- id: approve
  source: '0x6db9cf17222d8de2012fe13b9fa5bb7981fa0b17'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  line: 120
  has: function approve(address spender, uint256 value)
  says: approve works by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x6db9cf17222d8de2012fe13b9fa5bb7981fa0b17'
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  line: 136
  has: function delegate(address delegatee)
  says: delegate works by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x13925909b15ac8e4b2768b5180cc766826556869'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-13925909, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty; a notice should tell a holder to use direct approve/delegate (or sign nothing
    pending) before moving to code (the card was edited after this answer)'
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Clone of a JB ERC-20 with no stored key: permit and delegateBySig recover the holder with ECDSA,
    direct approve and delegate stay open: PQ-19 INFORMATIONAL, signed-shortcut-lost rather than the study''s PQ-17
    row. The refuter objected that the action was empty; I added it (use approve and delegate directly), and a reviewer
    accepted. Supply is 0 at the block.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:59-62) and delegateBySig (Votes.sol:155) recover ECDSA and require owner/signer; approve (ERC20.sol:120) and delegate (Votes.sol:136) stay open by direct call, which is PQ-19."
  claims: "811d00b3e27519f0545c17916aa706bca7422816600c111a262ddee0d4950deb"
related: []
---

## What happens

A holder of this token can approve a spender or choose a vote delegate by signing a message. The signature is recovered with ECDSA and must match the holder. A holder whose account takes real code loses these signed paths; direct approve and delegate still work. Supply is zero now.

## Evidence

- [permit](https://etherscan.io/address/0x13925909b15ac8e4b2768b5180cc766826556869#code) recovers the signer with ECDSA and reverts unless it equals the owner.
- [delegateBySig](https://etherscan.io/address/0x13925909b15ac8e4b2768b5180cc766826556869#code) recovers the signer with ECDSA; delegate and approve work by direct call.

## Reviewer notes

### Mechanism

ERC20Permit.permit (lines 40-65) and Votes.delegateBySig recover the signer with ECDSA.recover and require it to be the owner or signer. EIP-8151 makes ecrecover return nothing for an account with real code, so both signed paths revert for it. approve (ERC20.sol:120) and delegate (Votes.sol:136) use msg.sender and stay open. The contract is a clone of JBERC20 with no admin; only the JBTokens contract mints.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: The old PQ-17 claim: no stored key exists; the compared address is the holder named in the call. isValidSignature (JBERC20.sol:142-162) is a separate ERC-1271 path for the project owner or an operator to sign for the token; it recovers with tryRecover and was not judged here.
- Ruled out: Holdings: total supply is zero at the block, so no holder balances were found.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

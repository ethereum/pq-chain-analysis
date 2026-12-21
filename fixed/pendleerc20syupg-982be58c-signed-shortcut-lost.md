---
id: pendleerc20syupg-982be58c-signed-shortcut-lost
format: 2
title: SY-USDf holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Permit fails for a holder whose account takes real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x982be58c67689e0bab9e884c30e7a6e78e064c9d'
  name: PendleERC20SYUpg
  code: verified
  code_url: https://etherscan.io/address/0xaf0b482aa3ea23b7244a02aec2bd089395afbda4#code
  proxy_of: '0xaf0b482aa3ea23b7244a02aec2bd089395afbda4'
  copies: 3
  family: dc0191d3e5e3727576d16f168d5bdb8e
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 31
impact: liveness
action: 'Holders: call approve directly instead of signing a permit once your account takes real code.'
evidence_level: source
checks:
- id: permit-recover
  source: '0xaf0b482aa3ea23b7244a02aec2bd089395afbda4'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xaf0b482aa3ea23b7244a02aec2bd089395afbda4'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: address owner = _msgSender();
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xaf0b482aa3ea23b7244a02aec2bd089395afbda4'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: deposits mint shares to the depositor's receiver
  for:
  - whose
- id: name
  call: '0x982be58c67689e0bab9e884c30e7a6e78e064c9d'
  fn: name()(string)
  is: SY Falcon USD
  says: the token is SY Falcon USD
  for:
  - what
- id: yield
  call: '0x982be58c67689e0bab9e884c30e7a6e78e064c9d'
  fn: yieldToken()(address)
  is: '0xFa2B947eEc368f42195f24F36d2aF29f7c24CeC2'
  says: the wrapped token is USDf at 0xfa2b…cec2
  for:
  - what
- id: usdf
  call: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  fn: symbol()(string)
  is: USDf
  says: the wrapped token's symbol is USDf
  for:
  - evidence-2
  - what
- id: supply
  call: '0x982be58c67689e0bab9e884c30e7a6e78e064c9d'
  fn: totalSupply()(uint256)
  is: '181460304199729561607363'
  says: about 181,460 SY-USDf shares are outstanding
  for:
  - evidence-2
  - whose
- id: held
  call: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x982be58c67689e0bab9e884c30e7a6e78e064c9d'
  is: '181460304199729561607363'
  says: the proxy holds about 181,460 USDf, equal to the share supply
  for:
  - evidence-2
  - whose
- id: notpaused
  call: '0x982be58c67689e0bab9e884c30e7a6e78e064c9d'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - evidence-2
- id: no1271
  bytecode: '0xaf0b482aa3ea23b7244a02aec2bd089395afbda4'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271
  for:
  - notes
- id: no1271s
  bytecode: '0xaf0b482aa3ea23b7244a02aec2bd089395afbda4'
  has: 0b135d3f
  absent: true
  says: nor in the shifted form
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-982be58c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SY Falcon USD (SY-USDf, Pendle code): permit accepts only the owner''s ECDSA signature, with no ERC-1271
    path; a holder whose account takes real code loses permit but can still approve directly (pause affects neither).
    The holders'' USDf (unpriced) backs the supply. PQ-19, INFORMATIONAL. Kept; the refuter agreed. Two more addresses
    run this code; not covered here.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA recovery == owner (PendleERC20PermitUpg.sol:51-52); approve (PendleERC20Upg.sol:144-146) uses msg.sender; USDf held equals supply; not paused."
  claims: "04155076a4d11387b9dab8b0da9ecc08b3a5aaa4aac3a003afa3a8025a046674"
related: []
---

## What happens

This token wraps Falcon USD (USDf) into SY-USDf shares and lets a holder approve a spender with an ECDSA-signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and a direct approve call stays open.

## Evidence

- [permit](https://etherscan.io/address/0xaf0b482aa3ea23b7244a02aec2bd089395afbda4#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes the caller as owner.
- The [proxy](https://etherscan.io/address/0x982be58c67689e0bab9e884c30e7a6e78e064c9d#code) holds 181,460 USDf, equal to the SY-USDf supply, and is not paused.

## Reviewer notes

### Mechanism

The proxy runs PendleERC20SYUpg. permit (PendleERC20PermitUpg.sol, lines 36-55) builds the EIP-712 hash, recovers the signer with OpenZeppelin ECDSA.recover and requires signer == owner, then calls _approve. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (PendleERC20Upg.sol, lines 144-147) sets the allowance for msg.sender with no signature, so the same act stays open by a direct call. Pausing touches only _beforeTokenTransfer (SYBaseUpg.sol, line 178), not approve; paused() is false at the block. Deposits mint shares to the receiver (SYBaseUpg.sol, line 60), so what the proxy holds backs users' shares.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the implementation bytecode has neither 1626ba7e nor its shifted form 0b135d3f.
- Ruled out: a rated issue: the recovery uses the precompile through OpenZeppelin ECDSA with no fixed gas, and nothing else checks a signature another party already holds; the dossier lists no replays and no recoveries in the trace window.
- Ruled out: copies: the row says 2 more addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

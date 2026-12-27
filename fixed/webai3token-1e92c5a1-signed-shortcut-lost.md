---
id: webai3token-1e92c5a1-signed-shortcut-lost
format: 2
title: WebAI3 Token holders whose accounts take real code lose permit signing
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approvals and delegations stop for holders who move to real code; direct calls keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e92c5a1fc9a13baeb968caee9c695e463c4bb65'
  name: WebAI3Token
  code: verified
  code_url: https://etherscan.io/address/0x1e92c5a1fc9a13baeb968caee9c695e463c4bb65#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve and delegate directly instead of signing permits.
evidence_level: source
checks:
- id: permit
  source: '0x1e92c5a1fc9a13baeb968caee9c695e463c4bb65'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to be the owner, and approves
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: delegate-sig
  source: '0x1e92c5a1fc9a13baeb968caee9c695e463c4bb65'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 155
  - 162
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the address ECDSA recovers
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1e92c5a1fc9a13baeb968caee9c695e463c4bb65'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 122
  has: address owner = _msgSender();
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x1e92c5a1fc9a13baeb968caee9c695e463c4bb65'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 136
  - 138
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x1e92c5a1fc9a13baeb968caee9c695e463c4bb65'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: one billion AIC are held by the token's holders
  for:
  - whose
- id: no-upgrade
  selector: '0x1e92c5a1fc9a13baeb968caee9c695e463c4bb65'
  fn: upgradeTo(address)
  absent: true
  says: the token has no upgrade function
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1e92c5a1, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WebAI3 Token (AIC). permit and delegateBySig take only the holder''s ECDSA signature; approve and
    delegate stay open. PQ-19, INFORMATIONAL. The refuter agrees; no correction made.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with OpenZeppelin ECDSA only; approve and delegate act for the caller: PQ-19, INFORMATIONAL."
  claims: "1b1d01d65cd2f7af9919f2b629b4a59aa920eea90a4503ec2b1aa2cb4daea2d4"
related: []
---

## What happens

The WebAI3 Token (AIC) lets a holder approve a spender or delegate votes with an ECDSA signature, or by calling approve or delegate directly. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1e92c5a1fc9a13baeb968caee9c695e463c4bb65#code) recovers the signer with ECDSA and requires it to equal the owner; delegateBySig delegates for the recovered signer.
- [approve and delegate](https://etherscan.io/address/0x1e92c5a1fc9a13baeb968caee9c695e463c4bb65#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

WebAI3Token inherits OpenZeppelin ERC20Permit and ERC20Votes. permit (ERC20Permit.sol lines 42-65) recovers the EIP-712 signature with ECDSA.recover and reverts unless the signer equals owner, then approves. delegateBySig (Votes.sol lines 144-163) recovers the signer with ECDSA.recover and delegates its votes. Under EIP-8151 recovery fails for an account with real code, so both revert for that holder; approve (ERC20.sol 120-124) and delegate (Votes.sol 136-139) act for msg.sender and stay open. The token is not a proxy, has no upgrade function, and is not paused at the block; the supply of 1,000,000,000 AIC was minted at deployment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig call ECDSA.recover only, with no isValidSignature call.
- Ruled out: a lost right: approve and delegate give the same result by a direct call, so nothing is locked.
- Ruled out: an upgrade path: no upgradeTo selector and an empty EIP-1967 slot, so the team cannot change permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.

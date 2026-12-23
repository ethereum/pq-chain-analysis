---
id: oileroptionbasefee-31352c24-signed-shortcut-lost
format: 2
title: Oiler option token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit by moving its own account to real code; approve still grants the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31352c24228e5b8ab0f8db16b7beb7f7d64b6332'
  name: OilerOptionBaseFee
  code: verified
  code_url: https://etherscan.io/address/0xf043c227607a0b7f75d58bb325df9b134c8aacf2#code
  proxy_of: '0xf043c227607a0b7f75d58bb325df9b134c8aacf2'
  copies: 9
  family: f4e7f14dd7d2a0c776db797cc305b393
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve instead of permit for this token once your account takes real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x31352c24228e5b8ab0f8db16b7beb7f7d64b6332'
  has: 363d3d373d3d3d363d73f043c227607a0b7f75d58bb325df9b134c8aacf25af4
  says: the address is an EIP-1167 clone that delegates every call to the OilerOptionBaseFee implementation
  for:
  - evidence-1
  - what
- id: permit
  source: '0xf043c227607a0b7f75d58bb325df9b134c8aacf2'
  file: '@openzeppelin/contracts-upgradeable/drafts/ERC20PermitUpgradeable.sol'
  lines:
  - 65
  - 66
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf043c227607a0b7f75d58bb325df9b134c8aacf2'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 140
  - 142
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0xf043c227607a0b7f75d58bb325df9b134c8aacf2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 entry point
  for:
  - justification
  - what
- id: permit-works
  call: '0x31352c24228e5b8ab0f8db16b7beb7f7d64b6332'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001be164b211fb7bff5bb17335ba69d9c0e607700a4f4e6ae3e7071390650acca73d44a45717b89cec9fb60d03f4ed20a6a84e7f78562b66ed465cb55ad4707b089d'
  is: 0x
  says: a permit signed by a test key over this token's domain passes at the block
  for:
  - what
- id: permit-bad
  call: '0x31352c24228e5b8ab0f8db16b7beb7f7d64b6332'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - '2'
  - '4102444800'
  - '27'
  - '0xe164b211fb7bff5bb17335ba69d9c0e607700a4f4e6ae3e7071390650acca73d'
  - '0x44a45717b89cec9fb60d03f4ed20a6a84e7f78562b66ed465cb55ad4707b089d'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature over another amount recovers another address and is refused
  for:
  - notes
- id: expiry
  call: '0x31352c24228e5b8ab0f8db16b7beb7f7d64b6332'
  fn: expiryTS()(uint256)
  is: '1628254873'
  says: the option's expiry is 2021-08-06
  for:
  - what
- id: exercised
  call: '0x31352c24228e5b8ab0f8db16b7beb7f7d64b6332'
  fn: exercised()(bool)
  is: 'false'
  says: the option was never exercised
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
- who: r-31352c241, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Oiler option token, EIP-1167 clone of OilerOptionBaseFee 0xf043c227: permit is ecrecover only, approve
    stays open: PQ-19 INFORMATIONAL notice. Expired 2021-08-06, never exercised; collateral is an unpriced TestUSDC.
    Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (ERC20PermitUpgradeable.sol:65-66); approve stays direct (ERC20Upgradeable.sol:140-142); a test permit passes at the block, so it is live"
  claims: "06402a40be3e69cd178a340afb4f983b5025246bd3305074b0900245719ca7c0"
related: []
---

## What happens

This option token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps working. The option expired in August 2021 without being exercised.

## Evidence

- [permit](https://etherscan.io/address/0xf043c227607a0b7f75d58bb325df9b134c8aacf2#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of 0xf043c227 (OilerOptionBaseFee). permit (ERC20PermitUpgradeable.sol, lines 48-70) hashes the EIP-712 Permit struct, recovers the signer with ECDSAUpgradeable.recover (ecrecover) and requires it to equal owner, then sets the allowance. No ERC-1271 path exists. approve (ERC20Upgradeable.sol, line 140) sets the same allowance from msg.sender. A test permit signed by a fresh key over the token's domain passes at the block, and a mismatched one reverts with ERC20Permit: invalid signature, so the signed path is live although the option is no longer active. The option's expiry (1628254873) has passed and exercised is false.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: a closed signed path: permit has no expiry or phase guard, and a valid test permit passes at the block.
- Ruled out: ERC-1271 for holders with code: the implementation has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a gas amount fixed in the code: the recovery uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: other clones of the same implementation: the dossier lists none at the block, and the row counts 9 addresses of this code; they are not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

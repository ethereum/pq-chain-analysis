---
id: portshibdeposit-b47f2357-sender-gas-limits
format: 2
title: Withdrawals with a tight gas limit run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A withdrawal used its whole 82,420 gas limit; EIP-8151's recovery costs more, so it fails; the sender
  can re-estimate.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  name: PortShibDeposit
  project: shibarium-dao
  code: verified
  code_url: https://etherscan.io/address/0xb47f2357fd469c2f4293eebe25732722f8c82acb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Re-estimate withdrawal gas limits under EIP-8151 before activation; the admin who sends withdrawals sets
  the limit.
evidence_level: source
checks:
- id: team
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  lines:
  - 10
  - 11
  has: 'Website: https://shibariumdao.io'
  says: the source header names the Shibarium DAO website and Telegram
  for:
  - project
- id: token
  call: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  fn: TOKEN()(address)
  is: '0xb197a6fdd8ab825332edeba1ab5c4d1bf97fb9a8'
  says: the contract's immutable token is 0xb197a6fdd8ab825332edeba1ab5c4d1bf97fb9a8
  for:
  - what
- id: symbol
  call: '0xb197a6fdd8ab825332edeba1ab5c4d1bf97fb9a8'
  fn: symbol()(string)
  is: SHIBDAO
  says: the token's symbol is SHIBDAO
  for:
  - evidence-3
  - what
- id: held
  call: '0xb197a6fdd8ab825332edeba1ab5c4d1bf97fb9a8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  is: 134974829437658924697359391
  says: the contract holds 134,974,829.437658924697359391 SHIBDAO at the block
  for:
  - evidence-3
  - what
  - whose
- id: typehash
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  lines:
  - 27
  - 28
  has: keccak256("WithdrawPermit(uint256 nonce,address to,uint256 amount,uint256 deadline)")
  says: the signed permit is WithdrawPermit(nonce, to, amount, deadline)
  for:
  - action
  - what
- id: domain
  call: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x96edcbf771e29854e0d9d6fabb7079a9f3748b33ca58da49d499a5c2c86d386c'
  says: the contract's EIP-712 domain separator at the block
  for:
  - notes
- id: recover
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  line: 68
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: withdrawTokens recovers the permit signer with ECDSA from the EIP-712 digest
  for:
  - evidence-1
  - what
- id: role
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  lines:
  - 74
  - 77
  has: hasRole(BRIDGE_ROLE, signer)
  says: withdrawTokens requires the recovered signer to hold BRIDGE_ROLE
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.tryRecover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: gas-all
  bytecode: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  has: 9080840390855afa158015
  says: 'the one call to the ecrecover precompile takes GAS: no fixed gas amount'
  for:
  - justification
  - what
- id: tx
  tx: '0xdf936f32483ae5876f1e8454fc136114d44e40076b832e93f95ce9ee1a5e2b50'
  to: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  ok: true
  says: 'a withdrawal to this contract succeeded: limit 82,420, gasUsed 82,420'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: precompile
  call: '0x0000000000000000000000000000000000000001'
  data: '0xc6cd980ae17f4412e4e3577bea13603621ea04e6be2ef7601dd1e7e9031b77b9000000000000000000000000000000000000000000000000000000000000001b3debaead12ed6c3d91332103e2151fc90228f77e69926279f8debc3a00b8d07a5f71fed1736a81d646cd8e74535c133b609dd962243398bb9779d4830fa625d7'
  is: '0x00000000000000000000000063e7ab94ea068edd7c359fd3b4273425cf60214f'
  says: ecrecover of the withdrawal permit digest returns the signer 0x63e7ab94ea068edd7c359fd3b4273425cf60214f
  for:
  - evidence-2
- id: signer-role
  call: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f'
  - '0x63e7ab94ea068edd7c359fd3b4273425cf60214f'
  is: true
  says: the recovered signer holds BRIDGE_ROLE at the block
  for:
  - notes
- id: signer-code
  code: '0x63e7ab94ea068edd7c359fd3b4273425cf60214f'
  is: empty
  says: the signer has empty code at the block, so EIP-8151 still recovers it at the higher price
  for:
  - evidence-2
  - justification
  - what
- id: sender
  code: '0xd4960267891f83f53979ce5a439849efa81b7549'
  is: empty
  says: the withdrawal sender has no code and sets its own gas limit
  for:
  - action
  - justification
  - what
- id: sender-nonce
  nonce: '0xd4960267891f83f53979ce5a439849efa81b7549'
  is: 362
  says: the withdrawal sender has sent 362 transactions at the block
  for:
  - notes
- id: admin-held
  call: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd4960267891f83f53979ce5a439849efa81b7549'
  is: true
  says: the withdrawal sender holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
- id: deposit
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  lines:
  - 43
  - 53
  has: bool success = TOKEN.transferFrom(msg.sender, address(this), amount);
  says: depositTokens pulls the token from the caller into the contract
  for:
  - evidence-3
  - what
  - whose
- id: payout
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  lines:
  - 85
  - 86
  has: bool success = TOKEN.transfer(to, amount);
  says: withdrawTokens pays the token out to the address named in the permit
  for:
  - evidence-3
  - what
  - whose
- id: clear-balance
  source: '0xb47f2357fd469c2f4293eebe25732722f8c82acb'
  file: contracts/bridge/PortShibDeposit.sol
  lines:
  - 91
  - 99
  has: hasRole(DEFAULT_ADMIN_ROLE, msg.sender)
  says: clearBalance requires DEFAULT_ADMIN_ROLE and transfers the token to the caller
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b47f2357, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Kept LOW (PQ-18, breaks-at-activation): PortShibDeposit holds users'' SHIBDAO deposits; withdrawTokens
    recovers an EIP-712 permit signer with ECDSA and requires BRIDGE_ROLE. A real withdrawal tx 0xdf936f32483ae5876f1e8454fc136114d44e40076b832e93f95ce9ee1a5e2b50
    used its full 82,420 gas limit (gasUsed = gasLimit), so under EIP-8151 the extra ecrecover cost (cold) runs
    it out of gas with nobody migrating; the sender can re-estimate the limit. No replay is in the dossier or study
    record, so the card rests on the zero-headroom receipt and GAS-forwarding ecrecover check and stays candidate.
    Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Receipt shows tx used full 82,420 gas limit; source forwards GAS to ecrecover; open question notes no replay, so candidate LOW PQ-18."
  claims: "48da1a2a0b3f0d3618336247eeb2301a4a088f3a1b2e7f6d73deaa455ca60df4"
related: []
---

## What happens

PortShibDeposit holds users' SHIBDAO deposits; withdrawals need a bridge-role signer's EIP-712 permit, recovered with ECDSA. A 2023 withdrawal used its whole 82,420 gas limit; under EIP-8151 the recovery costs more, so it runs out of gas. The sender can re-estimate; the code fixes no gas amount.

## Evidence

- [withdrawTokens](https://etherscan.io/address/0xb47f2357fd469c2f4293eebe25732722f8c82acb#code) recovers the permit signer with ECDSA and requires the bridge role.
- [This withdrawal](https://etherscan.io/tx/0xdf936f32483ae5876f1e8454fc136114d44e40076b832e93f95ce9ee1a5e2b50) used all 82,420 gas of its limit; its recovered signer has no code.
- The contract holds 134,974,829.437658924697359391 [SHIBDAO](https://etherscan.io/address/0xb197a6fdd8ab825332edeba1ab5c4d1bf97fb9a8#code), the deposits users withdraw.

## Reviewer notes

### Mechanism

PortShibDeposit inherits EIP712 and AccessControl. depositTokens (43-53) pulls TOKEN (0xb197a6fdd8ab825332edeba1ab5c4d1bf97fb9a8, SHIBDAO) from the caller. withdrawTokens (55-89) hashes WithdrawPermit(nonce,to,amount,deadline) (27-28, 64-67), recovers the signer with ECDSA.recover(digest,v,r,s) (68), requires the nonce unused (70-73), hasRole(BRIDGE_ROLE, signer) (74-77) and block.timestamp <= deadline (78-81), marks the nonce used and transfers TOKEN to `to` (83-86). ECDSA.tryRecover calls ecrecover (ECDSA.sol 152), compiled as one STATICCALL to 0x01 given GAS: the code fixes no gas amount. Transaction 0xdf936f32… (block 16,976,544, 2023-04-04) is one withdrawTokens call from 0xd4960267891f83f53979ce5a439849efa81b7549 (no code, nonce 362, DEFAULT_ADMIN_ROLE), nonce 1, to 0xd496…7549, 10 SHIBDAO, deadline 1680710155; ecrecover of its digest returns 0x63e7ab94ea068edd7c359fd3b4273425cf60214f, which holds BRIDGE_ROLE with empty code at the block. gasLimit and gasUsed are both 82,420 (status 1): zero spare. The recovery is cold (empty access list; the signer is not touched before it), so EIP-8151 adds 3,100, above the zero spare: the same limit runs out of gas. The sender sets the limit; the permit signs none. At the block it holds 134,974,829.437658924697359391 SHIBDAO and the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Fixed gas (PQ-14): the code has one GAS STATICCALL, to the ecrecover precompile (9080840390855afa158015), no fixed gas amount.
- Ruled out: Migration notice beside this issue: the signer's account taking real code is the separate card portshibdeposit-b47f2357-rotate-signer-before-migrating (PQ-17).
- Ruled out: Other signed steps: one withdrawTokens call (0xff9eb9e9); logs are only the token Transfer and this contract's Withdraw.
- Ruled out: Replay: the study's record has no run of this 2023 transaction; the failure rests on the receipt's zero headroom and the code forwarding all gas.
- Ruled out: Direct path: clearBalance is DEFAULT_ADMIN_ROLE only and sends tokens to the caller.
- Ruled out: Value: 134,974,829.437658924697359391 SHIBDAO (unpriced, header $0), no ETH; deposits in, withdrawals out on a permit, so users' deposits.
- Ruled out: State at the block: path live (BRIDGE_ROLE and DEFAULT_ADMIN_ROLE held by the signer and the sender, both EOAs); cited withdrawal at block 16,976,544 (2023-04-04); no claim on 90-day activity.
- Ruled out: Other copies: the study row lists one address for this code.

### Questions

- No replay of this transaction is in the dossier or the study's record; that the same limit fails under EIP-8151 and that more gas fixes it rests on the receipt (82,420 used of 82,420) and on the code forwarding all gas to the recovery (ECDSA.sol line 152).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

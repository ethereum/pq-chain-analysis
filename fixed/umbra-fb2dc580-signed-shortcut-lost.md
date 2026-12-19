---
id: umbra-fb2dc580-signed-shortcut-lost
format: 2
title: Umbra stealth addresses that take real code lose relayed withdrawals
status: confirmed
severity: INFORMATIONAL
justification: Only a stealth address moving to real code loses the relayed way; its own direct withdrawal still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  name: Umbra
  project: scopelift
  label: Umbra
  code: verified
  code_url: https://etherscan.io/address/0xfb2dc580eed955b528407b4d36ffafe3da685401#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5777aa6f437399af6cef2fce0be8d4b4ed7c7232'
value:
  usd: 5522
  whose: users
  basis: held
activity:
  txs_90d: 364
impact: liveness
action: Tell recipients to use relayed withdrawal before a stealth address takes real code; after that, its own
  withdrawToken call still works.
evidence_level: source
checks:
- id: onbehalf
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: contracts/Umbra.sol
  line: 187
  has: function withdrawTokenOnBehalf(
  says: anyone can submit a withdrawal on behalf of a stealth address
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: contracts/Umbra.sol
  lines:
  - 320
  - 321
  has: _recoveredAddress == _stealthAddr
  says: the relayed withdrawal requires ecrecover to return the stealth address named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: direct
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: contracts/Umbra.sol
  line: 155
  has: function withdrawToken(address _acceptor, address _tokenAddr) external {
  says: a stealth address can withdraw by its own call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-sender
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: contracts/Umbra.sol
  line: 156
  has: _withdrawTokenInternal(msg.sender, _acceptor, _tokenAddr, address(0), 0, IUmbraHookReceiver(0), "");
  says: the direct withdrawal pays out the caller's own payment with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: credit
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: contracts/Umbra.sol
  line: 141
  has: tokenPayments[_receiver][_tokenAddr] = _amount;
  says: tokens held here are credited to their stealth receivers
  for:
  - what
  - whose
- id: tx-daed
  tx: '0xdaed227c5cb15b925d78a4f90616489390dba70ff872960d174cfe995c4e0e7e'
  to: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  ok: true
  says: a relayed withdrawal sent here succeeded
  for:
  - evidence-3
- id: r-today-daed
  replay: '0xdaed227c5cb15b925d78a4f90616489390dba70ff872960d174cfe995c4e0e7e'
  run: today
  ok: true
  says: replayed today the withdrawal passes
  for:
  - evidence-3
- id: r-code-daed
  replay: '0xdaed227c5cb15b925d78a4f90616489390dba70ff872960d174cfe995c4e0e7e'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the stealth address the withdrawal reverts
  for:
  - evidence-3
  - what
- id: team
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: contracts/Umbra.sol
  line: 102
  has: https://github.com/ScopeLift/umbra-protocol/issues/54
  says: the contract's own comment points to ScopeLift's umbra-protocol repository
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fb2dc580, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19; the author lowered the old LOW). Umbra lets a stealth
    address withdraw through a relayer with its ECDSA signature, or directly with withdrawToken and no signature
    (Umbra.sol lines 155-156); a stealth address with real code loses only the relayed way, and a delegation keeps
    it. The replays'' out-of-gas failures come from relayers'' tight gas limits, the separate card umbra-fb2dc580-sender-gas-limits.
    Project scopelift rests on Umbra.sol line 102. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateWithdrawSignature requires ecrecover == _stealthAddr (Umbra.sol:320-321), no ERC-1271; withdrawToken (line 155-156) pays msg.sender's own payment with no signature"
  claims: "3ea6456342a45e02db7e8e8b4192dab281b5c905f1e64cc5cd5bf976476edc4e"
related: []
---

## What happens

Umbra holds token payments for stealth addresses and lets a relayer withdraw one when ecrecover returns that stealth address. A stealth address that moves to real code loses this relayed way; an EIP-7702 delegation keeps working. Its own direct call, withdrawToken, still releases the payment.

## Evidence

- [withdrawTokenOnBehalf](https://etherscan.io/address/0xfb2dc580eed955b528407b4d36ffafe3da685401#code) pays out only when ecrecover returns the stealth address named in the call.
- [withdrawToken](https://etherscan.io/address/0xfb2dc580eed955b528407b4d36ffafe3da685401#code) pays out the caller's own payment with no signature.
- [A relayed withdrawal](https://etherscan.io/tx/0xdaed227c5cb15b925d78a4f90616489390dba70ff872960d174cfe995c4e0e7e) passes today and reverts when replayed with real code at its signer.

## Reviewer notes

### Mechanism

withdrawTokenOnBehalf (Umbra.sol lines 187-210) and withdrawTokenAndCallOnBehalf (lines 225-239) call _validateWithdrawSignature, which hashes the chain id, this address, acceptor, token, sponsor, fee, hook and data under the eth_sign prefix, recovers with ecrecover (line 320) and requires a non-zero result equal to the stealth address named in the call (line 321). There is no ERC-1271 path. _withdrawTokenInternal (lines 251-278) then deletes the payment and sends it to the acceptor, the fee to the sponsor. withdrawToken (line 155) and withdrawTokenAndCall (line 167) do the same with msg.sender as the stealth address (line 156), no signature. Under EIP-8151 a stealth address with real code no longer recovers, so only the relayed path stops; the replay of 0xdaed...0e7e with code at its signer reverts at 31,539 gas, before the token transfers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated issue from the change alone: the recovery is a STATICCALL given all but 1/64 of the gas left, not a fixed amount; relayed withdrawals that fail under EIP-8151 on the relayer's own tight gas limits are a separate card (sender gas limits), not folded here.
- Ruled out: a bundled signed step: the other calls in the replayed withdrawal are token transfers to the acceptor and sponsor, which check no signature; the hook is zero.
- Ruled out: a setter or upgrade: the owner 0x5777...7232 sets only the toll, its collector and receiver (lines 67-85); nothing changes the signature check.
- Ruled out: a quantum forgery of stealth keys is another issue (a separate card), not this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

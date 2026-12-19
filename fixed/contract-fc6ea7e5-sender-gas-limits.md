---
id: contract-fc6ea7e5-sender-gas-limits
format: 2
title: Relayed executes with tight gas limits on this 7702 account can fail
status: candidate
severity: LOW
justification: The account's own recovery costs 200 more gas before a signed gas floor; the relayer can raise its
  limit, so LOW.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc6ea7e54166ac83937f8e2f7aefcff702b596bf'
  code: verified
  code_url: https://etherscan.io/address/0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have the relayer that sends this account's executes, which sets their gas limit, estimate it under EIP-8151
  rules.
evidence_level: source
checks:
- id: deleg
  code: '0xfc6ea7e54166ac83937f8e2f7aefcff702b596bf'
  is: delegation
  target: '0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  says: the account delegates to Safe7702Executor 0x86dd7fdd
  for:
  - what
  - whose
- id: order
  source: '0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  file: Safe7702Executor.sol
  lines:
  - 107
  - 110
  has: if (!_rawSignatureValidation(digest, signature)) {
  says: execute validates the signature before the gas check
  for:
  - evidence-2
  - what
- id: mingas
  source: '0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  file: Safe7702Executor.sol
  lines:
  - 112
  - 115
  has: revert InsufficientGas(req.minGas, availableGas);
  says: after the recovery, execute reverts unless the gas left is at least the signed minGas
  for:
  - evidence-2
  - justification
  - what
- id: self
  source: '0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  file: '@openzeppelin/contracts/utils/cryptography/signers/SignerEIP7702.sol'
  lines:
  - 22
  - 23
  has: return address(this) == recovered && err == ECDSA.RecoverError.NoError;
  says: the recovered address must be the account itself, the transaction's target, so it is warm
  for:
  - justification
  - what
- id: ecr
  source: '0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity ecrecover, with no fixed gas amount
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'a successful recovery reads the recovered account''s code: 3,100 more gas when that account is cold, 200
    when warm'
  for:
  - justification
  - what
- id: relayer
  code: '0xe44921d157ad296636c8f07f402f1f1ed122960c'
  is: empty
  says: the relayer that sent execute 0x569ac93c is a plain account, which sets the gas limit
  for:
  - action
  - evidence-1
  - justification
- id: t1
  tx: '0x569ac93c1264b1e31bff6cb432c346b493592f4549c63a18908dcb396df5b670'
  to: '0xfc6ea7e54166ac83937f8e2f7aefcff702b596bf'
  ok: true
  says: a relayed execute from 0xe44921d1 to this account, gas limit 189,188, gas used 88,224, succeeded
  for:
  - action
  - evidence-1
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc6ea7e54166ac83937f8e2f7aefcff702b596bf'
  is: '24145523211000'
  says: the account holds about 0.000024 ETH of its own
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fc6ea7e5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: EIP-7702 account running Safe7702Executor: after recovering the account''s own key it requires a
    signed minimum of gas left; EIP-8151 adds 200 gas to that recovery, so a relayed execute with a tight limit
    fails (the refuter''s own replay of 0x569ac93c showed a 165-gas margin). PQ-18, LOW, candidate (the replay is
    not in this row''s dossier). Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute (Safe7702Executor.sol:107-115) recovers the account's own warm address with plain ecrecover, then requires gasleft() >= signed minGas; the relayer sets the gas limit (0x569ac93c from an EOA)"
  claims: "23b79bcbacc23ef2e2ea2a4da6abfbc1b3d5551e692444bd557c8e9cd01048e7"
related: []
---

## What happens

This account delegates to Safe7702Executor, which checks that a batch is signed by the account's own key, requires the signed minimum gas left, then runs the batch. EIP-8151 adds 200 gas to that recovery, so an execute whose limit leaves less to spare reverts.

## Evidence

- [A relayed execute on 12 Nov 2026](https://etherscan.io/tx/0x569ac93c1264b1e31bff6cb432c346b493592f4549c63a18908dcb396df5b670), sent by a plain account, succeeds today.
- The [logic](https://etherscan.io/address/0x86dd7fdd4207bb569b822ca80e8ab46d7dc6c0e5#code) checks the signed minimum gas right after a recovery that has no fixed gas amount.

## Reviewer notes

### Mechanism

The account 0xfc6ea7e5 holds an EIP-7702 delegation to Safe7702Executor 0x86dd7fdd. execute(req, signature) (lines 69-133) checks the batch, recovers the EIP-712 digest with OpenZeppelin SignerEIP7702 (tryRecoverCalldata, Solidity ecrecover, no fixed gas) and requires the account itself (lines 22-23); then (lines 112-115) it reverts InsufficientGas unless gasleft() is at least the signed req.minGas, and only then runs the calls with their signed per-call gas. The recovered address is the account, the transaction's target, so it is warm: EIP-8151 adds 200 gas before the floor check. The transaction gas limit is set by whoever sends execute (req.executor was zero in 0x569ac93c, so any sender may relay), not by the signature, so a higher limit needs no new signature. The execute nonce read at the block is 11, so the account kept using execute after 0x569ac93c (signed nonce 8).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed-gas-recovery: the recovery is Solidity ecrecover through OpenZeppelin ECDSA (line 190), with no fixed gas amount; the inner calls use the signed per-call gasLimit, which the recovery's price does not change.
- Ruled out: the account's own-key notice (an EIP-7702 delegation keeps recovering under EIP-8151) is a separate issue and is not folded here.
- Ruled out: a direct path: the key holder can also send execute or plain transactions itself, setting its own gas limit; this does not remove the failure of a tight relayed execute.
- Ruled out: the same relayer's tight executes on 0x0f6c4a74, another account on this code, are that account's own card.

### Questions

- The study's replay of 0x569ac93c (today: ok, gas used 88,224; eip8151: reverts, gas used 51,087) is in the family's data but not in this row's dossier, so it cannot be cited here. Please attach it to this row and add an eip8151_more_gas run, to show it fails only on the sender's gas limit and passes with more.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

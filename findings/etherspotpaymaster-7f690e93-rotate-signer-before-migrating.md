---
id: etherspotpaymaster-7f690e93-rotate-signer-before-migrating
format: 2
title: Gas sponsor stops sponsoring if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Sponsoring stops only for a sponsor that moves to real code; it can still withdraw its deposit by
  a direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f690e93cecfca5a31e6e1df50a33f6d3059048c'
  name: EtherspotPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x7f690e93cecfca5a31e6e1df50a33f6d3059048c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x09fd4f6088f2025427ab1e89257a44747081ed59'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: no-vouch
action: Tell sponsors to withdraw and whitelist from a new key before moving their account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7f690e93cecfca5a31e6e1df50a33f6d3059048c'
  file: src/paymaster/EtherspotPaymaster.sol
  line: 137
  has: address sponsorSig = ECDSA.recover(hash, signature);
  says: the sponsor is the address recovered from the ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x7f690e93cecfca5a31e6e1df50a33f6d3059048c'
  file: src/paymaster/EtherspotPaymaster.sol
  line: 140
  has: if (!_check(sponsorSig, sig)) {
  says: the operation is refused unless that sponsor whitelisted the sender
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0x7f690e93cecfca5a31e6e1df50a33f6d3059048c'
  file: src/paymaster/EtherspotPaymaster.sol
  lines:
  - 40
  - 47
  has: entryPoint.withdrawTo(payable(msg.sender), _amount);
  says: a sponsor withdraws its deposit by calling, to its own address
  for:
  - action
  - evidence-2
  - justification
- id: whitelist
  source: '0x7f690e93cecfca5a31e6e1df50a33f6d3059048c'
  file: src/paymaster/Whitelist.sol
  line: 52
  has: whitelist[msg.sender][_account] = true;
  says: a sponsor whitelists accounts by a direct call, under its own address
  for:
  - action
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: owner
  call: '0x7f690e93cecfca5a31e6e1df50a33f6d3059048c'
  fn: owner()(address)
  args: []
  from: '0x1111111111111111111111111111111111111111'
  is: '0x00000000000000000000000009fd4f6088f2025427ab1e89257a44747081ed59'
  says: the owner at the block, who has no function that replaces a sponsor key
  for:
  - notes
- id: signer-no-setsigner
  selector: '0x7f690e93cecfca5a31e6e1df50a33f6d3059048c'
  fn: setSigner(address)
  absent: true
  says: no setSigner function
  for:
  - notes
- id: signer-no-addsigner
  selector: '0x7f690e93cecfca5a31e6e1df50a33f6d3059048c'
  fn: addSigner(address)
  absent: true
  says: no addSigner function
  for:
  - notes
- id: signer-setter-refused
  call: '0x7f690e93cecfca5a31e6e1df50a33f6d3059048c'
  fn: setSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x09fd4f6088f2025427ab1e89257a44747081ed59'
  reverts: true
  says: 'a setSigner call by the owner reverts: no such function'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7f690e93, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Gas sponsor stops sponsoring if its account takes real code. Etherspot''s paymaster pays gas for
    accounts a sponsor whitelisted, when that sponsor signs the operation with ECDSA. A sponsor whose account takes
    real code can no longer sign, so its sponsorship stops; an EIP-7702 delegation keeps working. Tell sponsors
    to withdraw and whitelist from a new key before moving their account to real code. INFORMATIONAL PQ-17 (confirmed),
    moved from the old entry. Refuter agree.'
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "cd55da40653a173665e151fdb30f7a5898e27c35a13dc68ff54863fee2929caa"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no-vouch stands: the sponsor is the recovered address itself; no setSigner/addSigner exists and an owner call reverts; replacement would mean a new sponsor address, not a key replacement."
  claims: "117f875f5ea5fc1c94aa46c471ec164856ce25852260042bc3e7cac09128be79"
related: []
---

## What happens

Etherspot's paymaster pays gas for accounts a sponsor whitelisted, when that sponsor signs the operation with ECDSA. A sponsor whose account takes real code can no longer sign, so its sponsorship stops: the recovery runs before any code of the signer.

## Evidence

- [Validation](https://etherscan.io/address/0x7f690e93cecfca5a31e6e1df50a33f6d3059048c#code) recovers the sponsor from the signature and needs it to have whitelisted the sender.
- [withdrawFunds](https://etherscan.io/address/0x7f690e93cecfca5a31e6e1df50a33f6d3059048c#code) pays a sponsor's deposit to the caller, with no signature.

## Reviewer notes

### Mechanism

_validatePaymasterUserOp (EtherspotPaymaster.sol, lines 113-162) recovers sponsorSig from the signature in paymasterAndData with ECDSA.recover and returns SIG_VALIDATION_FAILED unless Whitelist.check(sponsorSig, sender) holds. The sponsor's deposit is keyed by that recovered address. A sponsor that is a contract cannot produce a signature that recovers to its own address. Deposits and whitelist entries are made by direct call (msg.sender), and withdrawFunds pays the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the validation has no code-size branch or second path (lines 113-162).
- Ruled out: Direct path for sponsoring: none; only the signature authorises a sponsorship, but the deposit leaves by withdrawFunds without a signature (lines 40-47).
- Ruled out: Nothing here fails with nobody migrating: no fixed gas amount, the recovery is a library call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: stays unfixed: no-vouch under the census ruling of 2026-12-27 (#5704): no owner setter replaces the sponsor key; the sponsor is the recovered address itself, so nothing is replaced by a direct call.

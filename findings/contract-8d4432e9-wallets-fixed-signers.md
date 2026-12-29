---
id: contract-8d4432e9-wallets-fixed-signers
format: 2
title: "User's wallet locks if its fixed enclave co-signer key takes real code"
status: confirmed
severity: CRITICAL
justification: "The owner's money would lock: every way to move it needs the enclave key, and nothing replaces that key."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-28
block: 26726400
contract:
  address: "0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Move the funds to a new wallet, signed by client and enclave, before the enclave key's account takes real code."
evidence_level: bytecode
checks:
- id: ec
  bytecode: "0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127"
  has: 60019060a0016020604051602081039080840390855afa
  says: "the signature is recovered with the precompile at address 1, given all remaining gas"
  for: [what]
- id: execute
  bytecode: "0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127"
  has: 87877f000000000000000000000000214af312958d81c95a9f68777b6db40010f12f8a610fbb565b
  says: "the spend path passes the enclave key, a constant in the code, to the signature check"
  for: [what, evidence-1, justification, action]
- id: heir-path
  bytecode: "0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127"
  has: 7f000000000000000000000000583edf1093284100b3e779f5e24804dad1f95efd87877f000000000000000000000000214af312958d81c95a9f68777b6db40010f12f8a610fbb565b
  says: "the heir's claim passes the heir's and the enclave's keys, both constants, to the same check"
  for: [what, evidence-1, justification]
- id: rotate
  bytecode: "0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127"
  has: 88887f000000000000000000000000214af312958d81c95a9f68777b6db40010f12f8a610fbb565b610c6c826001611392565b600155
  says: "replacing the client's key runs the same check with the enclave's key before it writes"
  for: [what, evidence-1, justification]
- id: enclave
  call: "0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127"
  fn: "enclave()(address)"
  is: "0x214af312958d81c95a9f68777b6db40010f12f8a"
  says: "the enclave key of this wallet"
  for: [what, evidence-2, notes]
- id: enclave-code
  code: "0x214af312958d81c95a9f68777b6db40010f12f8a"
  is: empty
  says: "the enclave key's account has no code at the block"
  for: [evidence-2, what]
- id: client
  call: "0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127"
  fn: "client()(address)"
  is: "0x28eb00f1a4a5b0dfbf9975456ca485b913d08ebd"
  says: "the client key of this wallet"
  for: [whose, notes]
- id: heir-key
  call: "0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127"
  fn: "heir()(address)"
  is: "0x583edf1093284100b3e779f5e24804dad1f95efd"
  says: "the heir key of this wallet"
  for: [notes]
- id: delayoff
  call: "0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127"
  data: "0x9ae5be5a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the delay of the delayed client-only path is 0, a constant in the code"
  for: [evidence-2, what, justification]
- id: modeoff
  call: "0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127"
  data: "0x9d414b87"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the client-only flag is off, a constant in the code"
  for: [evidence-2, what, justification]
- id: anyone
  call: "0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127"
  data: "0x865cc004000000000000000000000000ceef9f32fecfda587bbc31d59d6436e1003c17b600000000000000000000000000000000000000000000000000833290ee13080000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006acf6a9200000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e52506bdf3eaf87e4faa17ebc587e2a0b20fde254d6dce6cebd3d9866d0b654d44394b75f3ceeb5fb81ca3391ae0dc4175a96b244fd2e6aca3a9973121e628a11c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c2ed7882250aed4a1f79471c49227806485f7ed6ff2f7f2734a627ac374a78eb426da8cf79a78da82f735b254feee1d4913b886d6189bbe161733f89f12da6fc1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  at: 26190214
  is: "0x"
  says: "the wallet's one real spend also passes when an unrelated account sends it, so nothing checks who sends"
  for: [what, justification, notes]
- id: enclave-needed
  call: "0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127"
  data: "0x865cc004000000000000000000000000ceef9f32fecfda587bbc31d59d6436e1003c17b600000000000000000000000000000000000000000000000000833290ee13080000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000006acf6a9200000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e52506bdf3eaf87e4faa17ebc587e2a0b20fde254d6dce6cebd3d9866d0b654d44394b75f3ceeb5fb81ca3391ae0dc4175a96b244fd2e6aca3a9973121e628a11c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e52506bdf3eaf87e4faa17ebc587e2a0b20fde254d6dce6cebd3d9866d0b654d44394b75f3ceeb5fb81ca3391ae0dc4175a96b244fd2e6aca3a9973121e628a11c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  at: 26190214
  reverts_with: "0x05312688"
  says: "the same spend with the client's signature in place of the enclave's is refused"
  for: [what, evidence-1, justification]
- id: spend
  tx: "0x812dc9a5133e8b210127981fa474c0793d2cdb0fb8d9f90490da3a9cf83ec044"
  to: "0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127"
  ok: true
  says: "that spend, sent by the operator's account"
  for: [whose, notes]
- id: no-gate
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d2378de27e2bea0b16209484ceae0110ca6ba303/enclave-wallets/README.md"
  says: "how the wallets of this operator are paid from, and that their code never reads who calls it"
  for: [notes]
- id: vouch
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouches in the same transaction"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2beb5-2054-7614-ad3f-c6f76f2acea5, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-read at its block: constant enclave key 0x214a\u20262f8a has no code, client-only/delay off, execute/heir/rotate need the enclave key, real spend passes from a third account"
  claims: "d694601a82260ef6fbe2ba78e9a8b61bf8a84abd361f7a593b804643ef1a0e8e"
related:
- contract-d056f1d4-wallets-fixed-signers
---

## What happens

Every spend from this wallet, every change of its client key and every heir claim needs an ECDSA signature of one enclave key beside the client's or heir's. No function replaces that key. If its account takes real code, all fail, and the money is stuck unless the enclave's operator has it vouch.

## Evidence

- The [wallet's code](https://etherscan.io/address/0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127#code) holds the enclave key as a constant and checks it for each spend, heir claim and client-key change.
- Its client-only and time-delay paths are off, also as constants; its enclave key [0x214a...2f8a](https://etherscan.io/address/0x214af312958d81c95a9f68777b6db40010f12f8a) has no code.

## Reviewer notes

### Mechanism

An earlier version of the wallets of contract-d056f1d4-wallets-fixed-signers, deployed by the same account 0x8e98aeea...b0d4, without a proxy. The enclave key, the heir key 0x583edf1093284100b3e779f5e24804dad1f95efd, the client-only flag and the delay are immutables, so no function changes them. The code's five storage writes set the nonce, the time of the last spend and the client key (slot 0, now 0x28eb00f1a4a5b0dfbf9975456ca485b913d08ebd). execute (0x865cc004), the heir's claim (0xc0c3a6b4) and the client-key change (0xfd189e10) each recover two signatures and compare the second with the enclave key. The client-only path (0xb2d12675) needs the flag and the delayed one (0x5706a032) a delay above zero. The money is the client's; only the enclave's own code can vouch, and the client's or a relayer's transaction does not run it: unfixed third-party. No update path: CRITICAL (the census on #6072).

### Checks

- Who may send: anyone (check `anyone`). The code has no CALLER or ORIGIN opcode, so no gate limits a spend to the enclave's operator (the census on #6072). The operator's account sent the one spend, at block 26,190,215.
- eth_getCode at block 26,726,400: 5,130 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,726,400: no answer
- Sourcify and Etherscan for 0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127: not verified
- value at block 26,726,400: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 path for a key with code: the code's one STATICCALL is the ecrecover precompile.
- Ruled out: a fixed gas amount to the precompile: the recovery passes all remaining gas.

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726400.
- 2026-12-28: found among the transactions of the operator of the 89 wallets of #6072, and filed as the census ruled there.

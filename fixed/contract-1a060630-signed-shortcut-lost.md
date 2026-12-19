---
id: contract-1a060630-signed-shortcut-lost
format: 2
title: Forwarded wallet calls stop for owner devices whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only an owner device that moves its account to real code loses this signed path; it can still call
  its wallet directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  code: bytecode
  code_url: https://etherscan.io/address/0x1a0606300ceca332b356a3fcfe99471b5a7f22ba#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell owner devices whose accounts take real code to call their wallet directly; this forwarder then refuses
  their signatures.
evidence_level: bytecode
checks:
- id: sel-fwd
  selector: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  fn: forwardAccountOwnerCall(address,uint256,bytes,uint256,address,bytes)
  says: the forwarding entry is in the code
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash takes the eth_sign prefix
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  has: 915160019260a0808401939192601f1981019281900390910190855afa15
  says: the signer is recovered by a staticcall to precompile 1 forwarding all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dev
  bytecode: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  has: 63e7b4cac6
  says: the forwarder asks the account's devices() for the recovered signer
  for:
  - evidence-1
  - justification
  - what
- id: owner-flag
  bytecode: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  has: 6040513d606081101561182257600080fd5b5051
  says: it takes the first flag that devices() returns, the owner flag
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-revert
  bytecode: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  has: 24b73b30b634b21036b2b9b9b0b3b29039b4b3b732b9
  says: it reverts 'Invalid message signer' when the signer is not an owner device
  for:
  - evidence-1
- id: nonce-revert
  bytecode: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  has: 496e76616c6964206163636f756e74206e6f6e6365
  says: it reverts 'Invalid account nonce' on a wrong nonce
  for:
  - notes
- id: call-all
  bytecode: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  has: 6000865af1
  says: it calls the account forwarding all gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 value in the code
  for:
  - what
- id: fwd-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  is: '0'
  says: the forwarder holds no ETH
  for:
  - whose
- id: fwd-nonce-w
  call: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  fn: accounts(address)(uint256)
  args:
  - '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  is: '94'
  says: the forwarder's nonce for wallet 0xa2f5 is 94
  for:
  - what
- id: dev-fwd
  call: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  data: '0xe7b4cac60000000000000000000000001a0606300ceca332b356a3fcfe99471b5a7f22ba'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: wallet 0xa2f5 lists the forwarder as an owner device
  for:
  - evidence-2
  - what
  - whose
- id: dev-fwd-w2
  call: '0x1c1be89676a20bee8830083aaa959942ba057a79'
  data: '0xe7b4cac60000000000000000000000001a0606300ceca332b356a3fcfe99471b5a7f22ba'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: wallet 0x1c1b lists the forwarder as an owner device
  for:
  - evidence-3
- id: dev-f23aed
  call: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  data: '0xe7b4cac6000000000000000000000000f23aede4a2a7d47704b66f3b4b351a20c0edda54'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: 0xf23aede4 is an owner device of wallet 0xa2f5
  for:
  - justification
- id: dev-relayer
  call: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  data: '0xe7b4cac6000000000000000000000000c848761860f82bcafbf8a9853a43767b14ee7773'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the relayer is not a device of wallet 0xa2f5
  for:
  - notes
- id: code-f23aed
  code: '0xf23aede4a2a7d47704b66f3b4b351a20c0edda54'
  is: empty
  says: the device 0xf23aede4 has no code
  for:
  - notes
- id: nonce-f23aed
  nonce: '0xf23aede4a2a7d47704b66f3b4b351a20c0edda54'
  is: 0
  says: the device 0xf23aede4 has nonce 0
  for:
  - notes
- id: w-owner-gate
  bytecode: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  has: 3360009081526020819052604090205460609060ff16610635
  says: the wallet's executeTransaction requires the caller's owner flag
  for:
  - action
  - evidence-2
  - justification
  - what
- id: w-add-gate
  bytecode: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  has: 3360009081526020819052604090205460ff1661084157600080fd
  says: the wallet's addDevice requires the caller's owner flag
  for:
  - notes
- id: w-exec-dead
  call: '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  fn: executeTransaction(address,uint256,bytes)(bytes)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - 0x
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: a caller that is not an owner device cannot execute
  for:
  - evidence-2
  - what
- id: w-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  is: '19590318721050818932'
  says: wallet 0xa2f5 holds 19.59 ETH
  for:
  - evidence-2
  - whose
- id: w2-code
  code: '0x1c1be89676a20bee8830083aaa959942ba057a79'
  bytes: 2584
  says: wallet 0x1c1b has wallet code of 2,584 bytes, like 0xa2f5
  is: contract
  for:
  - notes
- id: tx-last
  tx: '0x9811207016d56b73101c01e01997316edeabfb6ac214b1c95878fef3867ea756'
  to: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  ok: true
  says: the last forwarded call, at block 23,940,539, succeeded
  for:
  - evidence-3
- id: tx-w
  tx: '0x22130be8ec71984528d32902997b9dd3a771456d44c6582934929b0f3b6a63e2'
  to: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  ok: true
  says: the last forwarded call for wallet 0xa2f5, at block 13,826,437, succeeded
  for:
  - notes
- id: relayer-nonce
  nonce: '0xc848761860f82bcafbf8a9853a43767b14ee7773'
  min: 16411
  says: the relayer that submitted the forwarded calls has nonce 16,411 at the block
  for:
  - notes
- id: relayer-nonce-then
  nonce: '0xc848761860f82bcafbf8a9853a43767b14ee7773'
  is: 15929
  at: 20000000
  says: 'the relayer had nonce 15,929 at block 20,000,000: it still sends'
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: fwd-nonce-w-then
  call: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  fn: accounts(address)(uint256)
  args:
  - '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  is: '94'
  at: 13826437
  says: 'the nonce for wallet 0xa2f5 was already 94 at block 13,826,437: no forwarded call for it since'
  for:
  - what
- id: fwd-nonce-w-before
  call: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  fn: accounts(address)(uint256)
  args:
  - '0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1'
  is: '93'
  at: 13826436
  says: the nonce for wallet 0xa2f5 was 93 one block earlier
  for:
  - what
- id: logs-w
  logs: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  topic: '0xabdd351df118af9f4fddc77805d3855fc9b508fd37b13ed9bda0027c30d7aafb'
  from: 13826437
  to: 13826437
  has: a2f5bf5eb1b8894a514162ca7abe5f095a5371b1
  says: the forwarder's event at block 13,826,437 names wallet 0xa2f5
  for:
  - what
- id: logs-w2
  logs: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  topic: '0xabdd351df118af9f4fddc77805d3855fc9b508fd37b13ed9bda0027c30d7aafb'
  from: 23940539
  to: 23940539
  has: 1c1be89676a20bee8830083aaa959942ba057a79
  says: the forwarder's event at block 23,940,539 names wallet 0x1c1b
  for:
  - evidence-3
- id: fwd-nonce-w2
  call: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  fn: accounts(address)(uint256)
  args:
  - '0x1c1be89676a20bee8830083aaa959942ba057a79'
  is: '1'
  says: the nonce for wallet 0x1c1b is 1 at the block
  for:
  - evidence-3
- id: fwd-nonce-w2-then
  call: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  fn: accounts(address)(uint256)
  args:
  - '0x1c1be89676a20bee8830083aaa959942ba057a79'
  is: '1'
  at: 23940539
  says: 'and was already 1 at block 23,940,539: no forwarded call for it since'
  for:
  - evidence-3
- id: fw-events
  logs: '0x1a0606300ceca332b356a3fcfe99471b5a7f22ba'
  topic: '0xabdd351df118af9f4fddc77805d3855fc9b508fd37b13ed9bda0027c30d7aafb'
  from: 9969247
  to: 26438999
  count: 17216
  says: 17,216 forwarded calls since creation, for 1,580 accounts, the last at block 23,940,539
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a060630, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review: unverified forwarder (6,348 bytes; bytecode evidence, candidate; holds
    nothing) serving device-key wallets that list it as an owner device. Its forward functions check a per-wallet
    nonce, recover an eth_sign-prefixed signature with precompile 1 (all gas), require the owner flag from the wallet''s
    devices(), then call the wallet; no ERC-1271; no gate on who submits. INFORMATIONAL PQ-19 notice, impact liveness,
    whose users: the signer, an owner device, can call its wallet''s executeTransaction/addDevice/removeDevice directly.
    Use: 17,216 forwarded calls for 1,580 accounts since creation, the last at block 23,940,539 (reader''s own scan,
    cited as a logs check; question answered); for wallet 0xa2f5 none since block 13,826,437. Refuter agreed with
    no objection.'
related: []
---

## What happens

This forwarder runs owner devices' ECDSA-signed calls on wallets that list it as an owner device; for wallet 0xa2f5…71b1 it ran none after block 13,826,437. A device whose account takes real code can no longer sign here but can still call its wallet directly; an EIP-7702 delegation keeps working.

## Evidence

- [forwardAccountOwnerCall](https://etherscan.io/address/0x1a0606300ceca332b356a3fcfe99471b5a7f22ba#code) recovers an eth_sign-prefixed ECDSA signature and calls the wallet only for its owner device.
- [executeTransaction](https://etherscan.io/address/0xa2f5bf5eb1b8894a514162ca7abe5f095a5371b1#code) of wallet 0xa2f5…71b1 (19.59 ETH) runs for an owner-device caller, with no signature.
- [A relayer's call](https://etherscan.io/tx/0x9811207016d56b73101c01e01997316edeabfb6ac214b1c95878fef3867ea756) at block 23,940,539 forwarded a signed call to wallet 0x1c1b…7a79.

## Reviewer notes

### Mechanism

forwardAccountOwnerCall (0x4818c86f) (and 2- to 5-call variants) take an account, a nonce, call data, a fee, a fee token and a signature. It requires the nonce to equal accounts(account), hashes this contract, the selector, account, nonce, data, fee, tx.gasprice and fee token with the eth_sign prefix, requires 65 bytes with v 27 or 28, and recovers the signer with precompile 1, forwarding all gas. It requires the first flag of account.devices(signer), the owner flag ('Invalid message signer'), increments the nonce, emits (account, nonce), calls the account with each data forwarding all gas, and, if a fee is set, pays the caller through the account's executeTransaction. The call reaches a wallet only because the wallet lists the forwarder as an owner device; wallet 0xa2f5 runs executeTransaction, addDevice and removeDevice for any owner-device caller, so the signer can do the same act itself. Under EIP-8151 a device with real code recovers nothing and the forwarder reverts. Funds stay in the wallets.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a device with code: the forwarder asks the signer nothing; neither 0x1626ba7e nor 0x20c13b0b is in its code.
- Ruled out: a fixed gas amount: the recovery forwards all gas.
- Ruled out: a rotate-signer case: the signer must already be an owner device of the wallet, which runs the same calls for that device directly.
- Ruled out: a caller gate: the relayer 0xc848761860f82bcafbf8a9853a43767b14ee7773 that submitted the calls is not a device of wallet 0xa2f5; msg.sender is read only to pay the fee.
- Ruled out: a conflict with wallet 0xa2f5's signed-shortcut draft: it names this forwarder as a lost signed path, INFORMATIONAL.
- Ruled out: unused: the forwarder holds no ETH and wallet 0xa2f5's nonce has not moved since block 13,826,437, but the relayer still sends (nonce 15,929 at block 20,000,000, at least 16,411 at the block) and the wallets still list it: dormant, not closed. Device 0xf23aede4a2a7d47704b66f3b4b351a20c0edda54 of wallet 0xa2f5 has nonce 0 and no code.
- Ruled out: reader: question 1 is answered by the reader's own scan of the forwarder's event from creation (9,969,247) to 26,438,999: 17,216 events for 1,580 accounts, the last at block 23,940,539 (cited as a logs check); which wallets added it without using it is not read and changes nothing here. The wallet's other device contracts are outside this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

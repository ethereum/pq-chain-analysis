---
id: contract-0d716ca9-own-signature-only-exit
format: 2
title: Users whose accounts take real code can no longer request withdrawals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a user moves its own account to real code; the core is an upgradeable proxy.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  code: decompiled
  code_url: code/0xf56b8321337d7b902e504d91214a02de852fb4936bf1345522f3dc49721a49a2.sol
  proxy_of: '0x9d307cddef0b23f5217ebf3aca5f79f0b499f8c4'
  copies: 3
  family: 7a4557765b7d4c65b6e91084a752fbae
  upgradeable: 'yes'
  admin: '0x919bf7ba0795bb7e69d6920864ecb3861a2359dd'
value:
  usd: 5418
  whose: users
  basis: held
activity:
  txs_90d: 2503
impact: liveness
action: Tell users to withdraw before moving their accounts to real code, or upgrade the core to accept ERC-1271
  for them.
evidence_level: bytecode
checks:
- id: req-tx
  tx: '0x3f2e2213a01c35b7ed7b0caa68b6bcc6225ea6f13ed76d668e074bb3f6b2ad98'
  to: '0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  ok: true
  says: a signed withdrawal request sent to the core by another account succeeded
  for:
  - evidence-1
  - what
- id: replay-code
  replay: '0x3f2e2213a01c35b7ed7b0caa68b6bcc6225ea6f13ed76d668e074bb3f6b2ad98'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer the request reverts under EIP-8151
  for:
  - evidence-1
  - what
- id: replay-del
  replay: '0x3f2e2213a01c35b7ed7b0caa68b6bcc6225ea6f13ed76d668e074bb3f6b2ad98'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer the request still succeeds
  for:
  - evidence-1
  - what
- id: replay-8151
  replay: '0x3f2e2213a01c35b7ed7b0caa68b6bcc6225ea6f13ed76d668e074bb3f6b2ad98'
  run: eip8151
  ok: true
  says: under EIP-8151 alone the request succeeds as sent
  for:
  - notes
- id: payout-tx
  tx: '0xe32eba559f49cfd2dcc68af81868c0759efc1c691d922568506e72ebc032d0f0'
  to: '0xef47e905451c17d03ac04dbcae0b7a3a393ff345'
  ok: true
  says: the payout transaction nine blocks after the request succeeded
  for:
  - evidence-3
- id: payout-log
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  - '0x0000000000000000000000002fbc9647b05525dd39b865bea187558dfe1a0977'
  from: 26390887
  to: 26390887
  has: '989680'
  count: 1
  says: in that block the core sent the requesting user 10 USDC
  for:
  - evidence-3
  - what
- id: dep-log
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000061f2dedd5c6a821b85d78f291bc1379bf5335190'
  - '0x0000000000000000000000000d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  from: 26406869
  to: 26406869
  count: 1
  says: a user deposited 400 USDC into the core in that block
  for:
  - what
  - whose
- id: bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  is: '5419770639'
  says: the core holds about 5,419.77 USDC
  for:
  - whose
- id: route
  bytecode: '0x9d307cddef0b23f5217ebf3aca5f79f0b499f8c4'
  has: 731b00d8fe01037b00dc133d3e501e56826244266c803b1561081b57610d5d9385936040519586948593849363d3db81af
  says: 0x71cfd794 delegates to the library's function 0xd3db81af
  for:
  - what
- id: sender
  bytecode: '0x1b00d8fe01037b00dc133d3e501e56826244266c'
  has: 6001600160a01b0316331461215657601890335f520160205260ff60405f205416
  says: the request's sender must be the user or an address flagged at base slot+0x18
  for:
  - what
- id: rec
  bytecode: '0x1b00d8fe01037b00dc133d3e501e56826244266c'
  has: 82805260015afa
  says: the recovery is a STATICCALL to address 1 with no fixed gas amount
  for:
  - what
- id: eq
  bytecode: '0x1b00d8fe01037b00dc133d3e501e56826244266c'
  has: 6001600160a01b0316141590505f806108ff
  says: 0xd3db81af compares the recovered address with the user in the request
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x1b00d8fe01037b00dc133d3e501e56826244266c'
  has: 1626ba7e
  absent: true
  says: the library holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: proxy
  storage: '0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009d307cddef0b23f5217ebf3aca5f79f0b499f8c4'
  says: the core is an EIP-1967 proxy of 0x9d307cdd...f8c4
  for:
  - justification
- id: upg
  selector: '0x9d307cddef0b23f5217ebf3aca5f79f0b499f8c4'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation has the UUPS upgrade function
  for:
  - action
  - justification
- id: owner
  call: '0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  fn: owner()(address)
  is: '0x919bf7ba0795bb7e69d6920864ecb3861a2359dd'
  says: the core's owner is the contract 0x919bf7ba...59dd
  for:
  - action
- id: frozen
  call: '0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  data: '0x6e690998'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the core's flag read by 0x6e690998 is unset
  for:
  - notes
- id: escape
  bytecode: '0x9d307cddef0b23f5217ebf3aca5f79f0b499f8c4'
  has: 60ff5f805160206148c8833981519152541615610e9257
  says: 0xb4c14656 reverts unless that flag is set
  for:
  - notes
- id: impl-now
  storage: '0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008ee36ecdcf6af8a42c09554cc03c415554a20b42'
  at: 26538999
  says: after the upgrade the core's implementation is 0x8ee36ecd...0b42
  for:
  - evidence-2
- id: upgraded
  logs: '0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  topic: '0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b'
  topics:
  - '0x0000000000000000000000008ee36ecdcf6af8a42c09554cc03c415554a20b42'
  from: 26469890
  to: 26469890
  count: 1
  says: the core was upgraded to 0x8ee36ecd...0b42 at block 26,469,890
  for:
  - evidence-2
  - justification
- id: route-now
  bytecode: '0x8ee36ecdcf6af8a42c09554cc03c415554a20b42'
  has: 73552e07be090ed73f7f6afa50a24031b6c8a4c529803b156103c657610bd39385936040519586948593849363d3db81af
  at: 26538999
  says: the new implementation delegates the request to 0x552e07be's 0xd3db81af
  for:
  - evidence-2
  - what
- id: eq-now
  bytecode: '0x552e07be090ed73f7f6afa50a24031b6c8a4c529'
  has: 6001600160a01b0316141590505f806108ff
  at: 26538999
  says: the new library compares the recovered address with the user, as before
  for:
  - evidence-2
  - what
- id: rec-now
  bytecode: '0x552e07be090ed73f7f6afa50a24031b6c8a4c529'
  has: 82805260015afa
  at: 26538999
  says: the new library recovers by a STATICCALL to address 1 with no fixed gas amount
  for:
  - what
- id: sender-now
  bytecode: '0x552e07be090ed73f7f6afa50a24031b6c8a4c529'
  has: 6001600160a01b0316331461208757601890335f520160205260ff60405f205416
  at: 26538999
  says: 'the new library keeps the sender check: the user or an address flagged at base+0x18'
  for:
  - what
- id: no1271-now
  bytecode: '0x552e07be090ed73f7f6afa50a24031b6c8a4c529'
  has: 1626ba7e
  absent: true
  at: 26538999
  says: the new library holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: frozen-now
  call: '0x0d716ca9fc2bfd8c66d2af2fb38b56d08809a8cc'
  data: '0x6e690998'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 26538999
  says: the flag read by 0x6e690998 is still unset after the upgrade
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
- who: r-0d716ca9-2, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified upgradeable core (proxy, timelock owner; 3 addresses), filed under own-signature-only-exit:
    a user withdraws only through a request whose ECDSA signature must recover to that user, even when sent by the
    user; no ERC-1271; the only signature-free exit opens under a hard pause only the timelock can set. Upgraded
    on 2026-11-22 with the same logic (checks at 26,538,999). 5,419.77 USDC of users. LOW -> INFORMATIONAL PQ-16,
    liveness, candidate. Refuter objected that the cited code was superseded; the author added checks on the new
    implementation; the same refuter agreed.'
related: []
---

## What happens

Users deposit USDC here and withdraw through a request they sign with ECDSA, sent by them or an approved sender. It counts only if the signature recovers to the user named in it. A user whose account takes real code can no longer request withdrawals; an EIP-7702 delegation keeps working.

## Evidence

- [This withdrawal request](https://etherscan.io/tx/0x3f2e2213a01c35b7ed7b0caa68b6bcc6225ea6f13ed76d668e074bb3f6b2ad98) reverts in a replay with real code at its signer; with a delegation it works.
- Since the 2026-11-22 upgrade, [the request code](https://etherscan.io/address/0x552e07be090ed73f7f6afa50a24031b6c8a4c529#code) still compares the recovered address with the user and has no ERC-1271 path.
- [The payout](https://etherscan.io/tx/0xe32eba559f49cfd2dcc68af81868c0759efc1c691d922568506e72ebc032d0f0) then sent that user the 10 USDC it had requested.

## Reviewer notes

### Mechanism

At the study block the core (EIP-1967 proxy, implementation 0x9d307cddef0b23f5217ebf3aca5f79f0b499f8c4) routes selector 0x71cfd794 by delegatecall to library 0x1b00d8fe01037b00dc133d3e501e56826244266c, function 0xd3db81af, which accepts only action type 5. It decodes (user, amount, nonce, deadline), checks the deadline, the user's flag at base+0x19 and a cooldown, then requires the caller to be the user or an address flagged at base+0x18 (routine 0x211e). It recovers the EIP-712 digest (type hash 0x6d6660a4...) with a STATICCALL to address 1 given all but 1/64 of the remaining gas and reverts with 0x5cd5d233 unless the result equals the user, also when the user sends the request itself. On success it queues an action-5 message (event 0xd8df706b...). Example: request 0x3f2e2213... (block 26,390,878) queued 10 USDC for 0x2fbc9647...; nine blocks later 0xef47e905... called 0xa400c58e, which sent the user 10,000,000 USDC units. After the study block the owner timelock upgraded the core twice (blocks 26,468,123 and 26,469,890, tx 0x71729536...); it now runs implementation 0x8ee36ecdcf6af8a42c09554cc03c415554a20b42, which routes 0x71cfd794 to library 0x552e07be090ed73f7f6afa50a24031b6c8a4c529, function 0xd3db81af, with the same compare, sender check (jump target 0x2087) and recovery, and no reference to the old library.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a direct withdrawal request: 0xd3db81af checks the signature unconditionally, also when the user is the caller; no other user function that requests a withdrawal without a signature was found in the core or its libraries.
- Ruled out: the caller-only exit 0xb4c14656: it reverts unless the core's flag read by 0x6e690998 is set, and that flag is unset at the block and at block 26,538,999.
- Ruled out: ERC-1271: neither the old nor the current request library, nor the study block's implementation, holds the selector 0x1626ba7e.
- Ruled out: a fixed gas amount: the recovery forwards all but 1/64 of the remaining gas, and the request replayed under EIP-8151 alone succeeds.
- Ruled out: other actions (types 1, 8 or 12, 9, 13) only check the format of the signatures they pass on; they recover nothing here.
- Ruled out: the oracle adapters this core calls, 0x5302fa390a0af7c9a85938e71a7fe8cf9ce9bf35 and 0x6c3fb358a7900e1fde64c543492d2f3d03b5e6bc, check a constant co-signer; they have their own cards, consistent with this one.

### Questions

- Whether the operator side can pay a migrated user out without that user's signed request (through the messages it relays) is not established from the unverified code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: the core runs new code (0x36a79e3d) since block 26,740,689. It still sends the request to the same library, 0x552e07be. It held 4,850 USDC at block 26,752,100 (#209).

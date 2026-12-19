---
id: contract-21b004f8-signed-shortcut-lost
format: 2
title: Relay hub refuses relayed calls from users whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only relayed calls are lost, and only for a user who moves its own account to real code.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21b004f88a71fa8184523f07c56636b960d03baa'
  code: bytecode
  code_url: https://etherscan.io/address/0x21b004f88a71fa8184523f07c56636b960d03baa#code
  proxy_of: '0xe5737bad730fce4ef0a5de95a817f4df267c5d4a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x30d6d705422eca53b402a38be78719ce7d2e3c2c'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Warn users of relayed calls that moving their account to real code ends them here; an EIP-7702 delegation
  keeps them.
evidence_level: bytecode
checks:
- id: sel-relay
  bytecode: '0xe5737bad730fce4ef0a5de95a817f4df267c5d4a'
  has: 63405cec67
  says: relayCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,bytes) is in the dispatcher
  for:
  - what
- id: prefix
  bytecode: '0xe5737bad730fce4ef0a5de95a817f4df267c5d4a'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the request hash is prefixed with the Ethereum signed-message header
  for:
  - what
- id: recover
  bytecode: '0xe5737bad730fce4ef0a5de95a817f4df267c5d4a'
  has: 60019260a0808401939192601f1981019281900390910190855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xe5737bad730fce4ef0a5de95a817f4df267c5d4a'
  has: 8c6001600160a01b031661146e87611462846132b6565b9063ffffffff61330716565b6001600160a01b0316146114995760016040
  says: canRelay compares the recovered address with an argument and returns status 1 when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: canrelay-ok
  call: '0x21b004f88a71fa8184523f07c56636b960d03baa'
  fn: canRelay(address,address,address,bytes,uint256,uint256,uint256,uint256,bytes,bytes)(uint256,bytes)
  args:
  - '0x78173916490bf82d6581794ef33b38678cac6878'
  - '0x341525fa5855057d6e9ebadc4d7f8cb185868818'
  - '0xfdf3b272bdef693d757e94c171695b6244131fee'
  - '0xd5da6fb70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004111deae411e13c250aa1661bcef1776dd7c1fb2ea68330f0ff98950a293db10f85057678a7315c33388e89bdb80100dce5d6dbd6458e6b7c9e2ce440efefab4551c00000000000000000000000000000000000000000000000000000000000000'
  - '70'
  - '10000000000'
  - '1000000'
  - '0'
  - '0x3c0a6688d3ccb8d179af2832545b855d35a3140077344913918b8d9ef9451a7a1fbac22426f0224ed36eada79d89e783cee2f3e09b57795edd78baccb11b04a71c'
  - 0x
  is:
  - '2'
  - 0x
  says: with the relayed call's own arguments the signature matches the named user (status 2, only the nonce has
    moved on)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: canrelay-bad
  call: '0x21b004f88a71fa8184523f07c56636b960d03baa'
  fn: canRelay(address,address,address,bytes,uint256,uint256,uint256,uint256,bytes,bytes)(uint256,bytes)
  args:
  - '0x78173916490bf82d6581794ef33b38678cac6878'
  - '0x2a3ea75f2c72a93dbafda2e05ec4b320d9f32591'
  - '0xfdf3b272bdef693d757e94c171695b6244131fee'
  - '0xd5da6fb70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004111deae411e13c250aa1661bcef1776dd7c1fb2ea68330f0ff98950a293db10f85057678a7315c33388e89bdb80100dce5d6dbd6458e6b7c9e2ce440efefab4551c00000000000000000000000000000000000000000000000000000000000000'
  - '70'
  - '10000000000'
  - '1000000'
  - '0'
  - '0x3c0a6688d3ccb8d179af2832545b855d35a3140077344913918b8d9ef9451a7a1fbac22426f0224ed36eada79d89e783cee2f3e09b57795edd78baccb11b04a71c'
  - 0x
  is:
  - '1'
  - 0x
  says: the same signature naming another user returns status 1, wrong signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271a
  bytecode: '0xe5737bad730fce4ef0a5de95a817f4df267c5d4a'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) call
  for:
  - action
  - what
- id: no1271b
  bytecode: '0xe5737bad730fce4ef0a5de95a817f4df267c5d4a'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) call
  for:
  - action
  - what
- id: tx
  tx: '0x300003ad044dc46063e2e196f96df2651698a3b2c32a4cde98d601d5db0cb320'
  to: '0x21b004f88a71fa8184523f07c56636b960d03baa'
  ok: true
  says: a relayCall to the hub succeeded
  for:
  - evidence-2
  - what
- id: relay
  call: '0x21b004f88a71fa8184523f07c56636b960d03baa'
  fn: getRelay(address)(uint256,uint256,uint256,address,uint8)
  args:
  - '0x78173916490bf82d6581794ef33b38678cac6878'
  is:
  - '10000000000000000'
  - '604800'
  - '0'
  - '0x5c27e70195d7010b0805c8da113df41f793b4ac9'
  - '2'
  says: relay 0x78173916 is registered with a 0.01 ETH stake owned by 0x5c27e701
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x21b004f88a71fa8184523f07c56636b960d03baa'
  is: '10000000000000001'
  says: 'the hub holds 0.01 ETH and 1 wei: the relay''s stake and a 1-wei deposit'
  for:
  - whose
- id: impl-slot
  storage: '0x21b004f88a71fa8184523f07c56636b960d03baa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e5737bad730fce4ef0a5de95a817f4df267c5d4a'
  says: the EIP-1967 implementation slot points to 0xe5737bad
  for:
  - proxy_of
  - upgradeable
- id: admin-slot
  storage: '0x21b004f88a71fa8184523f07c56636b960d03baa'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000030d6d705422eca53b402a38be78719ce7d2e3c2c'
  says: the EIP-1967 admin slot holds ProxyAdmin 0x30d6d705
  for:
  - admin
  - upgradeable
- id: admin-owner
  call: '0x30d6d705422eca53b402a38be78719ce7d2e3c2c'
  fn: owner()(address)
  is: '0x5c27e70195d7010b0805c8da113df41f793b4ac9'
  says: the ProxyAdmin is owned by 0x5c27e701, which can upgrade the hub
  for:
  - upgradeable
- id: owner-eoa
  code: '0x5c27e70195d7010b0805c8da113df41f793b4ac9'
  is: empty
  says: the admin owner is a plain account
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-21b004f8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: GSN v1 relay hub proxy (unverified implementation): canRelay requires the from user''s own ECDSA
    signature; the recipient''s deployWallet can be called directly by the user. Moved to signed-shortcut-lost,
    PQ-19, INFORMATIONAL; candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode canRelay compares the recovery with from: status 2 for the real from, 1 otherwise; no 1271"
  claims: "2523ffc355ecb69c66b7aceda2e1ce18aa5c5ad6fe3447999e1839e30d38c038"
related: []
---

## What happens

This relay hub forwards a user's call to a recipient contract when a relay submits it with the user's ECDSA signature. The recovered address must equal the user named in the call, with no other way to sign, so a user whose account takes real code is refused; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0xe5737bad730fce4ef0a5de95a817f4df267c5d4a#code) recovers the signer of a relayed call and returns a wrong-signature status unless it is the named user.
- [A relayed call](https://etherscan.io/tx/0x300003ad044dc46063e2e196f96df2651698a3b2c32a4cde98d601d5db0cb320) the hub accepted; its signature still matches the user it names.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (implementation 0xe5737bad, unverified, version() 1.0.0) whose code is a relay hub with the GSN v1 interface: relayCall, canRelay, stake, registerRelay, depositFor, penalize functions, plus allow/disallow. canRelay hashes the request, prefixes it with the Ethereum signed-message header, recovers it with the precompile (gas: all remaining) and compares the result with the from argument; on a mismatch it returns status 1 (wrong signature). Called at the block with the arguments of relayed call 0x300003ad by relay 0x78173916, canRelay returns 2 (wrong nonce: the signature still matches, the nonce moved on); with another from it returns 1. The signer is therefore the user named in each call, not a stored key: nothing needs replacing, and no upgrade is needed for a user to keep a plain account or an EIP-7702 delegation. Upgrades go through ProxyAdmin 0x30d6d705, owned by 0x5c27e701, which also owns the registered relay 0x78173916 (stake 0.01 ETH, unstake delay one week). The hub holds that stake plus 1 wei.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's claim of a stored signer set replaceable only by an upgrade: the recovered address is compared with the from argument (canRelay status 2 with the real from, 1 with another), so the root issue is a lost relayed path, not a trusted key.
- Ruled out: an ERC-1271 path for a user with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a fixed gas amount: the precompile call passes GAS (all remaining) to STATICCALL.
- Ruled out: an implementation never used alone: the proxy is initialized and holds a registered relay with its stake; the implementation address itself has no state in use here.
- Ruled out: a lead for the reader, not filed here: penalizeRepeatedNonce and penalizeIllegalTransaction recover a relay's own transaction signatures, so a relay whose account took real code could no longer be penalized (a fraud-proof check, possibly a rated issue of its own).

### Questions

- Which team runs this hub? No verified source or page names it; the proxy admin owner is 0x5c27e70195d7010b0805c8da113df41f793b4ac9.
- Do the hub's recipients (0xfdf3b272bdef693d757e94c171695b6244131fee in the one call read) accept the same call sent directly by the user, which would keep the act open without the relay?
- Which relays and recipients are registered at the block besides 0x78173916 and 0xfdf3b272 (RelayAdded and Deposited logs)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

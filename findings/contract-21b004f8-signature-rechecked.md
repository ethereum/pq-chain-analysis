---
id: contract-21b004f8-signature-rechecked
format: 2
title: Relay hub can no longer slash cheating relays whose accounts take real code
status: confirmed
severity: LOW
justification: A cheating relay with real code escapes its penalty; the live owner of the hub's admin can upgrade
  it.
category: voided-by-migration
pattern: PQ-15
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
activity: {}
impact: liveness
action: Upgrade the hub so a relay whose account has real code can still be penalized, or retire it and unstake
  its relays.
evidence_level: bytecode
checks:
- id: rn-same
  call: '0x21b004f88a71fa8184523f07c56636b960d03baa'
  fn: penalizeRepeatedNonce(bytes,bytes,bytes,bytes)()
  args:
  - '0xdc05018252089400000000000000000000000000000000000000018001'
  - '0x0f38068e5c1bb2d789a15a62d3901c052d2f5403c280bd121e92fbb821bbab1105744250c297e2f465076f467d1c29f3955ea655a8bc0620142354c3355a3ff71b'
  - '0xdc05018252089400000000000000000000000000000000000000018002'
  - '0xdce6d7fbe359fd42bf532d2542bd74a416c029529524700418dd6a511ce6712b52f53038c6e92b0b8860d233a302a252b550cce390c631844381a0843011d72a1b'
  reverts_with: Unstaked relay
  says: 'two transactions with one nonce, both signed by a key that is not a relay: the hub recovers the signer
    and refuses it as not a staked relay'
  for:
  - evidence-1
  - justification
  - what
- id: rn-diff
  call: '0x21b004f88a71fa8184523f07c56636b960d03baa'
  fn: penalizeRepeatedNonce(bytes,bytes,bytes,bytes)()
  args:
  - '0xdc05018252089400000000000000000000000000000000000000018001'
  - '0x0f38068e5c1bb2d789a15a62d3901c052d2f5403c280bd121e92fbb821bbab1105744250c297e2f465076f467d1c29f3955ea655a8bc0620142354c3355a3ff71b'
  - '0xdc05018252089400000000000000000000000000000000000000018002'
  - '0x9c34572a9cdc8e7b30a0b6643e4e85db9b544d99aaaf7a79201c54d03401859d488f808414062169496d02c79f23cc898fa7f94342188ace6656ff4a86f00f4f1c'
  reverts_with: Different signer
  says: 'the same pair signed by two different keys is refused: the hub compares the two recovered signers'
  for:
  - evidence-1
  - justification
  - what
- id: rn-nonce
  call: '0x21b004f88a71fa8184523f07c56636b960d03baa'
  fn: penalizeRepeatedNonce(bytes,bytes,bytes,bytes)()
  args:
  - '0xdc05018252089400000000000000000000000000000000000000018001'
  - '0x0f38068e5c1bb2d789a15a62d3901c052d2f5403c280bd121e92fbb821bbab1105744250c297e2f465076f467d1c29f3955ea655a8bc0620142354c3355a3ff71b'
  - '0xdc06018252089400000000000000000000000000000000000000018002'
  - '0x529c586b9e7a03776fb6ef9585424fc44d8df297a1bb2363468e8c31f25f35cd11ec497926a2882836006841d519878402e3ecd7c8c146e000da6268820067a91c'
  reverts_with: Different nonce
  says: two transactions of one signer with different nonces are refused
  for:
  - what
- id: il
  call: '0x21b004f88a71fa8184523f07c56636b960d03baa'
  fn: penalizeIllegalTransaction(bytes,bytes)()
  args:
  - '0xdc05018252089400000000000000000000000000000000000000018001'
  - '0x0f38068e5c1bb2d789a15a62d3901c052d2f5403c280bd121e92fbb821bbab1105744250c297e2f465076f467d1c29f3955ea655a8bc0620142354c3355a3ff71b'
  reverts_with: Unstaked relay
  says: a signed transaction that is not a relay call is recovered and its signer must be a staked, registered or
    removed relay
  for:
  - what
- id: states
  bytecode: '0xe5737bad730fce4ef0a5de95a817f4df267c5d4a'
  has: 60036001600160a01b0382166000908152606860205260409020600390810154600160a01b900460ff169081111561355257fe5b145b613596576040805162461bcd60e51b815260206004820152600e60248201526d556e7374616b65642072656c6179
  says: the penalty accepts a relay in state 3 (removed) as well as 1 and 2, and otherwise reverts with Unstaked
    relay
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xe5737bad730fce4ef0a5de95a817f4df267c5d4a'
  has: 60019260a0808401939192601f1981019281900390910190855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271a
  bytecode: '0xe5737bad730fce4ef0a5de95a817f4df267c5d4a'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) call
  for:
  - what
- id: no1271b
  bytecode: '0xe5737bad730fce4ef0a5de95a817f4df267c5d4a'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) call
  for:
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
  says: relay 0x78173916 is registered with a 0.01 ETH stake, a one-week unstake delay, owned by 0x5c27e701
  for:
  - evidence-2
  - what
  - whose
- id: relay-word3
  storage: '0x21b004f88a71fa8184523f07c56636b960d03baa'
  slot: '0x616b84b546ba52829d6faa2e64af52e1453eb16b5a97b922260685ced8207574'
  is: '0x0000000000000000000000025c27e70195d7010b0805c8da113df41f793b4ac9'
  says: the relay's record (mapping slot 0x68, word 3) holds its owner and state 2
  for:
  - notes
- id: sel-remove
  selector: '0xe5737bad730fce4ef0a5de95a817f4df267c5d4a'
  fn: removeRelayByOwner(address)
  says: the hub has removeRelayByOwner
  for:
  - notes
- id: unstake-early
  call: '0x21b004f88a71fa8184523f07c56636b960d03baa'
  fn: unstake(address)()
  args:
  - '0x78173916490bf82d6581794ef33b38678cac6878'
  from: '0x5c27e70195d7010b0805c8da113df41f793b4ac9'
  override:
    '0x21b004f88a71fa8184523f07c56636b960d03baa':
      stateDiff:
        '0x616b84b546ba52829d6faa2e64af52e1453eb16b5a97b922260685ced8207573': '0x000000000000000000000000000000000000000000000000000000ffffffffff'
        '0x616b84b546ba52829d6faa2e64af52e1453eb16b5a97b922260685ced8207574': '0x0000000000000000000000035c27e70195d7010b0805c8da113df41f793b4ac9'
  reverts_with: canUnstake failed
  says: with the relay removed (state 3) and its unstake time in the future, its owner's unstake reverts
  for:
  - notes
- id: unstake-after
  call: '0x21b004f88a71fa8184523f07c56636b960d03baa'
  fn: unstake(address)()
  args:
  - '0x78173916490bf82d6581794ef33b38678cac6878'
  from: '0x5c27e70195d7010b0805c8da113df41f793b4ac9'
  override:
    '0x21b004f88a71fa8184523f07c56636b960d03baa':
      stateDiff:
        '0x616b84b546ba52829d6faa2e64af52e1453eb16b5a97b922260685ced8207573': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x616b84b546ba52829d6faa2e64af52e1453eb16b5a97b922260685ced8207574': '0x0000000000000000000000035c27e70195d7010b0805c8da113df41f793b4ac9'
  is: []
  says: with the same record and an unstake time in the past, the owner's unstake succeeds
  for:
  - notes
- id: relay-eoa
  code: '0x78173916490bf82d6581794ef33b38678cac6878'
  is: empty
  says: the relay is a plain account at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x21b004f88a71fa8184523f07c56636b960d03baa'
  is: '10000000000000001'
  says: the hub holds 0.01 ETH and 1 wei
  for:
  - what
  - whose
- id: admin-slot
  storage: '0x21b004f88a71fa8184523f07c56636b960d03baa'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000030d6d705422eca53b402a38be78719ce7d2e3c2c'
  says: the EIP-1967 admin slot holds ProxyAdmin 0x30d6d705
  for:
  - action
- id: pa-impl
  call: '0x30d6d705422eca53b402a38be78719ce7d2e3c2c'
  fn: getProxyImplementation(address)(address)
  args:
  - '0x21b004f88a71fa8184523f07c56636b960d03baa'
  is: '0xe5737bad730fce4ef0a5de95a817f4df267c5d4a'
  says: the ProxyAdmin manages this hub
  for:
  - action
  - evidence-2
  - justification
- id: pa-upgrade
  selector: '0x30d6d705422eca53b402a38be78719ce7d2e3c2c'
  fn: upgrade(address,address)
  says: the ProxyAdmin has an upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: admin-owner
  call: '0x30d6d705422eca53b402a38be78719ce7d2e3c2c'
  fn: owner()(address)
  is: '0x5c27e70195d7010b0805c8da113df41f793b4ac9'
  says: the ProxyAdmin is owned by 0x5c27e701
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x5c27e70195d7010b0805c8da113df41f793b4ac9'
  is: empty
  says: the admin owner is a plain account
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x5c27e70195d7010b0805c8da113df41f793b4ac9'
  min: 76
  says: the admin owner has sent 76 transactions, so its key is in use
  for:
  - action
  - justification
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-21b004f8-r, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: GSN v1 relay hub proxy: the penalize functions recover relays'' own signed transactions, so a relay
    that moves to real code escapes the penalty and keeps its stake; it cannot escape without migrating (unstake
    delay). LOW (PQ-15): the live ProxyAdmin owner can upgrade. Bytecode, candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: penalize calls with test keys return Unstaked relay / Different signer / Different nonce; states 1-3 accepted; ProxyAdmin owner is a live EOA (76 txs)"
  claims: "18e2def0f795bb1783f66f42f160b4ea392fbd0b1d1b511be0f8184d5d1b47c1"
- who: "skylenet:T-01a2880a-6cd6-7002-ae2d-5d9f6d66c435, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: penalize functions recover relay-signed transactions with ecrecover (all gas, no ERC-1271); a relay with real code escapes the penalty, and the live ProxyAdmin owner can upgrade."
  claims: "a4a5bcf494080597301ef1066836bb0bf187017f96aab2ae7d56fcde729580be"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: penalty recovers the relay by ecrecover with all gas and no ERC-1271 (recover, no1271a/b); rn-*/il calls and states settle it; unstake-early/after show removal cannot escape at once"
  claims: "7cf9b561175da0185e95f4022c4110dd93a4291210152f24e640ba15a1334c71"
related: []
---

## What happens

Reports penalize a relay that signed two transactions with one nonce, or an illegal one. If its account takes real code, reports fail; a 7702 delegation still works. Neither amended rule helps: only the relay's own code could vouch, which the reporter cannot force; warming changes only the price.

## Evidence

- The [hub's code](https://etherscan.io/address/0xe5737bad730fce4ef0a5de95a817f4df267c5d4a#code) recovers both transactions of a report, refuses two different signers, and penalizes only a staked relay.
- Its [ProxyAdmin](https://etherscan.io/address/0x30d6d705422eca53b402a38be78719ce7d2e3c2c#readContract) can upgrade it and is owned by a plain account that also owns the staked relay.

## Reviewer notes

### Mechanism

The proxy runs implementation 0xe5737bad, a GSN v1 style relay hub. penalizeRepeatedNonce recovers the signers of two raw transactions with the ecrecover precompile (all remaining gas), reverts with Different signer when they differ and Different nonce when the nonces differ, then penalizes the signer. penalizeIllegalTransaction recovers the signer of one raw transaction that is not a legal relay call and penalizes it. The penalty (states) requires the relay's state to be 1, 2 or 3 (staked, registered, removed), else Unstaked relay. Calls at the block with keys that are not relays show the recovery path: the same key gives Unstaked relay, two keys Different signer, two nonces Different nonce. The reporter holds transactions the relay already signed and broadcast; under EIP-8151, once the relay's account has real code, both recoveries return no address and the penalty reverts with Unstaked relay, so the relay keeps its stake. A relay in state 3 (removed) stays penalizable until it unstakes, and unstake by its owner reverts while the relay's stored unstake time is in the future (unstake-early, unstake-after); relay 0x78173916's stored delay is one week. The hub is an EIP-1967 proxy; ProxyAdmin 0x30d6d705, owned by plain account 0x5c27e701 (76 transactions sent), has upgrade, so the penalty can be changed by an upgrade. 0x5c27e701 also owns relay 0x78173916, whose 0.01 ETH stake is what the hub holds besides 1 wei.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the relay taking its stake back at once without migrating: removed, it is in state 3, which the penalty still accepts (states), and its unstake reverts until its stored unstake time has passed.
- Ruled out: an ERC-1271 path for a relay with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a fixed gas amount: the precompile call passes all remaining gas.
- Ruled out: the relayed call's user signature: checked in the same call that relays; filed separately as a migration notice on this address.
- Ruled out: an unused implementation: the proxy has a registered relay with its stake (relay).
- Project left empty: no verified source or page names the team; the ProxyAdmin owner is 0x5c27e70195d7010b0805c8da113df41f793b4ac9.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed (#3520).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.

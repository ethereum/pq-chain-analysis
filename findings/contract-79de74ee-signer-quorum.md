---
id: contract-79de74ee-signer-quorum
format: 2
title: Bridge vault pays out on its three fixed peers' ECDSA keys
status: confirmed
severity: CRITICAL
justification: Three forged keys take what it holds; peers and code cannot change, and nothing shows the peers still sign.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the three peers sign out every pending withdrawal and empty the contract.
evidence_level: bytecode
checks:
- id: sel-withdraw
  selector: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  fn: withdraw(address,uint256,address,bytes32,uint8[],bytes32[],bytes32[],address)
  says: the runtime code has the withdraw selector, the function that pays out ETH and tokens
  for:
  - evidence-1
  - what
- id: peer-check
  bytecode: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  has: 6040016000205460ff161515600114
  says: a recovered address counts only when its entry in the peers mapping is 1
  for:
  - evidence-1
  - what
- id: peers-count
  storage: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the contract counts 3 peers, so the quorum peersCount - (peersCount - 1) / 3 is 3
  for:
  - evidence-1
  - what
- id: peer-1
  storage: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  slot: '0xa04592d2739cccd604c6e67e20e818776f7d8131ddc732f002e0f3335c68900b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x90684184 is marked as a peer
  for:
  - evidence-1
- id: peer-write
  bytecode: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  has: 600160a060020a03166000908152600160208190526040909120805460ff191682179055
  says: the code's one write to the peers mapping (slot 1), which sets an entry to 1 in the internal add used by addPeer and addPeers
  for:
  - evidence-2
- id: flag
  storage: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  slot: '0x8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the adding-disabled flag in slot 8 is set
  for:
  - evidence-2
- id: flag-write
  bytecode: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  has: 6008805460ff19166001179055
  says: the flag's only write sets it to 1 (selector 0xd486885a); nothing clears it
  for:
  - evidence-2
- id: addpeer-closed
  call: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  fn: addPeer(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x86709bddfd0104ddcfa19900521f4e708bdb1297'
  reverts: 'true'
  says: addPeer reverts even for the owner now that adding is disabled
  for:
  - evidence-2
  - justification
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  is: '149490000000000'
  says: the contract holds 0.00014949 ETH
  for:
  - evidence-3
  - what
- id: pay
  bytecode: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  has: 156108fc02
  says: withdraw sends ETH to the recipient with a 2,300-gas transfer
  for:
  - what
- id: addpeers-closed
  call: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  fn: addPeers(address[])(uint256)
  args:
  - - '0x000000000000000000000000000000000000dEaD'
  from: '0x86709bddfd0104ddcfa19900521f4e708bdb1297'
  reverts: 'true'
  says: addPeers reverts for the owner too
  for:
  - justification
  - action
- id: peer-2
  storage: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  slot: '0x0897a84c938316b2c6085b4b33fba7b75e13805b022a0ecf1e1a805b6286023e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x50ceea59 is marked as a peer
  for:
  - evidence-1
- id: peer-3
  storage: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  slot: '0x5d5352269c9f980c6ca2ed41ac31d9191841f836bc9dd226be46158f07701510'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x20643117 is marked as a peer
  for:
  - evidence-1
- id: peer-1-code
  code: '0x90684184ed68387bb12a449653b549dd57ac0bf1'
  is: empty
  says: the peer 0x90684184 has no code
  for:
  - notes
- id: peer-1-nonce
  nonce: '0x90684184ed68387bb12a449653b549dd57ac0bf1'
  is: 0
  says: the peer 0x90684184 has never sent a transaction; its key only signs
  for:
  - notes
- id: peer-2-code
  code: '0x50ceea59bf1aa1decbcb81e8f383cc17859bd617'
  is: empty
  says: the peer 0x50ceea59 has no code
  for:
  - notes
- id: peer-2-nonce
  nonce: '0x50ceea59bf1aa1decbcb81e8f383cc17859bd617'
  is: 0
  says: the peer 0x50ceea59 has never sent a transaction; its key only signs
  for:
  - notes
- id: peer-3-code
  code: '0x206431172b043e48e62955430743e7f6bb3e6c4e'
  is: empty
  says: the peer 0x20643117 has no code
  for:
  - notes
- id: peer-3-nonce
  nonce: '0x206431172b043e48e62955430743e7f6bb3e6c4e'
  is: 0
  says: the peer 0x20643117 has never sent a transaction; its key only signs
  for:
  - notes
- id: live
  call: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  data: '0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000c9fbc1d4cb27b520e94769188b8d49cc19ccee5abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000005b7e7e3a279bcfe6ed218f174777700ac076d36e0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000003432caca0ac4d5cd711b5cb6854b1557d656eac8b084d0f6092b9cd995543689c427d80c69979c6cb67957a58b257f2461e41b4543ffbb39483c5aa25282db801c97b110797b2413576004ebb1bbffacd1ccf3755d33ceeae30249b86a602833b000000000000000000000000000000000000000000000000000000000000000325401535829c46765f53102a69c125a85105c47e8713c66af137ef0b472961481ac9457fca66ff60bfd430646c07e575f5103a80444bf8e772d83f35ea94c1c07f142cadd92b8d292f38703b1a4d1fa12f62357d8e04c7f9a1d06712c1dc9eb4'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  override:
    '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03':
      stateDiff:
        '0x8106c013befa7fc094acd463dd9d8a22877f32b8c5dd316d5f3add4cdc32907b': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xcce53676fa63a2bae457cd7275a6d9dcab66e5d3e8f497d46839f64f5f53527c': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xdad1829e1879dc5c352d0ace0ad0d38f50682aa23ae54fe6c93f1d1638d10e4c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a withdrawal of 1e12 wei through the relay 0x5b7e7e3a, signed by three test keys, passes when the peers mapping marks them
  for:
  - what
  - notes
- id: deployed
  call: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  data: '0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000c9fbc1d4cb27b520e94769188b8d49cc19ccee5abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000005b7e7e3a279bcfe6ed218f174777700ac076d36e0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000003432caca0ac4d5cd711b5cb6854b1557d656eac8b084d0f6092b9cd995543689c427d80c69979c6cb67957a58b257f2461e41b4543ffbb39483c5aa25282db801c97b110797b2413576004ebb1bbffacd1ccf3755d33ceeae30249b86a602833b000000000000000000000000000000000000000000000000000000000000000325401535829c46765f53102a69c125a85105c47e8713c66af137ef0b472961481ac9457fca66ff60bfd430646c07e575f5103a80444bf8e772d83f35ea94c1c07f142cadd92b8d292f38703b1a4d1fa12f62357d8e04c7f9a1d06712c1dc9eb4'
  from: '0x1111111111111111111111111111111111111111'
  reverts: 'true'
  says: the same withdrawal reverts with the deployed peers
  for:
  - what
  - notes
- id: deposit
  tx: '0x50406ff2b963d5b1e2b0f060b7fecedcbcfd9faf874180f8a181aac42d0e72fa'
  to: '0xffd699f5c7194256f0483ca3b9e693f61ecc7d1b'
  ok: 'true'
  says: ETH reached the contract from a user's relay
  for:
  - whose
  - notes
- id: disable-tx
  tx: '0x17a20e783e05abeedfb93942a7ac26c048a3a053c14ae9a6ea9a952f2bb1ebe3'
  to: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  ok: 'true'
  says: the owner disabled adding peers in 2018
  for:
  - evidence-2
- id: owner
  storage: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  slot: '0x0'
  is: '0x00000000000000000000000086709bddfd0104ddcfa19900521f4e708bdb1297'
  says: the owner in slot 0, which may only add tokens now
  for:
  - notes
- id: owner-code
  code: '0x86709bddfd0104ddcfa19900521f4e708bdb1297'
  is: empty
  says: the owner is a plain account
  for:
  - notes
- id: impl-slot
  storage: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - justification
  - action
- id: admin-slot
  storage: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is zero
  for:
  - justification
  - action
- id: noupgrade
  selector: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
  for:
  - justification
  - action
- id: noupgrade2
  selector: '0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall selector
  for:
  - justification
  - action
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa7a-cd07-71d6-b57b-3b3222bc13d2, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: three fixed peers, quorum 3, adding disabled and no proxy; a test-key withdrawal passes when their slots are set; 0.00014949 ETH held."
  claims: "e6abbcc86fdf3909f5c0d4a71f28a97a5027b8a3f4058ae6e7864a8e76f6a6cd"
related:
- contract-79de74ee-fixed-peers
---

## What happens

This bridge pays out ETH and tokens when all three of its peers sign the withdrawal with ECDSA. Nobody can add or remove a peer. A quantum attacker who derives the three keys can take what the contract holds.

## Evidence

- [withdraw](https://etherscan.io/address/0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03#code) recovers each signature with ecrecover and counts only peers; three are marked, so all three must sign.
- The owner switched [adding peers](https://etherscan.io/tx/0x17a20e783e05abeedfb93942a7ac26c048a3a053c14ae9a6ea9a952f2bb1ebe3) off for good: addPeer and addPeers now revert even for the owner.
- It holds [0.00014949 ETH](https://etherscan.io/address/0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03) at the block.

## Reviewer notes

### Mechanism

withdraw(token, amount, to, txHash, v[], r[], s[], from) (selector 0xeea29e3e) requires the adding-disabled flag, an unspent txHash and a yes from the registry in slot 6 to isWhiteListed(from, to), which refuses a registered relay any payee outside that relay's list and passes a from that is not registered. It hashes the prefixed packed (token, amount, to, txHash, from), recovers each signature with ecrecover and counts a recovered address once, only when peers[address] (slot 1) is 1; it needs peersCount - (peersCount - 1) / 3 of them, here 3 of 3. It then marks txHash spent and pays to: ETH with a 2,300-gas transfer, tokens with transfer. Peers are marked only by the internal add behind addPeer and addPeers, which revert once the owner calls the disable function (selector 0xd486885a); the flag has no other writer, and no function unmarks a peer. There is no proxy and no owner path that moves ETH. Users deposit to their own relay contract, an operator account sweeps relays into this contract, and withdraw does not check msg.sender: a registered relay can pay only recipients on its own list, while an unregistered sender address is free, so a forger sends from a fresh account and names itself. The bridge's users lose what it holds; the peers lose nothing. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check, users leave only on these signatures, and nothing shows that the peers still sign.

### Checks

- eth_getCode at block 26,700,000: 3,613 bytes
- EIP-1967 implementation and admin slots zero; no upgradeTo or upgradeToAndCall selector; not a proxy
- owner() and admin() at block 26,700,000: no answer; owner slot 0 is 0x86709bdd, a plain account
- Sourcify and Routescan for 0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03: not verified
- value at block 26,700,000: 0.00014949 ETH + 0 priced tokens = $0
- Peers 0x90684184, 0x50ceea59 and 0x20643117 are marked; their accounts have no code and nonce 0; quorum 3
- Ruled out: a way to pass the check without the keys: each signature is compared with a stored peer; no ERC-1271.
- Live: a withdrawal of 1e12 wei signed by three test keys passes when the peers mapping marks them, and reverts with the deployed peers.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading; checks re-run at block 26,700,000.

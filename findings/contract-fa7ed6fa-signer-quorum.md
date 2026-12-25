---
id: contract-fa7ed6fa-signer-quorum
format: 2
title: Old bridge pays ETH on three fixed peers' forgeable ECDSA signatures
status: confirmed
severity: CRITICAL
justification: Three forged keys empty the bridge; nobody can change its code or its peers, and nothing shows they still sign.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 94
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the peers pay out what is left; the contract itself cannot be fixed.
evidence_level: bytecode
checks:
- id: sel-withdraw
  selector: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  fn: withdraw(address,uint256,address,bytes32,uint8[],bytes32[],bytes32[],address)
  says: the runtime code has the withdraw selector, the function that pays out ETH and tokens
  for:
  - what
  - evidence-1
- id: peer-check
  bytecode: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  has: 6040016000205460ff161515600114
  says: a recovered address counts only when its entry in the peers mapping is 1
  for:
  - what
  - evidence-1
  - justification
  - action
- id: peers-count
  storage: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the contract counts 3 peers, so the quorum peersCount - (peersCount - 1) / 3 is 3
  for:
  - what
  - evidence-1
  - justification
- id: peer-1
  storage: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  slot: '0xa04592d2739cccd604c6e67e20e818776f7d8131ddc732f002e0f3335c68900b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x90684184 is marked as a peer
  for:
  - what
- id: peer-2
  storage: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  slot: '0x0897a84c938316b2c6085b4b33fba7b75e13805b022a0ecf1e1a805b6286023e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x50ceea59 is marked as a peer
  for:
  - what
- id: peer-3
  storage: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  slot: '0x5d5352269c9f980c6ca2ed41ac31d9191841f836bc9dd226be46158f07701510'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x20643117 is marked as a peer
  for:
  - what
- id: peer-write
  bytecode: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  has: 600160a060020a03166000908152600160208190526040909120805460ff191682179055
  says: the code's one write to the peers mapping (slot 1), which sets an entry to 1 in the internal add used by addPeer
  for:
  - evidence-3
  - justification
- id: flag
  storage: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  slot: '0x8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the adding-disabled flag in slot 8 is set
  for:
  - evidence-3
  - justification
- id: flag-write
  bytecode: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  has: 6008805460ff19166001179055
  says: the flag's only write sets it to 1 (selector 0xd486885a); nothing clears it
  for:
  - evidence-3
- id: addpeer-closed
  call: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  fn: addPeer(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x86709bddfd0104ddcfa19900521f4e708bdb1297'
  reverts: 'true'
  says: addPeer reverts even for the owner now that adding is disabled
  for:
  - evidence-3
  - justification
- id: addpeers-closed
  call: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  fn: addPeers(address[])(uint256)
  args:
  - - '0x000000000000000000000000000000000000dEaD'
  from: '0x86709bddfd0104ddcfa19900521f4e708bdb1297'
  reverts: 'true'
  says: addPeers reverts for the owner too
  for:
  - notes
- id: owner
  storage: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  slot: '0x0'
  is: '0x00000000000000000000000086709bddfd0104ddcfa19900521f4e708bdb1297'
  says: the owner in slot 0, which may only add tokens now
  for:
  - notes
- id: live
  call: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  data: '0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000c9fbc1d4cb27b520e94769188b8d49cc19ccee5abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000003210fc02219c901d85e637f421153a8c1d1b4c5d0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000394e0e31ca464d6de84d4e0063ab0bfd9202d736264e1636d448792cba141f485f65d0655c831b09a7e559d3bb5aa1e1a6ec33af351c9efbbaffdf73e6717ade07e21cbff83a4ee74105fb245183c9349017c1408a3891bc865b06540662d290900000000000000000000000000000000000000000000000000000000000000036b14ba9a1bb4be77cc37f5966f27ded31c982c768d324522eb0eb2917025c9c3598ce5b8e959d2902bb49a9cf4211bacd3df4bfac63bfc61baf63ad1a69579c57c536c662313d660d253b23d3124747bf8e2e1d0faa5d2e830cf65989a0967e5'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  override:
    '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3':
      stateDiff:
        '0x8106c013befa7fc094acd463dd9d8a22877f32b8c5dd316d5f3add4cdc32907b': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xcce53676fa63a2bae457cd7275a6d9dcab66e5d3e8f497d46839f64f5f53527c': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xdad1829e1879dc5c352d0ace0ad0d38f50682aa23ae54fe6c93f1d1638d10e4c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a withdrawal of 1e12 wei signed by three test keys passes when the peers mapping marks them
  for:
  - what
  - evidence-1
- id: deployed
  call: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  data: '0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000c9fbc1d4cb27b520e94769188b8d49cc19ccee5abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000003210fc02219c901d85e637f421153a8c1d1b4c5d0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000394e0e31ca464d6de84d4e0063ab0bfd9202d736264e1636d448792cba141f485f65d0655c831b09a7e559d3bb5aa1e1a6ec33af351c9efbbaffdf73e6717ade07e21cbff83a4ee74105fb245183c9349017c1408a3891bc865b06540662d290900000000000000000000000000000000000000000000000000000000000000036b14ba9a1bb4be77cc37f5966f27ded31c982c768d324522eb0eb2917025c9c3598ce5b8e959d2902bb49a9cf4211bacd3df4bfac63bfc61baf63ad1a69579c57c536c662313d660d253b23d3124747bf8e2e1d0faa5d2e830cf65989a0967e5'
  from: '0x1111111111111111111111111111111111111111'
  reverts: 'true'
  says: the same withdrawal reverts with the deployed peers
  for:
  - evidence-1
- id: paid
  tx: '0xe912feddecd84799fb550cf61937dce0859b838bebedfb7604c4dd8cd9bd909f'
  to: '0x3210fc02219c901d85e637f421153a8c1d1b4c5d'
  ok: 'true'
  says: a withdrawal signed by the peers paid out in 2018
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  is: '60259199000000000'
  says: the contract holds 0.06 ETH
  for:
  - what
- id: no1271
  bytecode: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  has: 1626ba7e
  absent: 'true'
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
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
- id: prefix
  bytecode: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the withdrawal hash carries the Ethereum Signed Message prefix
  for:
  - notes
- id: pay
  bytecode: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  has: 156108fc02
  says: withdraw sends ETH to the recipient with a 2,300-gas transfer
  for:
  - notes
- id: deposit
  tx: '0x270071a5528ed376ceaec6284b99a28ab89d75b77a61830fc0c13b1704703211'
  to: '0x719a54154e5a9cae5a6038b8b1e02623ebcd7273'
  ok: 'true'
  says: a deposit reached the contract from a user's relay
  for:
  - whose
  - notes
- id: direct
  tx: '0xd60993144065eaf74177176560cdcb5c8e418bb3f9700590b1a4a7dca2776e62'
  to: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  ok: 'true'
  says: 0x0c9fbc1d sent 0.05 ETH straight to the contract, not through a relay
  for:
  - whose
  - notes
- id: direct-2
  tx: '0x7f6cea5cc85a132c1a5d1baab67ff441316ce4caac9316e17fd9f4f747002044'
  to: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  ok: 'true'
  says: 0x0c9fbc1d sent another 0.01 ETH straight to the contract
  for:
  - whose
  - notes
- id: owner-funded
  tx: '0xcb625ee4ff4de2c461b894e13c29f251a4aaa722f562d91457a37ce704318a7a'
  to: '0x86709bddfd0104ddcfa19900521f4e708bdb1297'
  ok: 'true'
  says: 0x0c9fbc1d funded the owner's account before the owner deployed this contract
  for:
  - whose
  - notes
- id: owner-nonce
  nonce: '0x86709bddfd0104ddcfa19900521f4e708bdb1297'
  is: 162
  says: the owner's nonce is 162
  for:
  - notes
- id: owner-code
  code: '0x86709bddfd0104ddcfa19900521f4e708bdb1297'
  is: empty
  says: the owner is a plain account
  for:
  - notes
- id: disable-tx
  tx: '0x754313221a6a2ef04191f60b1279b782efbd6f2aa5fea9936527e836544d7175'
  to: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  ok: 'true'
  says: the owner disabled adding peers
  for:
  - evidence-3
- id: impl-slot
  storage: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - justification
  - action
- id: admin-slot
  storage: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is zero
  for:
  - justification
  - action
- id: noupgrade
  selector: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
  for:
  - justification
  - action
- id: noupgrade2
  selector: '0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: three fixed peers, quorum 3, adding disabled, no proxy; test-key withdrawal passes with slots set; 0.06 ETH held; whose mixed."
  claims: "1c78258d1bb5d6d89a5c15cdd6337eec8d51eca398a5a4d02b01830554df1ff6"
related:
- contract-fa7ed6fa-fixed-peers
---

## What happens

This bridge from 2018 pays out ETH and tokens when all three of its peers sign the withdrawal with ECDSA. A quantum attacker who derives the three keys can withdraw what it holds, 0.06 ETH at the block. No function changes the peers any more.

## Evidence

- [The code](https://etherscan.io/address/0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3#code) recovers each signature with ecrecover and counts only peers; with three peers, all three must sign.
- [A withdrawal](https://etherscan.io/tx/0xe912feddecd84799fb550cf61937dce0859b838bebedfb7604c4dd8cd9bd909f) signed by the peers paid out in 2018.
- The owner [switched off](https://etherscan.io/address/0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3) adding peers, and nothing in the code removes one.

## Reviewer notes

### Mechanism

Unverified. withdraw (0xeea29e3e) requires the adding-disabled flag and an unspent id, recovers each signature over (token, amount, to, id, from) and needs peersCount - (peersCount - 1) / 3 of them, three. It then pays. The caller is not checked; a registered relay can pay only the recipients on its own list, and an unregistered sender address is free, so a forger sends from a fresh account and names itself. The contract isn't a proxy and the owner can only add tokens. At the block it holds 0.06 ETH and no priced token. Whose: mixed. 0.06 ETH, nearly all that is left, was sent straight to the contract by 0x0c9fbc1d, which funded the owner and deployed other contracts with this withdraw function, so that part is the operator's; the rest came through relays as user deposits. The three peers have no code and nonce 0. Users lose what the bridge holds; the peers lose nothing. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check, users leave only on these signatures, and nothing shows that the signers still sign.

### Checks

- eth_getCode at block 26,700,000: 3,660 bytes
- EIP-1967 implementation and admin slots zero; no upgradeTo or upgradeToAndCall selector; not a proxy
- owner() and admin() at block 26,700,000: no answer; owner slot 0 is 0x86709bdd, a plain account with nonce 162
- Sourcify and Etherscan for 0xfa7ed6fa2982e2200aec830ed389a003ff12f2a3: not verified
- value at block 26,700,000: 0.06 ETH + 0 priced tokens = $94
- Whose: mixed. 0.06 ETH was sent straight by 0x0c9fbc1d, which funded the owner; the rest came through relays as user deposits
- Three marked peers, no code, nonce 0; quorum 3; no ERC-1271
- Live: a withdrawal of 1e12 wei signed by three test keys passes when the peers mapping marks them, and reverts with the deployed peers.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading; checks re-run at block 26,700,000.

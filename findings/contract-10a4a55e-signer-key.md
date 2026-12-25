---
id: contract-10a4a55e-signer-key
format: 2
title: Bridge pays out on its one fixed peer's ECDSA key
status: confirmed
severity: CRITICAL
justification: One forged key takes whatever it holds; nothing can change the peer or the code, and nothing shows the peer still signs.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the peer sign out any pending withdrawal, and tell users not to deposit here.
evidence_level: bytecode
checks:
- id: sel-withdraw
  selector: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  fn: withdraw(address,uint256,address,bytes32,uint8[],bytes32[],bytes32[],address)
  says: the runtime code has the withdraw selector, the function that pays out ETH and tokens
  for:
  - evidence-1
  - what
- id: peer-check
  bytecode: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  has: 6040016000205460ff161515600114
  says: a recovered address counts only when its entry in the peers mapping is 1
  for:
  - evidence-1
  - what
- id: peers-count
  storage: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the contract counts 1 peer
  for:
  - evidence-1
  - what
- id: peer-1
  storage: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  slot: '0xc3d1ccaefbc6ee8a7f7b9cd014176c1ed3e29bfadb6d404b237e16a528fecb23'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x7432fc60 is marked as a peer
  for:
  - evidence-1
- id: peer-write
  bytecode: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  has: 600160a060020a03166000908152600160208190526040909120805460ff191682179055
  says: the code's one write to the peers mapping (slot 1), which sets an entry to 1 in the internal add used by addPeer
  for:
  - evidence-2
- id: flag
  storage: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  slot: '0x8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the adding-disabled flag in slot 8 is set
  for:
  - evidence-2
  - justification
  - action
- id: flag-write
  bytecode: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  has: 6008805460ff19166001179055
  says: the flag's only write sets it to 1 (selector 0xd486885a); nothing clears it
  for:
  - evidence-2
- id: addpeer-closed
  call: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  fn: addPeer(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xdcf58f54bf2393d7d55f4e309bc77803a5255622'
  reverts: 'true'
  says: addPeer reverts even for the owner now that adding is disabled
  for:
  - evidence-2
  - justification
  - action
- id: peer-1-code
  code: '0x7432fc601d81362f9924ded6d4a670bcd25970d0'
  is: empty
  says: the peer 0x7432fc60 has no code
  for:
  - evidence-3
  - notes
- id: peer-1-nonce
  nonce: '0x7432fc601d81362f9924ded6d4a670bcd25970d0'
  is: 0
  says: the peer 0x7432fc60 has never sent a transaction; its key only signs
  for:
  - evidence-3
  - notes
- id: owner
  storage: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  slot: '0x0'
  is: '0x000000000000000000000000dcf58f54bf2393d7d55f4e309bc77803a5255622'
  says: the owner in slot 0, which may only add tokens now
  for:
  - notes
- id: owner-code
  code: '0xdcf58f54bf2393d7d55f4e309bc77803a5255622'
  is: empty
  says: the owner is a plain account
  for:
  - notes
- id: prefix
  bytecode: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the withdrawal hash carries the Ethereum Signed Message prefix
  for:
  - notes
- id: pay
  bytecode: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  has: 156108fc02
  says: withdraw sends ETH to the recipient with a 2,300-gas transfer
  for:
  - notes
- id: no1271
  bytecode: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  has: 1626ba7e
  absent: 'true'
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: live
  call: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  data: '0xeea29e3e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000575c3f6cc03ba038cf4dfbf5cdd9c716e0c03b3aabababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000ffef454230bd8ae8d13060d02729047fc68db62a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000192f7b1a75ac87e03e30f0864ec0e1e0b30ccd0848fbdc47cb9d134ca3c9c3c3b000000000000000000000000000000000000000000000000000000000000000120fb3e2ac56ae272367e389e7245626eaff250107bf31cc632b56f83a6d8fcf2'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  override:
    '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f':
      stateDiff:
        '0x8106c013befa7fc094acd463dd9d8a22877f32b8c5dd316d5f3add4cdc32907b': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a withdrawal of 0 wei, signed by a test key, passes when the peers mapping marks it
  for:
  - what
  - notes
- id: deployed
  call: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  data: '0xeea29e3e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000575c3f6cc03ba038cf4dfbf5cdd9c716e0c03b3aabababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000ffef454230bd8ae8d13060d02729047fc68db62a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000192f7b1a75ac87e03e30f0864ec0e1e0b30ccd0848fbdc47cb9d134ca3c9c3c3b000000000000000000000000000000000000000000000000000000000000000120fb3e2ac56ae272367e389e7245626eaff250107bf31cc632b56f83a6d8fcf2'
  from: '0x1111111111111111111111111111111111111111'
  reverts: 'true'
  says: the same withdrawal reverts with the deployed peers
  for:
  - what
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  is: '0'
  says: the contract holds no ETH
  for:
  - evidence-3
  - what
- id: disable-tx
  tx: '0xbaaa048aab98c0a08cdefe95f161803be2483dc9c1faa1627d024b868bec9526'
  to: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  ok: 'true'
  says: the owner disabled adding peers in 2018
  for:
  - evidence-2
- id: addpeer-tx
  tx: '0xa0be96bcb040dc9f094542f7a17b1f4b1d0d143fe13bee64e067535a395c8520'
  to: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  ok: 'true'
  says: the owner added the one peer in 2018
  for:
  - notes
- id: impl-slot
  storage: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so the contract is not a proxy
  for:
  - justification
  - action
- id: admin-slot
  storage: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is zero
  for:
  - justification
  - action
- id: noupgrade
  selector: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
  for:
  - justification
  - action
- id: noupgrade2
  selector: '0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f'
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one fixed peer, adding disabled, no proxy; a test-key withdrawal passes when its slot is set; no ETH held; peer no code and nonce 0."
  claims: "360331cf93bf86f86bcf009153d23db8275ebc8b3ef6000b20ba4222d68dd808"
related:
- contract-10a4a55e-fixed-peers
---

## What happens

This bridge pays out ETH and tokens when its one peer has signed the withdrawal with ECDSA. Nobody can add or remove a peer. A quantum attacker who derives that key can take whatever the contract receives. It holds no ETH at the block.

## Evidence

- [withdraw](https://etherscan.io/address/0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f#code) recovers each signature with ecrecover and counts only peers; one peer is marked, so it must sign.
- The owner switched [adding peers](https://etherscan.io/tx/0xbaaa048aab98c0a08cdefe95f161803be2483dc9c1faa1627d024b868bec9526) off for good: addPeer now reverts even for the owner.
- The [peer](https://etherscan.io/address/0x7432fc601d81362f9924ded6d4a670bcd25970d0) has no code and has never sent a transaction; the contract holds no ETH.

## Reviewer notes

### Mechanism

withdraw(token, amount, to, txHash, v[], r[], s[], from) (selector 0xeea29e3e) requires the adding-disabled flag, an unspent txHash and a yes from the registry in slot 6 to isWhiteListed(from, to), which answered yes for every pair tried at the block. It hashes the prefixed packed (token, amount, to, txHash, from), recovers each signature with ecrecover and counts a recovered address once, only when peers[address] (slot 1) is 1; it needs peersCount - (peersCount - 1) / 3 of them, here 1. It then marks txHash spent and pays to: ETH with a 2,300-gas transfer, tokens with transfer. Peers are marked only by the internal add behind addPeer, which reverts once the owner calls the disable function (selector 0xd486885a); the flag has no other writer, and no function unmarks a peer. There is no proxy and no owner path that moves ETH. In this family users deposit to their own relay contract, an operator sweeps relays into a master, and a user's relay sends withdraw with the peers' signatures; withdraw does not check msg.sender, so a forger sends from a fresh account and names itself. The peer 0x7432fc60 has no code and nonce 0; the owner in slot 0 is a plain account. The bridge's users lose what it holds; the peer loses nothing. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check, users leave only on this signature, and nothing shows that the peer still signs.

### Checks

- eth_getCode at block 26,700,000: 3,431 bytes
- EIP-1967 implementation and admin slots zero; no upgradeTo or upgradeToAndCall selector; not a proxy
- owner() and admin() at block 26,700,000: no answer; owner slot 0 is 0xdcf58f54, a plain account
- Sourcify and Routescan for 0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Peer 0x7432fc60 has no code and nonce 0; quorum 1; the registry answered yes for every pair tried
- Ruled out: a way to pass the check without the key: each signature is compared with the stored peer; no ERC-1271.
- Live: a withdrawal of 1e12 wei signed by a test key passes when the peers mapping marks it, and reverts with the deployed peer.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading; checks re-run at block 26,700,000.

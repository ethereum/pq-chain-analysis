---
id: contract-79de74ee-fixed-peers
format: 2
title: Bridge withdrawals lock for good if one of its fixed peers takes real code
status: confirmed
severity: CRITICAL
justification: Works until a peer's account takes real code; no function replaces a peer, and users can't make a peer vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03#code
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
action: Have the peers sign out every pending withdrawal and empty the contract before any peer's account takes real code; EIP-7702 is safe.
evidence_level: bytecode
checks:
- id: sel-withdraw
  selector: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  fn: withdraw(address,uint256,address,bytes32,uint8[],bytes32[],bytes32[],address)
  says: the runtime code has the withdraw selector, the function that pays out ETH and tokens
  for:
  - what
  - evidence-1
- id: peer-check
  bytecode: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  has: 6040016000205460ff161515600114
  says: a recovered address counts only when its entry in the peers mapping is 1
  for:
  - what
  - evidence-1
- id: peers-count
  storage: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  slot: "0x2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: the contract counts 3 peers, so the quorum peersCount - (peersCount - 1) / 3 is 3
  for:
  - what
  - evidence-1
- id: peer-1
  storage: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  slot: "0xa04592d2739cccd604c6e67e20e818776f7d8131ddc732f002e0f3335c68900b"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: 0x90684184 is marked as a peer
  for:
  - evidence-1
  - evidence-3
- id: peer-1-code
  code: "0x90684184ed68387bb12a449653b549dd57ac0bf1"
  is: empty
  says: the peer 0x90684184 has no code
  for:
  - evidence-3
- id: peer-1-nonce
  nonce: "0x90684184ed68387bb12a449653b549dd57ac0bf1"
  is: 0
  says: the peer 0x90684184 has never sent a transaction; its key only signs
  for:
  - evidence-3
- id: peer-2
  storage: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  slot: "0x0897a84c938316b2c6085b4b33fba7b75e13805b022a0ecf1e1a805b6286023e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: 0x50ceea59 is marked as a peer
  for:
  - evidence-1
  - evidence-3
- id: peer-2-code
  code: "0x50ceea59bf1aa1decbcb81e8f383cc17859bd617"
  is: empty
  says: the peer 0x50ceea59 has no code
  for:
  - evidence-3
- id: peer-2-nonce
  nonce: "0x50ceea59bf1aa1decbcb81e8f383cc17859bd617"
  is: 0
  says: the peer 0x50ceea59 has never sent a transaction; its key only signs
  for:
  - evidence-3
- id: peer-3
  storage: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  slot: "0x5d5352269c9f980c6ca2ed41ac31d9191841f836bc9dd226be46158f07701510"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: 0x20643117 is marked as a peer
  for:
  - evidence-1
  - evidence-3
- id: peer-3-code
  code: "0x206431172b043e48e62955430743e7f6bb3e6c4e"
  is: empty
  says: the peer 0x20643117 has no code
  for:
  - evidence-3
- id: peer-3-nonce
  nonce: "0x206431172b043e48e62955430743e7f6bb3e6c4e"
  is: 0
  says: the peer 0x20643117 has never sent a transaction; its key only signs
  for:
  - evidence-3
- id: peer-write
  bytecode: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  has: 600160a060020a03166000908152600160208190526040909120805460ff191682179055
  says: the code's one write to the peers mapping (slot 1), which sets an entry to 1 in the internal add used by addPeer and addPeers
  for:
  - what
  - justification
  - evidence-2
- id: flag
  storage: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  slot: "0x8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the adding-disabled flag in slot 8 is set
  for:
  - what
  - evidence-2
- id: flag-write
  bytecode: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  has: 6008805460ff19166001179055
  says: the flag's only write sets it to 1 (disableAdding, 0xd486885a); nothing clears it
  for:
  - what
  - justification
  - evidence-2
- id: addpeer-closed
  call: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  fn: addPeer(address)(uint256)
  args:
  - "0x000000000000000000000000000000000000dEaD"
  from: "0x86709bddfd0104ddcfa19900521f4e708bdb1297"
  reverts: true
  says: addPeer reverts even for the owner now that adding is disabled
  for:
  - what
  - justification
  - evidence-2
- id: addpeers-closed
  call: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  fn: addPeers(address[])(uint256)
  args:
  - ["0x000000000000000000000000000000000000dEaD"]
  from: "0x86709bddfd0104ddcfa19900521f4e708bdb1297"
  reverts: true
  says: addPeers reverts for the owner too
  for:
  - what
  - evidence-2
- id: owner
  storage: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  slot: "0x0"
  is: "0x00000000000000000000000086709bddfd0104ddcfa19900521f4e708bdb1297"
  says: the owner in slot 0, which may only add tokens now
  for:
  - notes
- id: prefix
  bytecode: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the withdrawal hash carries the Ethereum Signed Message prefix
  for:
  - notes
- id: pay
  bytecode: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  has: 156108fc02
  says: withdraw sends ETH to the recipient with a 2,300-gas transfer
  for:
  - notes
- id: no1271
  bytecode: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: live
  call: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000c9fbc1d4cb27b520e94769188b8d49cc19ccee5abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000005b7e7e3a279bcfe6ed218f174777700ac076d36e0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000003432caca0ac4d5cd711b5cb6854b1557d656eac8b084d0f6092b9cd995543689c427d80c69979c6cb67957a58b257f2461e41b4543ffbb39483c5aa25282db801c97b110797b2413576004ebb1bbffacd1ccf3755d33ceeae30249b86a602833b000000000000000000000000000000000000000000000000000000000000000325401535829c46765f53102a69c125a85105c47e8713c66af137ef0b472961481ac9457fca66ff60bfd430646c07e575f5103a80444bf8e772d83f35ea94c1c07f142cadd92b8d292f38703b1a4d1fa12f62357d8e04c7f9a1d06712c1dc9eb4"
  from: "0x1111111111111111111111111111111111111111"
  is: 0x
  override:
    "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03":
      stateDiff:
        "0x8106c013befa7fc094acd463dd9d8a22877f32b8c5dd316d5f3add4cdc32907b": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xcce53676fa63a2bae457cd7275a6d9dcab66e5d3e8f497d46839f64f5f53527c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xdad1829e1879dc5c352d0ace0ad0d38f50682aa23ae54fe6c93f1d1638d10e4c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a withdrawal of 1e12 wei through the relay 0x5b7e7e3a, signed by three test keys, passes when the peers mapping marks them
  for:
  - what
  - notes
- id: deployed
  call: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000c9fbc1d4cb27b520e94769188b8d49cc19ccee5abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000005b7e7e3a279bcfe6ed218f174777700ac076d36e0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000003432caca0ac4d5cd711b5cb6854b1557d656eac8b084d0f6092b9cd995543689c427d80c69979c6cb67957a58b257f2461e41b4543ffbb39483c5aa25282db801c97b110797b2413576004ebb1bbffacd1ccf3755d33ceeae30249b86a602833b000000000000000000000000000000000000000000000000000000000000000325401535829c46765f53102a69c125a85105c47e8713c66af137ef0b472961481ac9457fca66ff60bfd430646c07e575f5103a80444bf8e772d83f35ea94c1c07f142cadd92b8d292f38703b1a4d1fa12f62357d8e04c7f9a1d06712c1dc9eb4"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: the same withdrawal reverts with the deployed peers
  for:
  - what
  - notes
- id: paid
  tx: "0x8dde3ea8f129b74af4ddd60c203c8a26461057cf8e067048bbe6d4527e09fc48"
  to: "0x5b7e7e3a279bcfe6ed218f174777700ac076d36e"
  ok: true
  says: a withdrawal signed by the peers, sent through a user's relay, paid out in 2018
  for:
  - what
  - notes
- id: deposit
  tx: "0x50406ff2b963d5b1e2b0f060b7fecedcbcfd9faf874180f8a181aac42d0e72fa"
  to: "0xffd699f5c7194256f0483ca3b9e693f61ecc7d1b"
  ok: true
  says: ETH reached the contract from a user's relay
  for:
  - whose
  - notes
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  is: "149490000000000"
  says: the contract holds 0.00014949 ETH
  for:
  - evidence-3
- id: addpeers-tx
  tx: "0x45beb7baace05d1f1fbe4abae2669f6b9d70a6f890134f29570c6467cd3ace88"
  to: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  ok: true
  says: the owner added the three peers in 2018
  for:
  - notes
- id: disable-tx
  tx: "0x17a20e783e05abeedfb93942a7ac26c048a3a053c14ae9a6ea9a952f2bb1ebe3"
  to: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  ok: true
  says: the owner disabled adding peers in 2018
  for:
  - evidence-2
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
sources:
- who: "skylenet:T-01a2a0b8-243a-77bf-84f6-05f764c8126d, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The registry's code compares `to` with the relay's own list and returns true when `from` has none, as now written; peers, flag and quorum hold at the block."
  claims: "1a162cc4e612537fb7850ab5e869997b57a0d96fa0f4f1ea2518cbc6a96b5423"
- who: "siriusthemaster:reader-5393, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at the card block: fixed signer/peers with no update, rescue, or exit path; others lose funds or have them locked, so CRITICAL under R3/R4 (the owner, 2026-12-25)."
  claims: "b02ca726069329959b24e361051cfab923be6b3a5c27ab9434dd64cc2de99751"
related: []
---

## What happens

This bridge pays out ETH and tokens only when all three of its peers sign the withdrawal, and users submit those signatures. Adding peers is switched off and nothing removes one, so if a peer's account takes real code, every withdrawal fails and what the contract holds stays locked.

## Evidence

- [withdraw](https://etherscan.io/address/0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03#code) recovers each signature with ecrecover and counts only addresses marked as peers; three are marked, and the quorum is three.
- The owner switched [adding peers](https://etherscan.io/tx/0x17a20e783e05abeedfb93942a7ac26c048a3a053c14ae9a6ea9a952f2bb1ebe3) off for good: addPeer and addPeers, the only functions that mark a peer, now revert even for the owner.
- The three [peers](https://etherscan.io/address/0x90684184ed68387bb12a449653b549dd57ac0bf1) have no code and have never sent a transaction; the contract holds [0.00014949 ETH](https://etherscan.io/address/0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03).

## Reviewer notes

### Mechanism

withdraw(token, amount, to, txHash, v[], r[], s[], from) (selector 0xeea29e3e) requires the adding-disabled flag, an unspent txHash and a yes from the registry in slot 6 to isWhiteListed(from, to), which refuses a registered relay any payee outside that relay's list and passes any from that is not registered. It hashes the prefixed packed (token, amount, to, txHash, from), recovers each signature with ecrecover and counts a recovered address once, only when peers[address] (slot 1) is 1; it needs peersCount - (peersCount - 1) / 3 of them, here 3 of 3. It then marks txHash spent and pays to: ETH with a 2,300-gas transfer, tokens with transfer. Peers are marked only by the internal add behind addPeer and addPeers, which revert once the owner calls disableAdding; the flag has no other writer, and no function unmarks a peer. There is no proxy and no owner path that moves ETH. Users deposit to their own relay contract, an operator account sweeps relays into this contract, and a user's relay sends withdraw with the peers' signatures. When a peer does not vouch, the user loses the payout and the peer loses nothing: third-party. This is an earlier build (3,613 bytes) of the code of contract-fa7ed6fa-fixed-peers, with the same three peers and owner.

### Checks

- eth_getCode at block 26,660,000: 3,613 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Peers at the block: 0x90684184, 0x50ceea59 and 0x20643117, added in one addPeers call; each has no code and nonce 0, so presumed live.
- Disassembly at the block: the peer check, the one write to the peers mapping, the flag's one write, the prefix and the 2,300-gas transfer are the same byte sequences as in the 3,660-byte build.
- The withdraw path is live: a withdrawal through the relay 0x5b7e7e3a, signed by three test keys, passes when the peers mapping marks them, and reverts as deployed.
- Ruled out: an ERC-1271 path; the code has no 1626ba7e and makes no call to a signer.
- Use: withdrawals came through the relay 0x5b7e7e3a, the last at block 6,764,245; an operator account swept relays such as 0xffd699f5 into the contract.
- Whose: users. The ETH came from relays that hold users' deposits.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: judged for task #4708 as a copy of the D3 bridge Master family, from the disassembly, the state at the block and calls with overrides.
- 2026-12-23: confirmed for task #4736: state and calls re-run; same shape as contract-fa7ed6fa-fixed-peers.
- 2026-12-23: the deposit cited before moved nothing; another is cited.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).

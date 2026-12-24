---
id: contract-79de74ee-signer-quorum
format: 2
title: "Bridge vault pays out on its three fixed peers' ECDSA keys"
status: candidate
severity: CRITICAL
justification: "Three forged keys take what it holds; nothing can change peers or code, and no sign the peers still sign."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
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
impact: funds-loss
action: "Have the three peers sign out every pending withdrawal and empty the contract."
evidence_level: bytecode
checks:
- id: "sel-withdraw"
  selector: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  fn: "withdraw(address,uint256,address,bytes32,uint8[],bytes32[],bytes32[],address)"
  says: "the runtime code has the withdraw selector, the function that pays out ETH and tokens"
  for:
  - evidence-1
  - what
- id: "peer-check"
  bytecode: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  has: "6040016000205460ff161515600114"
  says: "a recovered address counts only when its entry in the peers mapping is 1"
  for:
  - evidence-1
  - what
- id: "peers-count"
  storage: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  slot: "0x2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: "the contract counts 3 peers, so the quorum peersCount - (peersCount - 1) / 3 is 3"
  for:
  - evidence-1
  - what
- id: "peer-1"
  storage: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  slot: "0xa04592d2739cccd604c6e67e20e818776f7d8131ddc732f002e0f3335c68900b"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x90684184 is marked as a peer"
  for:
  - evidence-1
- id: "peer-write"
  bytecode: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  has: "600160a060020a03166000908152600160208190526040909120805460ff191682179055"
  says: "the code's one write to the peers mapping (slot 1), which sets an entry to 1 in the internal add used by addPeer and addPeers"
  for:
  - evidence-2
- id: "flag"
  storage: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  slot: "0x8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the adding-disabled flag in slot 8 is set"
  for:
  - evidence-2
- id: "flag-write"
  bytecode: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  has: "6008805460ff19166001179055"
  says: "the flag's only write sets it to 1 (disableAdding, 0xd486885a); nothing clears it"
  for:
  - evidence-2
- id: "addpeer-closed"
  call: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  fn: "addPeer(address)(uint256)"
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x86709bddfd0104ddcfa19900521f4e708bdb1297"
  reverts: true
  says: "addPeer reverts even for the owner now that adding is disabled"
  for:
  - evidence-2
  - justification
  - action
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"]
  is: "149490000000000"
  says: "the contract holds 0.00014949 ETH"
  for:
  - evidence-3
  - what
- id: "pay"
  bytecode: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  has: "156108fc02"
  says: "withdraw sends ETH to the recipient with a 2,300-gas transfer"
  for:
  - what
- id: "addpeers-closed"
  call: "0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03"
  fn: "addPeers(address[])(uint256)"
  args: [["0x000000000000000000000000000000000000dEaD"]]
  from: "0x86709bddfd0104ddcfa19900521f4e708bdb1297"
  reverts: true
  says: "addPeers reverts for the owner too"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-79de74ee-fixed-peers
---

## What happens

This bridge pays out ETH and tokens when all three of its peers sign the withdrawal with ECDSA. Nobody can add or remove a peer. A quantum attacker who derives the three keys can take what the contract holds.

## Evidence

- [withdraw](https://etherscan.io/address/0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03#code) recovers each signature with ecrecover and counts only addresses marked as peers; three are marked, and the quorum is three.
- The owner switched [adding peers](https://etherscan.io/tx/0x17a20e783e05abeedfb93942a7ac26c048a3a053c14ae9a6ea9a952f2bb1ebe3) off for good: addPeer and addPeers, the only functions that mark a peer, now revert even for the owner.
- It holds [0.00014949 ETH](https://etherscan.io/address/0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03) at the block.

## Reviewer notes

### Mechanism

withdraw(token, amount, to, txHash, v[], r[], s[], from) (selector 0xeea29e3e) requires the adding-disabled flag, an unspent txHash and a yes from the registry in slot 6 to isWhiteListed(from, to), which refuses a registered relay any payee outside that relay's list and passes any from that is not registered. It hashes the prefixed packed (token, amount, to, txHash, from), recovers each signature with ecrecover and counts a recovered address once, only when peers[address] (slot 1) is 1; it needs peersCount - (peersCount - 1) / 3 of them, here 3 of 3. It then marks txHash spent and pays to: ETH with a 2,300-gas transfer, tokens with transfer. Peers are marked only by the internal add behind addPeer and addPeers, which revert once the owner calls disableAdding; the flag has no other writer, and no function unmarks a peer. There is no proxy and no owner path that moves ETH. Users deposit to their own relay contract, an operator account sweeps relays into this contract, and a user's relay sends withdraw with the peers' signatures. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check, users leave only on these signatures, and nothing shows that the peers still sign.

### Checks

- eth_getCode at block 26,700,000: 3,613 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x79de74ee8c18ea512a2ca56aa5bb842c5c286d03: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

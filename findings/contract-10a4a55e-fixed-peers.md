---
id: contract-10a4a55e-fixed-peers
format: 2
title: "Bridge withdrawals lock for good if its one fixed peer takes real code"
status: confirmed
severity: CRITICAL
justification: "If the peer takes real code, no withdrawal passes again; no function replaces a peer, and users can't make it vouch."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Retire this master, or keep its peer's account free of real code; an EIP-7702 delegation is safe."
evidence_level: bytecode
checks:
- id: sel-withdraw
  selector: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  fn: withdraw(address,uint256,address,bytes32,uint8[],bytes32[],bytes32[],address)
  says: the runtime code has the withdraw selector, the function that pays out ETH and tokens
  for:
  - what
  - evidence-1
- id: peer-check
  bytecode: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  has: 6040016000205460ff161515600114
  says: a recovered address counts only when its entry in the peers mapping is 1
  for:
  - what
  - evidence-1
- id: peers-count
  storage: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  slot: "0x2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the contract counts 1 peer
  for:
  - what
  - evidence-1
- id: peer-1
  storage: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  slot: "0xc3d1ccaefbc6ee8a7f7b9cd014176c1ed3e29bfadb6d404b237e16a528fecb23"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: 0x7432fc60 is marked as a peer
  for:
  - evidence-1
  - evidence-3
- id: peer-1-code
  code: "0x7432fc601d81362f9924ded6d4a670bcd25970d0"
  is: empty
  says: the peer 0x7432fc60 has no code
  for:
  - evidence-3
- id: peer-1-nonce
  nonce: "0x7432fc601d81362f9924ded6d4a670bcd25970d0"
  is: 0
  says: the peer 0x7432fc60 has never sent a transaction; its key only signs
  for:
  - evidence-3
- id: peer-write
  bytecode: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  has: 600160a060020a03166000908152600160208190526040909120805460ff191682179055
  says: the code's one write to the peers mapping (slot 1), which sets an entry to 1 in the internal add used by addPeer
  for:
  - what
  - justification
  - evidence-2
- id: flag
  storage: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  slot: "0x8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the adding-disabled flag in slot 8 is set
  for:
  - what
  - evidence-2
- id: flag-write
  bytecode: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  has: 6008805460ff19166001179055
  says: the flag's only write sets it to 1 (disableAdding, 0xd486885a); nothing clears it
  for:
  - what
  - justification
  - evidence-2
- id: addpeer-closed
  call: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  fn: addPeer(address)(uint256)
  args:
  - "0x000000000000000000000000000000000000dEaD"
  from: "0xdcf58f54bf2393d7d55f4e309bc77803a5255622"
  reverts: true
  says: addPeer reverts even for the owner now that adding is disabled
  for:
  - what
  - justification
  - evidence-2
- id: owner
  storage: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  slot: "0x0"
  is: "0x000000000000000000000000dcf58f54bf2393d7d55f4e309bc77803a5255622"
  says: the owner in slot 0, which may only add tokens now
  for:
  - notes
- id: prefix
  bytecode: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the withdrawal hash carries the Ethereum Signed Message prefix
  for:
  - notes
- id: pay
  bytecode: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  has: 156108fc02
  says: withdraw sends ETH to the recipient with a 2,300-gas transfer
  for:
  - notes
- id: no1271
  bytecode: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: live
  call: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  data: "0xeea29e3e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000575c3f6cc03ba038cf4dfbf5cdd9c716e0c03b3aabababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000ffef454230bd8ae8d13060d02729047fc68db62a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000192f7b1a75ac87e03e30f0864ec0e1e0b30ccd0848fbdc47cb9d134ca3c9c3c3b000000000000000000000000000000000000000000000000000000000000000120fb3e2ac56ae272367e389e7245626eaff250107bf31cc632b56f83a6d8fcf2"
  from: "0x1111111111111111111111111111111111111111"
  is: 0x
  override:
    "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f":
      stateDiff:
        "0x8106c013befa7fc094acd463dd9d8a22877f32b8c5dd316d5f3add4cdc32907b": "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a withdrawal of 0 wei, signed by a test key, passes when the peers mapping marks it
  for:
  - what
  - notes
- id: deployed
  call: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  data: "0xeea29e3e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000575c3f6cc03ba038cf4dfbf5cdd9c716e0c03b3aabababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000ffef454230bd8ae8d13060d02729047fc68db62a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000192f7b1a75ac87e03e30f0864ec0e1e0b30ccd0848fbdc47cb9d134ca3c9c3c3b000000000000000000000000000000000000000000000000000000000000000120fb3e2ac56ae272367e389e7245626eaff250107bf31cc632b56f83a6d8fcf2"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: the same withdrawal reverts with the deployed peers
  for:
  - what
  - notes
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  is: "0"
  says: the contract holds no ETH
  for:
  - evidence-3
- id: addpeer-tx
  tx: "0xa0be96bcb040dc9f094542f7a17b1f4b1d0d143fe13bee64e067535a395c8520"
  to: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  ok: true
  says: the owner added the one peer in 2018
  for:
  - notes
- id: disable-tx
  tx: "0xbaaa048aab98c0a08cdefe95f161803be2483dc9c1faa1627d024b868bec9526"
  to: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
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
- id: registry
  storage: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  slot: "0x6"
  is: "0x000000000000000000000000ca4961b9ecfa2fb9db023d5e432647e0759493ca"
  says: "the registry the withdrawal asks about the sender and the recipient"
  for: [notes]
- id: whitelisted
  call: "0xca4961b9ecfa2fb9db023d5e432647e0759493ca"
  fn: "isWhiteListed(address,address)(bool)"
  args: ["0x1111111111111111111111111111111111111111", "0x9999999999999999999999999999999999999999"]
  is: true
  says: "it answers yes for two test accounts it never saw"
  for: [notes]
- id: not-a-proxy
  storage: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [justification, notes]
- id: no-upgrade-to
  selector: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [justification, notes]
- id: no-upgrade-call
  selector: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [justification, notes]
- id: no-delegatecall
  bytecode: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  has: "5af4"
  absent: true
  says: "its code never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, notes]
- id: twin-code
  code: "0x164fe081694ccf1963060f3d1ae34ced15629416"
  is: contract
  bytes: 3431
  says: "the twin contract-164fe081 has code of the same length, 3,431 bytes"
  for: [notes]
- id: own-code
  code: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  is: contract
  bytes: 3431
  says: "this contract's code is 3,431 bytes"
  for: [notes]
- id: same-code
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x7310a4a55e4cb59f99dcfe4b15c1f127718a3fe35f3f73164fe081694ccf1963060f3d1ae34ced156294163f147310a4a55e4cb59f99dcfe4b15c1f127718a3fe35f3f73547afff8e3d9b678dbb3ae55d2994a4978859ffc3f14165f5260205ff3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "this address, 0x164fe081 and 0x547afff8 have the same code hash, so they run the same code"
  for: [notes]
sources:
- who: "skylenet:T-01a2a0b8-243a-77bf-84f6-05f764c8126d"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: peer-check and peers-count settle one peer; flag and addpeer-closed show adding is off, and no function removes a peer. The bridge holds no ETH, which does not change CRITICAL."
  claims: "7c1f2e5cf13bdca70978246331d90ea87bcff5570f49082bc897850f81c9a08a"
---

## What happens

This bridge pays out ETH and tokens only when its one peer signs the withdrawal, and users submit that signature. Adding peers is switched off and nothing removes one, so if the peer's account takes real code, whatever is sent here locks for good. The contract holds no ETH today.

## Evidence

- [withdraw](https://etherscan.io/address/0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f#code) recovers each signature with ecrecover and counts only addresses marked as peers; one peer is marked, so its signature is required.
- The owner switched [adding peers](https://etherscan.io/tx/0xbaaa048aab98c0a08cdefe95f161803be2483dc9c1faa1627d024b868bec9526) off for good: addPeer, the only function that marks a peer, now reverts even for the owner.
- The [peer](https://etherscan.io/address/0x7432fc601d81362f9924ded6d4a670bcd25970d0) has no code and has never sent a transaction; the [contract](https://etherscan.io/address/0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f) holds no ETH.

## Reviewer notes

### Mechanism

withdraw(token, amount, to, txHash, v[], r[], s[], from) (selector 0xeea29e3e) requires the adding-disabled flag, an unspent txHash and a yes from the registry in slot 6 to isWhiteListed(from, to), which answers yes for two unknown test accounts. It hashes the prefixed packed (token, amount, to, txHash, from), recovers each signature with ecrecover and counts a recovered address once, only when peers[address] (slot 1) is 1; it needs peersCount - (peersCount - 1) / 3 of them, here 1. It then marks txHash spent and pays to: ETH with a 2,300-gas transfer, tokens with transfer. Peers are marked only by the internal add behind addPeer, which reverts once the owner calls disableAdding; the flag has no other writer, and no function unmarks a peer. There is no proxy and no owner path that moves ETH. In this family users deposit to their own relay contract, an operator sweeps relays into a master, and a user's relay sends withdraw with the peers' signatures; when a peer does not vouch, the user loses the payout and the peer loses nothing: third-party. This address runs the same runtime code as contract-164fe081-fixed-peers and contract-547afff8-fixed-peers, and has the same peer as the first; the owner set it up and then switched adding off.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated CRITICAL (#6011): its twins contract-164fe081 and contract-547afff8 run the same code and are CRITICAL. What it holds does not change the rating.

### Checks

- owner() and admin() at block 26,660,000: no answer
- Peer at the block: 0x7432fc60; it has no code and nonce 0, so presumed live.
- The runtime code at the block is byte for byte that of 0x164fe081 and 0x547afff8.
- The withdraw path is live: a withdrawal signed by a test key passes when the peers mapping marks it, and reverts as deployed.
- Impact: funds-locked. It holds no ETH; ETH or tokens sent in later would be locked.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: confirmed for task #4736 (parithosh:01a25a43-beea): the code is byte for byte that of the confirmed contract-164fe081-fixed-peers; the peer, the flag and the refused addPeer were re-read at the block. It was set up and never used, which doesn't decide whether it has a card.
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
- 2026-12-29: the notes' impact follows the header; the registry's answer is now a check, and a line on its use no check showed is dropped (#6034).
- 2026-12-29: checks added for the ways to change the code and for who can act (#6034).
- 2026-12-29: the comparison with both twins is now a check (#6034).

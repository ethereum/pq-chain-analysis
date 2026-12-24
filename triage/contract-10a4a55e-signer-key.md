---
id: contract-10a4a55e-signer-key
format: 2
title: "Bridge pays out on its one fixed peer's ECDSA key"
status: candidate
severity: CRITICAL
justification: "One forged key takes whatever it holds; nothing can change the peer or the code, no sign the peer still signs."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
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
impact: funds-loss
action: "Have the peer sign out any pending withdrawal, and tell users not to deposit here."
evidence_level: bytecode
checks:
- id: "sel-withdraw"
  selector: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  fn: "withdraw(address,uint256,address,bytes32,uint8[],bytes32[],bytes32[],address)"
  says: "the runtime code has the withdraw selector, the function that pays out ETH and tokens"
  for:
  - evidence-1
  - what
- id: "peer-check"
  bytecode: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  has: "6040016000205460ff161515600114"
  says: "a recovered address counts only when its entry in the peers mapping is 1"
  for:
  - evidence-1
  - what
- id: "peers-count"
  storage: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  slot: "0x2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the contract counts 1 peer"
  for:
  - evidence-1
  - what
- id: "peer-1"
  storage: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  slot: "0xc3d1ccaefbc6ee8a7f7b9cd014176c1ed3e29bfadb6d404b237e16a528fecb23"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x7432fc60 is marked as a peer"
  for:
  - evidence-1
- id: "peer-write"
  bytecode: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  has: "600160a060020a03166000908152600160208190526040909120805460ff191682179055"
  says: "the code's one write to the peers mapping (slot 1), which sets an entry to 1 in the internal add used by addPeer"
  for:
  - evidence-2
- id: "flag"
  storage: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  slot: "0x8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the adding-disabled flag in slot 8 is set"
  for:
  - evidence-2
  - justification
  - action
- id: "flag-write"
  bytecode: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  has: "6008805460ff19166001179055"
  says: "the flag's only write sets it to 1 (disableAdding, 0xd486885a); nothing clears it"
  for:
  - evidence-2
- id: "addpeer-closed"
  call: "0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f"
  fn: "addPeer(address)(uint256)"
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0xdcf58f54bf2393d7d55f4e309bc77803a5255622"
  reverts: true
  says: "addPeer reverts even for the owner now that adding is disabled"
  for:
  - evidence-2
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-10a4a55e-fixed-peers
---

## What happens

This bridge pays out ETH and tokens when its one peer has signed the withdrawal with ECDSA. Nobody can add or remove a peer. A quantum attacker who derives that key can take whatever the contract receives. It holds no ETH at the block.

## Evidence

- [withdraw](https://etherscan.io/address/0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f#code) recovers each signature with ecrecover and counts only addresses marked as peers; one peer is marked, so its signature is required.
- The owner switched [adding peers](https://etherscan.io/tx/0xbaaa048aab98c0a08cdefe95f161803be2483dc9c1faa1627d024b868bec9526) off for good: addPeer, the only function that marks a peer, now reverts even for the owner.

## Reviewer notes

### Mechanism

It hashes the prefixed packed (token, amount, to, txHash, from), recovers each signature with ecrecover and counts a recovered address once, only when peers[address] (slot 1) is 1; it needs peersCount - (peersCount - 1) / 3 of them, here 1. It then marks txHash spent and pays to: ETH with a 2,300-gas transfer, tokens with transfer. Peers are marked only by the internal add behind addPeer, which reverts once the owner calls disableAdding; the flag has no other writer, and no function unmarks a peer. This address runs the same runtime code as contract-164fe081-fixed-peers and contract-547afff8-fixed-peers, and has the same peer as the first; the owner set it up and switched adding off in one block, and nothing has been deposited or withdrawn since. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check, users leave only on this signature, and nothing shows that the peer still signs.

### Checks

- eth_getCode at block 26,700,000: 3,431 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Routescan for 0x10a4a55e4cb59f99dcfe4b15c1f127718a3fe35f: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

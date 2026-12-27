---
id: contract-547afff8-fixed-peers
format: 2
title: Bridge withdrawals lock for good if one of its fixed peers takes real code
status: confirmed
severity: CRITICAL
justification: Works until a peer's account takes real code; no function replaces a peer, and users can't make a peer vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x547afff8e3d9b678dbb3ae55d2994a4978859ffc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 15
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
  selector: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  fn: withdraw(address,uint256,address,bytes32,uint8[],bytes32[],bytes32[],address)
  says: the runtime code has the withdraw selector, the function that pays out ETH and tokens
  for:
  - what
  - evidence-1
- id: peer-check
  bytecode: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  has: 6040016000205460ff161515600114
  says: a recovered address counts only when its entry in the peers mapping is 1
  for:
  - what
  - evidence-1
- id: peers-count
  storage: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  slot: "0x2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: the contract counts 3 peers, so the quorum peersCount - (peersCount - 1) / 3 is 3
  for:
  - what
  - evidence-1
- id: peer-1
  storage: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  slot: "0x5bed244cef4f7602bde39701d517fa41531dc933bb71b55d9c2f7abc054849db"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: 0xf0e85920 is marked as a peer
  for:
  - evidence-1
  - evidence-3
- id: peer-1-code
  code: "0xf0e85920f12ac99c1c1bfc54ee20c0cef2aa6166"
  is: empty
  says: the peer 0xf0e85920 has no code
  for:
  - evidence-3
- id: peer-1-nonce
  nonce: "0xf0e85920f12ac99c1c1bfc54ee20c0cef2aa6166"
  is: 0
  says: the peer 0xf0e85920 has never sent a transaction; its key only signs
  for:
  - evidence-3
- id: peer-2
  storage: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  slot: "0x314f29690b4cbfa13111c963b8d768e2e05d1986008cdbe190210c02ca04be38"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: 0x02179c40 is marked as a peer
  for:
  - evidence-1
  - evidence-3
- id: peer-2-code
  code: "0x02179c40794d48142a392fc242f428c86321d8be"
  is: empty
  says: the peer 0x02179c40 has no code
  for:
  - evidence-3
- id: peer-2-nonce
  nonce: "0x02179c40794d48142a392fc242f428c86321d8be"
  is: 0
  says: the peer 0x02179c40 has never sent a transaction; its key only signs
  for:
  - evidence-3
- id: peer-3
  storage: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  slot: "0x1de92cf1c073a7e3772d1a23008b109843c439c631dbd6a4899563396393b298"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: 0x3d655228 is marked as a peer
  for:
  - evidence-1
  - evidence-3
- id: peer-3-code
  code: "0x3d655228d464ddacbddbae600bf154d0d3d80afb"
  is: empty
  says: the peer 0x3d655228 has no code
  for:
  - evidence-3
- id: peer-3-nonce
  nonce: "0x3d655228d464ddacbddbae600bf154d0d3d80afb"
  is: 0
  says: the peer 0x3d655228 has never sent a transaction; its key only signs
  for:
  - evidence-3
- id: peer-write
  bytecode: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  has: 600160a060020a03166000908152600160208190526040909120805460ff191682179055
  says: the code's one write to the peers mapping (slot 1), which sets an entry to 1 in the internal add used by addPeer
  for:
  - what
  - justification
  - evidence-2
- id: flag
  storage: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  slot: "0x8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the adding-disabled flag in slot 8 is set
  for:
  - what
  - evidence-2
- id: flag-write
  bytecode: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  has: 6008805460ff19166001179055
  says: the flag's only write sets it to 1 (disableAdding, 0xd486885a); nothing clears it
  for:
  - what
  - justification
  - evidence-2
- id: addpeer-closed
  call: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  fn: addPeer(address)(uint256)
  args:
  - "0x000000000000000000000000000000000000dEaD"
  from: "0x180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  reverts: true
  says: addPeer reverts even for the owner now that adding is disabled
  for:
  - what
  - justification
  - evidence-2
- id: owner
  storage: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  slot: "0x0"
  is: "0x000000000000000000000000180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  says: the owner in slot 0, which may only add tokens now
  for:
  - notes
- id: prefix
  bytecode: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the withdrawal hash carries the Ethereum Signed Message prefix
  for:
  - notes
- id: pay
  bytecode: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  has: 156108fc02
  says: withdraw sends ETH to the recipient with a 2,300-gas transfer
  for:
  - notes
- id: no1271
  bytecode: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: live
  call: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000575c3f6cc03ba038cf4dfbf5cdd9c716e0c03b3aabababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000005b93a0af2724c74649ffd6ebd28efcd6f0a6aad40000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000003e022b3c83269ae93cefb17ec2d5db49e9a53dd6a0a8cc6ec6551b0aa0390046bd4c8959cd2c0e64b9813bf8acd98eab1c9a3e3cadc5c56a56bf0221172f522ada423d2a06bcc938c0deca236e9f5d62b686708dde3d581af94c405c46c499f1a00000000000000000000000000000000000000000000000000000000000000034831e75184461af47d5929100e495473e64cb2c4f4b2886bca8c3114662cd37e546271901b12fd0d4de7075cc5455d55c3f9b87ed3500613270cd44fc9c915ba1db3179deb06a6807ffe14e780f6b883131cff2a5eab2fc5bb33bdf89b9b78ee"
  from: "0x1111111111111111111111111111111111111111"
  is: 0x
  override:
    "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc":
      stateDiff:
        "0x8106c013befa7fc094acd463dd9d8a22877f32b8c5dd316d5f3add4cdc32907b": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xcce53676fa63a2bae457cd7275a6d9dcab66e5d3e8f497d46839f64f5f53527c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xdad1829e1879dc5c352d0ace0ad0d38f50682aa23ae54fe6c93f1d1638d10e4c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a withdrawal of 1e12 wei signed by three test keys passes when the peers mapping marks them
  for:
  - what
  - notes
- id: deployed
  call: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  data: "0xeea29e3e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a51000000000000000000000000000575c3f6cc03ba038cf4dfbf5cdd9c716e0c03b3aabababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000005b93a0af2724c74649ffd6ebd28efcd6f0a6aad40000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000003e022b3c83269ae93cefb17ec2d5db49e9a53dd6a0a8cc6ec6551b0aa0390046bd4c8959cd2c0e64b9813bf8acd98eab1c9a3e3cadc5c56a56bf0221172f522ada423d2a06bcc938c0deca236e9f5d62b686708dde3d581af94c405c46c499f1a00000000000000000000000000000000000000000000000000000000000000034831e75184461af47d5929100e495473e64cb2c4f4b2886bca8c3114662cd37e546271901b12fd0d4de7075cc5455d55c3f9b87ed3500613270cd44fc9c915ba1db3179deb06a6807ffe14e780f6b883131cff2a5eab2fc5bb33bdf89b9b78ee"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: the same withdrawal reverts with the deployed peers
  for:
  - what
  - notes
- id: paid
  tx: "0x7bd9551c7feb25bb86c76c34d678b68604f2a9ddfa539ad38f1271188d94cb72"
  to: "0x5b93a0af2724c74649ffd6ebd28efcd6f0a6aad4"
  ok: true
  says: a withdrawal signed by the peers paid out in 2018
  for:
  - what
  - notes
- id: deposit
  tx: "0x393eeffc64f80ab44d6990d1a19ebe3dd9bb9c156547bc3eca4544b73ef0dbe0"
  to: "0xb13138c5051a670365e64fc74cf9cbc52590bfa2"
  ok: true
  says: the 0.01 ETH the contract still holds reached it from a relay
  for:
  - whose
  - notes
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  is: "10000000000000000"
  says: the contract holds 0.01 ETH
  for:
  - evidence-3
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
- id: disable-tx
  tx: "0x4cb8b8a7e3e69ac0770942ab4e5e4f398149a4d223f2cca6312c28983d271cf9"
  to: "0x547afff8e3d9b678dbb3ae55d2994a4978859ffc"
  ok: true
  says: the owner disabled adding peers in 2018
  for:
  - evidence-2
- id: owner-nonce
  nonce: "0x180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  is: 48
  says: the owner's nonce is 48
  for:
  - notes
- id: owner-code
  code: "0x180b900f9e08fef6fb8d93e0b77359c9e3071d41"
  is: empty
  says: the owner is a plain account
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-da13-7727-97af-f6a0ab72548e, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Same code as 0x164fe081: peers are written only by the add behind addPeer, which now reverts; three marked peers with count 3, each with no code and nonce 0."
  claims: "1e131b503b36330a4aaec4bd0eedf9011d56f528292ca1393ce896951b4b961a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The registry's code compares `to` with the relay's own list and returns true when `from` has none, as now written; peers, flag and quorum hold at the block."
  claims: "85442889d077324660fd652ed5df366a1823e40f11c481cf29cc8e194eccc4fd"
- who: "siriusthemaster:reader-5393, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at the card block: fixed signer/peers with no update, rescue, or exit path; others lose funds or have them locked, so CRITICAL under R3/R4 (the owner, 2026-12-25)."
  claims: "ebed60bdeaef00b3b3d46f126bf5651f04e8d9fe35e54aba9b5dd7dcb6421e61"
related: []
---

## What happens

This bridge pays out ETH and tokens only when all three of its peers sign the withdrawal, and anyone can submit those signatures. Adding peers is switched off and nothing removes one, so if a peer's account takes real code, every withdrawal fails and what it holds stays locked.

## Evidence

- [withdraw](https://etherscan.io/address/0x547afff8e3d9b678dbb3ae55d2994a4978859ffc#code) recovers each signature with ecrecover and counts only addresses marked as peers; with three peers marked it needs all three.
- The owner switched [adding peers](https://etherscan.io/tx/0x4cb8b8a7e3e69ac0770942ab4e5e4f398149a4d223f2cca6312c28983d271cf9) off for good: addPeer, the only function that marks a peer, now reverts even for the owner.
- The three peers have no code and have never sent a transaction; the contract holds [0.01 ETH](https://etherscan.io/address/0x547afff8e3d9b678dbb3ae55d2994a4978859ffc).

## Reviewer notes

### Mechanism

withdraw(token, amount, to, txHash, v[], r[], s[], from) (selector 0xeea29e3e) requires the adding-disabled flag, an unspent txHash and a yes from the registry in slot 6 to isWhiteListed(from, to), which refuses a registered relay any payee outside that relay's list and passes any from that is not registered. It hashes the prefixed packed (token, amount, to, txHash, from), recovers each signature with ecrecover and counts a recovered address once, only when peers[address] (slot 1) is 1; it needs peersCount - (peersCount - 1) / 3 of them, here 3. It then marks txHash spent and pays to: ETH with a 2,300-gas transfer, tokens with transfer. Peers are marked only by the internal add behind addPeer, which revert once the owner calls disableAdding; the flag has no other writer, and no function unmarks a peer. There is no proxy and no owner path that moves ETH: the owner (0x180b900f, a plain account with nonce 48) can only add tokens. Users deposit to their own relay contract, an operator account sweeps relays into this contract, and withdraw has no caller check: anyone who holds the peers' signatures can send it. Every past one was sent by 0x3ef4e120, directly or through a relay. When a peer does not vouch, the user loses the payout and the peer loses nothing: third-party.

### Checks

- eth_getCode at block 26,660,000: 3,431 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0x547afff8e3d9b678dbb3ae55d2994a4978859ffc: not verified
- value at block 26,660,000: 0.01 ETH + 0 priced tokens = $15
- Peers at the block: 0xf0e85920, 0x02179c40, 0x3d655228; each has no code and nonce 0, so presumed live.
- Disassembly at the block: the peers mapping (slot 1) is written at one SSTORE in the internal add; withdraw writes only slot 3 (spent hashes) and slot 4 (a per-call seen flag it sets and then clears).
- The withdraw path is live: a withdrawal signed by test keys passes when the peers mapping marks them, and reverts as deployed.
- Ruled out: an ERC-1271 path; the code has no 1626ba7e and makes no call to a signer.
- Whose: users. Earlier deposits were all paid out; the 0.01 ETH left came from one deposit through a relay (0xb13138c5). 0x0c9fbc1d, which funded the owner's account and looks like the team's own, funded that relay. A deposit through a relay is one its depositor takes back by a withdrawal, whoever it is (the lead's reading in #4661).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: judged for #4673 from the disassembly, the state and calls with overrides.
- 2026-12-23: #4701: code read again. whose stays users; the deposit example is replaced. Confirmed.
- 2026-12-23: #4736: the registry is in slot 6, not slot 5.
- 2026-12-25: INFORMATIONAL to CRITICAL (R3/R4, the owner, 2026-12-25).

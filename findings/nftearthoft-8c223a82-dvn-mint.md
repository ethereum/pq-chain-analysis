---
id: nftearthoft-8c223a82-dvn-mint
format: 2
title: "Forged LayerZero messages mint NFTE without backing"
status: confirmed
severity: HIGH
justification: "Forged verifier keys mint NFTE at will; its owner is renounced, so no own fix, and no originals are locked."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x8c223a82e07fecb49d602150d7c2b3a4c9630310"
  name: "NFTEarthOFT"
  project: nftearth
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8c223a82e07fecb49d602150d7c2b3a4c9630310#code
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
action: "Ask LayerZero to set post-quantum default verifiers once they exist, or move holders to a new token; this app's owner is renounced."
evidence_level: executed
checks:
- id: "mint"
  source: "0x8c223a82e07fecb49d602150d7c2b3a4c9630310"
  file: "contracts/token/oft/v2/OFTV2.sol"
  line: 40
  has: "_mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x8c223a82e07fecb49d602150d7c2b3a4c9630310"
  fn: "token()(address)"
  is: "0x8c223a82e07fecb49d602150d7c2b3a4c9630310"
  says: "it is the token itself, NFTE"
  for: [what]
- id: "supply"
  call: "0x8c223a82e07fecb49d602150d7c2b3a4c9630310"
  fn: "totalSupply()(uint256)"
  is: 89891227892193080000000000
  says: "the supply here is 89,891,227 NFTE"
  for: [evidence-3, notes]
- id: "remote"
  call: "0x8c223a82e07fecb49d602150d7c2b3a4c9630310"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [109]
  is: "0x492fa53b88614923937b7197c87e0f7f8eeb7b208c223a82e07fecb49d602150d7c2b3a4c9630310"
  says: "a sender is trusted on Polygon"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x8c223a82e07fecb49d602150d7c2b3a4c9630310"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x8c223a82e07fecb49d602150d7c2b3a4c9630310"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa90000000000000000000000008c223a82e07fecb49d602150d7c2b3a4c9630310000000000000000000000000000000000000000000000000000000000000006d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Polygon counts once four verifiers confirm it"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "owner"
  call: "0x8c223a82e07fecb49d602150d7c2b3a4c9630310"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "its owner: none, ownership was renounced"
  for: [what, justification, action, notes]
- id: "app-config"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x39e3f9380000000000000000000000008c223a82e07fecb49d602150d7c2b3a4c9630310000000000000000000000000000000000000000000000000000000000000006d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "the app set no verifiers of its own, so the route follows the library's default"
  for: [what, justification, action, notes]
- id: "library-owner"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  fn: "owner()(address)"
  is: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  says: "the owner of LayerZero's library, who sets the default"
  for: [what, justification, action, notes]
- id: "default-switch"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x29460b0b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000006d0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  is: "0x"
  says: "called by that owner, a default verifier config for Polygon is accepted"
  for: [what, justification, action, notes]
- id: "default-switch-other"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x29460b0b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000006d0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: "another account is refused"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b2f97523c9361a0b31a034fc95ccb0828decdd96/lz1-minters-2/run-1.txt"
  says: "the run on a fork: minted with test keys, refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b2f97523c9361a0b31a034fc95ccb0828decdd96/lz1-minters-2/Lz1Minters2.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/43371ce6cb32dd47f0d4e295ca00c89ca085b6a5/minter-routes-7502/routes.txt"
  says: "every LayerZero v1 chain id from 101 to 459 read for a trusted sender, with each route's verifiers and keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/43371ce6cb32dd47f0d4e295ca00c89ca085b6a5/minter-routes-7502/lz1routes.py"
  says: "the script that read them"
  for: [notes]
- id: "lz-endpoint-owner"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "owner()(address)"
  is: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  says: "LayerZero's OneSig owns the endpoint"
  for: [notes]
- id: "lz-threshold"
  call: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  fn: "threshold()(uint256)"
  is: 5
  says: "the OneSig acts on five of its nine signers"
  for: [what, justification, notes]
- id: "lz-signers"
  call: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  fn: "totalSigners()(uint256)"
  is: 9
  says: "it has nine signers"
  for: [what, justification, notes]
- id: "high-peers"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/43371ce6cb32dd47f0d4e295ca00c89ca085b6a5/minter-routes-7502/high-peers.md"
  says: "the remote peers mint and burn: no originals are locked to release"
  for: [justification, notes]
- id: "project"
  source: "0x8c223a82e07fecb49d602150d7c2b3a4c9630310"
  file: "contracts/examples/NFTEarthOFT.sol"
  line: 15
  has: "contract NFTEarthOFT is OFTV2 {"
  says: "the verified source names the token NFTEarthOFT"
  for: [project]
- id: peers-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/72282c222b6656bab11e50d8a8215a0849952a4a/minter-peer-escrow/peers.md"
  says: "on every EVM peer token() is the peer itself with a balance of 0"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d566-8563-7652-be1b-e161ed8cd94c, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks ok: four verifiers over six keys on each route, renounced owner, OneSig 5-of-9 default switch passes and is refused from another, run and route scan back the counts"
  claims: "2384012de05fb2465ed23c21f5333bae3f5adf6929c5a2251d99a483a0bf4313"
- who: "skylenet:T-01a2d566-8563-7652-be1b-e161ed8cd94c, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks ok: four verifiers over six keys on each route, renounced owner, OneSig 5-of-9 default switch passes and is refused from another, peers burn and mint, run and route scan back the counts"
  claims: "7d84e9424072a429ced2e62d53c99181a48ea10a12c509d7754e01c64beccbff"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

With five forged keys of LayerZero's OneSig, which can switch the default verifiers first, or six verifier keys on any of its six routes, a quantum attacker mints NFTE at will. NFTE's owner is renounced.

## Evidence

- [Its code](https://etherscan.io/address/0x8c223a82e07fecb49d602150d7c2b3a4c9630310#code) mints whatever amount a delivered transfer states.
- [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from any route through once four verifiers sign it; [LayerZero's OneSig](https://etherscan.io/address/0xbe010a7e3686fdf65e93344ab664d065a0b02478) can set new defaults with five keys.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/b2f97523c9361a0b31a034fc95ccb0828decdd96/lz1-minters-2/run-1.txt), test keys in the verifiers' place mint 89,891,227 NFTE, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with receive library version 5, ReceiveUln301 0x245b6e8f; the executor calls commitVerification, which delivers the packet through the v1 endpoint. The app checks the sender it trusts for the chain, and its credit mints through the token (contracts/token/oft/v2/OFTV2.sol line 40). Trusted senders are set for 101 (Ethereum), 109 (Polygon), 110 (Arbitrum), 111 (Optimism), 183 (Linea), 184 (Base) (routes); each needs four verifiers and six keys.

Who can change it: nobody on the app's side: its ownership is renounced and it set no verifiers of its own, so every route follows the library's default. LayerZero's OneSig 0xbe010a7e, five of nine signers, owns the endpoint and the library and can set a new default in one call (default-switch; lz-endpoint-owner, lz-threshold, lz-signers). That is five keys, fewer than the route's six, but LayerZero's default is shared infrastructure, so its setting is not a fix (census, 2027-01-02). The remote peers mint and burn (high-peers), so a forged mint creates new units only; a market pool is not pooled value (census, #7302).

Rating: nobody in the app's own administration can switch the verifiers, and no pooled value is locked or released: HIGH.

### Checks

- eth_getCode at block 26,740,000: 17,122 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL, upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x8c223a82e07fecb49d602150d7c2b3a4c9630310: verified, name NFTEarthOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract holds; what minted tokens would sell for was not measured.
- One verifier short in the run is refused.
- Every LayerZero v1 chain id from 101 to 459 read for a trusted sender (routes): 101, 109, 110, 111, 183, 184; each needs six keys (routes).
- Fewest keys: six, through any route, with 0x38027580 (2), 0x589dedbd (2), 0xa4fe5a5b (1), 0xa59ba433 (1) (verifiers, quorums, run); five keys of LayerZero's OneSig can set the default verifiers first (default-switch, lz-threshold).
- Runs: Polygon (run). Not run: the other routes, which need as many keys or more, and a pause by the team.
- Team: the verified source names the token NFTEarthOFT (project).
- Peers on other chains (record: check peers-read), read with public RPCs on 2027-01-02: on Polygon, Arbitrum, Optimism, Linea and Base, token() is the peer itself and its own balance is 0, so those peers burn and mint and hold no escrow.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route (Polygon), or switching the verifiers first (#7194).
- 2027-01-02: confirmed by skylenet:T-01a2d566-8563-7652-be1b-e161ed8cd94c (#7502): every route read.
- 2027-01-02: HIGH holds: no originals are locked on any peer (high-peers), so a forged mint creates new units only; a market pool is not pooled value (#7302).
- 2027-01-02: HIGH on the census's ruling (via the lead on #6611): a messaging layer's operator is shared infrastructure, not the app's administration.
- 2027-01-02: peers on other chains read for the home-lockbox rule (#7524): no EVM peer escrows the token.

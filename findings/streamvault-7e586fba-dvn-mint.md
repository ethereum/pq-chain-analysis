---
id: streamvault-7e586fba-dvn-mint
format: 2
title: "Forged bridge messages mint xETH without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x7e586fbaf3084c0be7ab5c82c04ffd7592723153"
  name: "StreamVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7e586fbaf3084c0be7ab5c82c04ffd7592723153#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x7e586fbaf3084c0be7ab5c82c04ffd7592723153"
  file: "src/layerzero/OFT.sol"
  line: 95
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x7e586fbaf3084c0be7ab5c82c04ffd7592723153"
  fn: "symbol()(string)"
  is: "xETH"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x7e586fbaf3084c0be7ab5c82c04ffd7592723153"
  fn: "totalSupply()(uint256)"
  is: 3491837159528851476499
  says: "the supply here is 3,491 xETH"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x7e586fbaf3084c0be7ab5c82c04ffd7592723153"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x00000000000000000000000094f9bb5c972285728dcee7eaece48bec2ff341ce"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x7e586fbaf3084c0be7ab5c82c04ffd7592723153", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000007e586fbaf3084c0be7ab5c82c04ffd75927231530000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with four required verifiers, no optional one"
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x7e586fbaf3084c0be7ab5c82c04ffd7592723153"]
  is: "0x7447b12786116c3e2b92f5aa5476eeef7f35bf8b"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007e586fbaf3084c0be7ab5c82c04ffd7592723153000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7447b12786116c3e2b92f5aa5476eeef7f35bf8b"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007e586fbaf3084c0be7ab5c82c04ffd7592723153000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-key"
  code: "0x7447b12786116c3e2b92f5aa5476eeef7f35bf8b"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0x7447b12786116c3e2b92f5aa5476eeef7f35bf8b"
  min: 644
  says: "transactions it has sent"
  for: [what, evidence-2, notes]
- id: "owner"
  call: "0x7e586fbaf3084c0be7ab5c82c04ffd7592723153"
  fn: "owner()(address)"
  is: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/MintersBelow30.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "owner-threshold"
  call: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 5 owners"
  for: [notes]
- id: "owner-owners"
  call: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  fn: "getOwners()(address[])"
  is: ["0xf57fdac97d50d58d092fca367e710a5c50d65146", "0x8336f299a91a453b970e92a626ef89dd4d627c92", "0x53d10544b04b6860e7f15e806f8d915e4cb92de6", "0x40e6f00b065ac26288870fb24e8a82f3c0ad2c56", "0x2278a9463774fc0b538b7d52087a00405ca9e1ac"]
  says: "the Safe's five owners"
  for: [notes]
- id: "peer-polygon"
  call: "0x7e586fbaf3084c0be7ab5c82c04ffd7592723153"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x00000000000000000000000094f9bb5c972285728dcee7eaece48bec2ff341ce"
  says: "a sender is set for Polygon, so its messages are accepted"
  for: [what, notes]
- id: "library-polygon"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x7e586fbaf3084c0be7ab5c82c04ffd7592723153", 30109]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Polygon counts"
  for: [evidence-2, notes]
- id: "verifiers-polygon"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000007e586fbaf3084c0be7ab5c82c04ffd7592723153000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Polygon counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/8c1393a409c885db7238abdfeed8971fce547419/minter-routes-7546/README.md"
  says: "every route's verifier set and the fewest keys each app needs"
  for: [what, notes]
- id: "route-owner"
  call: "0x7e586fbaf3084c0be7ab5c82c04ffd7592723153"
  fn: "owner()(address)"
  is: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  says: "this account sets which contract on each chain counts"
  for: [notes]
- id: "route-close"
  call: "0x7e586fbaf3084c0be7ab5c82c04ffd7592723153"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550"
  is: "0x"
  says: "called by that account, it clears the route to Polygon"
  for: [notes]
- id: "route-close-other"
  call: "0x7e586fbaf3084c0be7ab5c82c04ffd7592723153"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "route-closed"
  source: "0x7e586fbaf3084c0be7ab5c82c04ffd7592723153"
  file: "node_modules/@layerzerolabs/oapp-evm/contracts/oapp/OAppCore.sol"
  line: 69
  has: "if (peer == bytes32(0)) revert NoPeer(_eid);"
  says: "with no contract set for a chain, nothing is sent there or accepted from there"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5fd-af62-70d6-9e9f-158174d9f9ef, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26,740,000: the Polygon route needs three keys and the delegate is one plain key; all 14 routes are pinned in minter-routes-7546."
  claims: "637d983924cb80188d23c48f331a2538f4648958a047fa7215bb0635cd1d2200"
related: []
---

## What happens

This LayerZero bridge mints xETH on a message from another chain. Three forged verifier keys on the route from Polygon are enough, or one forged key of the delegate 0x7447b127, a plain key, which can switch the verifiers first. Either way a quantum attacker mints xETH at will.

## Evidence

- [Its code](https://etherscan.io/address/0x7e586fbaf3084c0be7ab5c82c04ffd7592723153#code) mints whatever amount a delivered message states.
- [One key](https://etherscan.io/address/0x7447b12786116c3e2b92f5aa5476eeef7f35bf8b) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Polygon through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/10bf4c997622fbe2db1a47f1038a5d6055990de7/message-minters-below-30/run-1.txt) on the BNB Chain route, test keys in the verifiers' place mint 3,491 xETH, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 95.

Peers are set for 14 chains; the run uses BNB Chain. Eight routes need three keys (589dedbd quorum 2 and a59ba433 quorum 1): Polygon, Linea, Sei, Sonic, HyperEVM, Plume, Katana and Plasma. Six need six keys (38027580 quorum 2, 589dedbd quorum 2, a4fe5a5b quorum 1, a59ba433 quorum 1): BNB Chain, Avalanche, Arbitrum, Optimism, Base and Bera. Who can change it: 0x7447b127, a plain account that has sent 644 transactions, sets the verifiers; its owner 0x14bcd9da, a Safe that needs 3 of 5 owners, sets the senders and the delegate.

A shorter way in: one forged key of the delegate switches the verifiers first (switch).

Guards: no pause, cap or rate limit on the bridge mint (the vault's cap is for stakes); the owner can clear a route with setPeer (route-close).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,488 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x14bcd9da052cdc6fe0b9446d5a616d5b7b4d4550
- Sourcify for 0x7e586fbaf3084c0be7ab5c82c04ffd7592723153: verified, name StreamVault
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: Polygon, Linea, Sei, Sonic, HyperEVM, Plume, Katana and Plasma need three keys; BNB Chain, Avalanche, Arbitrum, Optimism, Base and Bera six. The fewest is three (peer-polygon, verifiers-polygon, quorum-589dedbd, quorum-a59ba433); the delegate 0x7447b127 needs one key (delegate, switch).
- Not run: a pause by the team.
- Closing the route: 0x14bcd9da can clear it in one call (route-owner, route-close).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: front corrected: three forged verifier keys on the route from Polygon, the fewest of its routes, or one forged key of the delegate 0x7447b127, which can switch the verifiers first (#7194, #7528).

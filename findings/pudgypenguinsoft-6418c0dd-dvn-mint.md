---
id: pudgypenguinsoft-6418c0dd-dvn-mint
format: 2
title: "Forged bridge messages mint PENGU without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  name: "PudgyPenguinsOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6418c0dd099a9fda397c766304cdd918233e8847#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0dbffc8a04fa09c181d2412daf36008b4f30cf33"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Close all five of its routes before keys can be forged; require verifiers that check post-quantum signatures once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  fn: "token()(address)"
  is: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  fn: "symbol()(string)"
  is: "PENGU"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  fn: "totalSupply()(uint256)"
  is: 190488995249534000000000000
  says: "the supply here is 190,488,995 PENGU"
  for: [evidence-3, notes]
- id: peer
  call: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  fn: "peers(uint32)(bytes32)"
  args: [30324]
  is: "0x0000000000000000000000009ebe3a824ca958e4b3da772d2065518f009cba62"
  says: "a sender is set for Abstract, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x6418c0dd099a9fda397c766304cdd918233e8847", 30324]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Abstract counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000006418c0dd099a9fda397c766304cdd918233e88470000000000000000000000000000000000000000000000000000000000007674"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4"
  says: "a message from Abstract counts with three required verifiers and one of three optional ones"
  for: [what, evidence-2, justification]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a4fe5a5b
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-06559ee3
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x6418c0dd099a9fda397c766304cdd918233e8847"]
  is: "0x0dbffc8a04fa09c181d2412daf36008b4f30cf33"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006418c0dd099a9fda397c766304cdd918233e8847000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076740000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4"
  from: "0x0dbffc8a04fa09c181d2412daf36008b4f30cf33"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006418c0dd099a9fda397c766304cdd918233e8847000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076740000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d00000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-threshold
  call: "0x0dbffc8a04fa09c181d2412daf36008b4f30cf33"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that account is a Safe that needs this many signatures"
  for: [what, notes]
- id: delegate-owners
  call: "0x0dbffc8a04fa09c181d2412daf36008b4f30cf33"
  fn: "getOwners()(address[])"
  is: ["0xa74d75b1dfb5238b3dfc8765565edd0a1bfb8a8c", "0x3a981c42352ad7605e627c6327b4b005a68db1f0", "0x22b873ce824bcf6fdde5be0a7d812b3c45df5141"]
  says: "the Safe's owners"
  for: [what, notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/MintersBelow.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: home-peer
  call: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x0c62eaf29960f1d81079779ba4280619ae57e5e848b442d9ac9591e06dec0d6d"
  says: "the contract on Solana that this one sends PENGU to"
  for: [what, notes]
- id: home-lock
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b6a6c92faf061e5c8959f110eb22309222d81196/minter-homes-lock/README.md"
  says: "the program on Solana locks 665.7 million PENGU; the payout was read, not run"
  for: [what, action, notes]
- id: route-owner
  call: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  fn: "owner()(address)"
  is: "0x0dbffc8a04fa09c181d2412daf36008b4f30cf33"
  says: "this account sets which contract on each chain counts"
  for: [action, notes]
- id: route-close
  call: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0dbffc8a04fa09c181d2412daf36008b4f30cf33"
  is: "0x"
  says: "called by that account, it clears the route to Solana"
  for: [action, notes]
- id: route-close-other
  call: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: route-closed
  source: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  file: "@layerzerolabs/oapp-evm/contracts/oapp/OAppCore.sol"
  line: 69
  has: 'if (peer == bytes32(0)) revert NoPeer(_eid);'
  says: "with no contract set for a chain, nothing is sent there or accepted from there"
  for: [action, notes]
- id: delegate-owner-1
  code: "0xa74d75b1dfb5238b3dfc8765565edd0a1bfb8a8c"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-2
  code: "0x3a981c42352ad7605e627c6327b4b005a68db1f0"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: route-close-30102
  call: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0dbffc8a04fa09c181d2412daf36008b4f30cf33"
  is: "0x"
  says: "called by that account, it clears the route to BNB Chain too"
  for: [action, notes]
- id: route-close-30324
  call: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000076740000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0dbffc8a04fa09c181d2412daf36008b4f30cf33"
  is: "0x"
  says: "called by that account, it clears the route to Abstract too"
  for: [action, notes]
- id: route-close-30367
  call: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  data: "0x3400288b000000000000000000000000000000000000000000000000000000000000769f0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0dbffc8a04fa09c181d2412daf36008b4f30cf33"
  is: "0x"
  says: "called by that account, it clears the route to HyperEVM too"
  for: [action, notes]
- id: route-close-30416
  call: "0x6418c0dd099a9fda397c766304cdd918233e8847"
  data: "0x3400288b00000000000000000000000000000000000000000000000000000000000076d00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0dbffc8a04fa09c181d2412daf36008b4f30cf33"
  is: "0x"
  says: "called by that account, it clears the route to chain 30416 too"
  for: [action, notes]
- id: ways-home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6691c4e08d5f8548d20677891d322aede4accea/minter-homes-lock/ways-home.txt"
  says: "the other chains it sends to, and whether each has a route on to Solana"
  for: [action, notes]
- id: close-all
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6691c4e08d5f8548d20677891d322aede4accea/minter-homes-lock/close-all.txt"
  says: "the run on a fork: with every route cleared by the owner, every send and every delivery is refused"
  for: [action, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PENGU mints at OFT.sol:85; our rerun minted the 190.5M supply again on five test keys and refused one verifier short; the delegate Safe needs two of its three owners."
  claims: "8f5ae8160917c58d9c68198c7e85d06e48208a386560eb4168b7ce9b3edafd45"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All five routes need 5 keys; the owner Safe is 2 of 3 plain keys with no module or guard, so 2 is fewer; it can clear all five routes (close-all passes); 665.7M PENGU locked on Solana."
  claims: "e7f9ed966177b98fe04b855979c026600cc79b35149b41d9128c7c5e22e7636f"
related: [dvn-06559ee3-dvn-ecdsa-signers, dvn-06559ee3-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a4fe5a5b-dvn-ecdsa-signers, dvn-a4fe5a5b-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

PENGU is a LayerZero token, minted on messages from Abstract. One counts once four verifiers sign it with ECDSA keys. With five keys, or two of the Safe that can first switch the verifiers, a quantum attacker mints PENGU at will, sends it home to Solana, and takes the 665.7 million locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x6418c0dd099a9fda397c766304cdd918233e8847#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Abstract through once four verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/run-1.txt), test keys in the verifiers' place mint 190,488,995 PENGU. Before, the supply was 190,488,995.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, Abstract, that takes three required verifiers and one of three optional ones: 0x589dedbd, 0xa4fe5a5b, 0xa59ba433, 0x06559ee3. Together they need five keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x0dbffc8a, a Safe that needs 2 of its 3 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 12,493 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x0dbffc8a04fa09c181d2412daf36008b4f30cf33
- Sourcify for 0x6418c0dd099a9fda397c766304cdd918233e8847: verified, name PudgyPenguinsOFT
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 190,488,995 PENGU; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Where forged PENGU can go: LayerZero's program on Solana locks 665.7 million PENGU in an account it owns (home-lock). A transfer home is a genuine message, so it needs no further key. The lock was read on 2 January 2027. The payout was not run.
- What it is worth: about $2.2 million at a market price that no feed here checks, and nobody could sell it at that price: the liquidity found on that chain was about $4.0 million. `value.usd` leaves it out, because our price list has no feed for it.
- Closing the routes: forged PENGU can also reach Solana through BNB Chain, Abstract, HyperEVM or chain 30416 (ways-home), so all five have to be cleared. 0x0dbffc8a can do it (route-owner, route-close). Then nothing can be sent or minted (close-all), honest PENGU included.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2026-12-30: confirmed for #6671 by a second reader, who reran the test on another node session: the supply minted again, one verifier short refused.
- 2027-01-02: names the PENGU locked on Solana that forged PENGU takes, and the route its team can close (#7391).
- 2027-01-02: the front counts the fewest forged keys by either path, the verifiers' or those that can switch them (#7194).
- 2027-01-02: the action closes every route (skylenet, #7452).

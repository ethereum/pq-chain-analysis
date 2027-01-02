---
id: listaoft-f9b24c93-dvn-mint
format: 2
title: "Forged bridge messages mint slisBNB without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf9b24c9364457ea85792179d285855753549ebaa"
  name: "ListaOFT"
  project: lista
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf9b24c9364457ea85792179d285855753549ebaa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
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
  source: "0xf9b24c9364457ea85792179d285855753549ebaa"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xf9b24c9364457ea85792179d285855753549ebaa"
  fn: "symbol()(string)"
  is: "slisBNB"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xf9b24c9364457ea85792179d285855753549ebaa"
  fn: "totalSupply()(uint256)"
  is: 9074156000000000000
  says: "the supply here is 9.074 slisBNB"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xf9b24c9364457ea85792179d285855753549ebaa"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000837cb07f6b8a98731856092457524ff37b25e7b3"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xf9b24c9364457ea85792179d285855753549ebaa", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000f9b24c9364457ea85792179d285855753549ebaa0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff40000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  says: "a message from BNB Chain counts with one required verifier, and two of 5 optional"
  for: [what, evidence-2, justification]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-3b0531eb"
  call: "0x3b0531eb02ab4ad72e7a531180beef9493a00dd2"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-d56e4eab"
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xf9b24c9364457ea85792179d285855753549ebaa"]
  is: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f9b24c9364457ea85792179d285855753549ebaa000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff40000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000f9b24c9364457ea85792179d285855753549ebaa000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff40000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd2000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, notes]
- id: "delegate-code"
  code: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
  is: "contract"
  says: "that account is a contract"
  for: [what, notes]
- id: "owner"
  call: "0xf9b24c9364457ea85792179d285855753549ebaa"
  fn: "owner()(address)"
  is: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
  says: "the owner, who sets the senders and the delegate"
  for: [what, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/MintersBelow28.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "timelock-proposer"
  call: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", 0]
  is: "0x08ae09467ff962af105c23775b9bc8eaa175d27f"
  says: "the timelock's one proposer is the Safe 0x08ae0946"
  for: [what, notes]
- id: "timelock-executor"
  call: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", 0]
  is: "0x08ae09467ff962af105c23775b9bc8eaa175d27f"
  says: "the timelock's one executor is the Safe 0x08ae0946"
  for: [what, notes]
- id: "timelock-delay"
  call: "0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61"
  fn: "getMinDelay()(uint256)"
  is: 86400
  says: "the timelock waits one day before an operation runs"
  for: [what, notes]
- id: "proposer-code"
  code: "0x08ae09467ff962af105c23775b9bc8eaa175d27f"
  is: "contract"
  says: "the proposer is a contract, a Safe"
  for: [notes]
- id: "proposer-threshold"
  call: "0x08ae09467ff962af105c23775b9bc8eaa175d27f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the proposer Safe needs 3 of its 6 owners"
  for: [what, notes]
- id: "proposer-owners"
  call: "0x08ae09467ff962af105c23775b9bc8eaa175d27f"
  fn: "getOwners()(address[])"
  is: ["0x3fc791a56f99da498dfddac14e4081737d9f4d07", "0x0cd8aef58e65c201835506291305f9529e7d1a12", "0x7b1184b1e0b58c16586bfdf4e410e7b72b8c7592", "0x2009337fd3f640768f07cdf1c28aa7f94ab396ff", "0x38a750e77038f35578e19c680c67a694241633e2", "0xab80a862ff1c4cc2eb694a79c6c6c2fe07a71f32"]
  says: "the six owners of the proposer Safe"
  for: [what, notes]
- id: "project"
  source: "0xf9b24c9364457ea85792179d285855753549ebaa"
  file: "contracts/oft/ListaOFT.sol"
  line: 10
  has: "contract ListaOFT"
  says: "the verified source names Lista in the token contract"
  for: [project]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5e2-622a-77ab-a89e-00083917df3d, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: the BNB Chain route needs three keys; the owner TimeLock's proposer Safe needs three, after one day; the switch passes from the timelock and is refused from another."
  claims: "8250e12326a7b6254fe5fee4fba52c8cd7448acbb4bc55ea89a7a53b20f8d879"
related: ["listaoft-f9b24c93-signed-shortcut-lost"]
---

## What happens

This contract is the LayerZero bridge of slisBNB: it mints slisBNB when a message from BNB Chain says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers three keys mints slisBNB at will.

## Evidence

- [Its code](https://etherscan.io/address/0xf9b24c9364457ea85792179d285855753549ebaa#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/run-1.txt), test keys in the verifiers' place mint 9.074 slisBNB, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain, BNB Chain; the route needs three keys (one required verifier with quorum 1, and two of five optional verifiers with quorum 1). Who can change it: 0xa18ae79a, the token's owner and delegate, is a TimeLock with a one-day delay; its proposer and executor is the Safe 0x08ae0946, which needs 3 of its 6 owners, so three keys can switch the verifiers after the delay.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,767 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xa18ae79aeda3e711e0cd64cfe1cd06402d400d61
- Sourcify for 0xf9b24c9364457ea85792179d285855753549ebaa: verified, name ListaOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Fewest keys: three. The BNB Chain route needs three; the owner TimeLock's proposer Safe (3 of 6 owners) also needs three, after its one-day delay.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader; the front names the fewest keys and who can switch the verifiers first (#7535).

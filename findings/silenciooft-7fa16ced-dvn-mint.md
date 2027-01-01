---
id: silenciooft-7fa16ced-dvn-mint
format: 2
title: "Forged bridge messages mint SLC without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x7fa16ced60019ade15edd0cdb03d689d557b6d1e"
  name: "SilencioOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7fa16ced60019ade15edd0cdb03d689d557b6d1e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x809e9fa94c4b39a2cb24691c9a69853fee4146bb"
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
  source: "0x7fa16ced60019ade15edd0cdb03d689d557b6d1e"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x7fa16ced60019ade15edd0cdb03d689d557b6d1e"
  fn: "symbol()(string)"
  is: "SLC"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x7fa16ced60019ade15edd0cdb03d689d557b6d1e"
  fn: "totalSupply()(uint256)"
  is: 146727033697155000000000000
  says: "the supply here is 146,727,033 SLC"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x7fa16ced60019ade15edd0cdb03d689d557b6d1e"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x0000000000000000000000006bd83abc39391af1e24826e90237c4bd3468b5d2"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x7fa16ced60019ade15edd0cdb03d689d557b6d1e", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000007fa16ced60019ade15edd0cdb03d689d557b6d1e00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-06559ee3"
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x7fa16ced60019ade15edd0cdb03d689d557b6d1e"]
  is: "0x809e9fa94c4b39a2cb24691c9a69853fee4146bb"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007fa16ced60019ade15edd0cdb03d689d557b6d1e000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x809e9fa94c4b39a2cb24691c9a69853fee4146bb"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000007fa16ced60019ade15edd0cdb03d689d557b6d1e000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x809e9fa94c4b39a2cb24691c9a69853fee4146bb"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x809e9fa94c4b39a2cb24691c9a69853fee4146bb"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 6 owners"
  for: [notes]
- id: "owner"
  call: "0x7fa16ced60019ade15edd0cdb03d689d557b6d1e"
  fn: "owner()(address)"
  is: "0x809e9fa94c4b39a2cb24691c9a69853fee4146bb"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/MintersBelow2.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0x809e9fa94c4b39a2cb24691c9a69853fee4146bb"
  fn: "getOwners()(address[])"
  is: ["0xa729a97cb9f716242dac7c072ffc30100f8a3cb1", "0xd1fc4ee69888a521f647bf746269ab947ce1de6d", "0x1a155e027cdae85907efcb869f51d73cbe023f16", "0xc5942255077497f5c11356904c3c27038d00646e", "0x7f6f4252652c64aa0a14514565ea0c28c9b5b3bb", "0x042a46d89afde616fd7355295a9969b30adc658e"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0xa729a97cb9f716242dac7c072ffc30100f8a3cb1"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0xd1fc4ee69888a521f647bf746269ab947ce1de6d"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0x1a155e027cdae85907efcb869f51d73cbe023f16"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-4"
  code: "0xc5942255077497f5c11356904c3c27038d00646e"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-5"
  code: "0x7f6f4252652c64aa0a14514565ea0c28c9b5b3bb"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-6"
  code: "0x042a46d89afde616fd7355295a9969b30adc658e"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "home-peer"
  call: "0x7fa16ced60019ade15edd0cdb03d689d557b6d1e"
  fn: "peers(uint32)(bytes32)"
  args: [30302]
  is: "0x0000000000000000000000007fa16ced60019ade15edd0cdb03d689d557b6d1e"
  says: "the contract on peaq that this one sends to"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d130515743b22f79ae1f9d187b0d36dbf94774ed/minter-homes/README.md"
  says: "the contract on peaq locks 12.9 billion SLC and pays all of it out on a genuine message from here"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SLC: three verifiers, four keys; a 3-of-6 Safe of keys can switch them; the run mints the supply again; peaq's contract pays out its locked tokens"
  claims: "9bf2f0017603c004db40afd22c45b5d707d8a0831855eec8023fa5f3abe5612d"
related: []
---

## What happens

This contract is the LayerZero bridge of SLC: it mints SLC when a message from Base says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers four keys mints SLC at will. Sent home to peaq, they release the 12.9 billion SLC locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x7fa16ced60019ade15edd0cdb03d689d557b6d1e#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Base through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt), test keys in the verifiers' place mint 146,727,033 SLC, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 3 chains; the run uses Base. Who can change it: 0x809e9fa9, a Safe that needs 3 of 6 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,492 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x809e9fa94c4b39a2cb24691c9a69853fee4146bb
- Sourcify for 0x7fa16ced60019ade15edd0cdb03d689d557b6d1e: verified, name SilencioOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: three keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the four keys the verifiers need.
- Where forged SLC can go: its home contract on peaq locks 12.9 billion SLC and pays out to whoever sends SLC home. That message is genuine, so no further key is needed (home, read on that chain on 1 January 2027). So a forger takes the originals too, not only new tokens.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the shorter way in (#7379).

---
id: wgc-oft-c53ac243-dvn-mint
format: 2
title: "Forged bridge messages mint WGC without backing"
status: candidate
severity: HIGH
justification: "Forged verifier keys mint at will and dilute holders; with no owner or delegate, nobody can switch its verifiers."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  name: "WGC_OFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc53ac24320e3a54c7211e4993c8095078a0cb3cf#code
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
action: "Move holders to a new token, or ask LayerZero to add a post-quantum verifier to its default optional set once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  fn: "symbol()(string)"
  is: "WGC"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  fn: "totalSupply()(uint256)"
  is: 8962292432127
  says: "the supply here is 8,962,292 WGC"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000c53ac24320e3a54c7211e4993c8095078a0cb3cf"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc53ac24320e3a54c7211e4993c8095078a0cb3cf", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c53ac24320e3a54c7211e4993c8095078a0cb3cf0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"]
  is: "0x0000000000000000000000000000000000000000"
  says: "no delegate is set at the endpoint, so nobody may change the library or the verifiers"
  for: [justification, action, notes]
- id: "owner"
  call: "0xc53ac24320e3a54c7211e4993c8095078a0cb3cf"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the owner is 0x0, so nobody can name a delegate"
  for: [justification, action, notes]
- id: "app-config"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x39e3f938000000000000000000000000c53ac24320e3a54c7211e4993c8095078a0cb3cf0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the app's own setting names its required verifiers; a count of 0 leaves its optional verifiers to LayerZero's default"
  for: [justification, action, notes]
- id: "uln-default"
  source: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  file: "contracts/uln/UlnBase.sol"
  line: 100
  has: "if (customConfig.optionalDVNCount == DEFAULT) {"
  says: "the library uses its default for a part the app left at 0"
  for: [action, notes]
- id: "lib-owner"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  fn: "owner()(address)"
  is: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  says: "the library's owner, who sets its defaults: shared infrastructure, not the app's administration"
  for: [action, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/MintersBelow31.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: peers-read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f10760fce20ca8e769f9753f1e58feb1a1d3d7ae/message-minters-below-32/wgc-peers.md"
  says: "30 of its 35 peers burn and mint (token() is the peer itself, balance 0); Aptos, Solana, Lyra, Lisk and Swell are not read"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is the LayerZero bridge of WGC: it mints WGC when a message from BNB Chain says so. The message counts once one verifier has signed it with two ECDSA keys. A quantum attacker who recovers two keys mints WGC at will.

## Evidence

- [Its code](https://etherscan.io/address/0xc53ac24320e3a54c7211e4993c8095078a0cb3cf#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt), test keys in the verifiers' place mint 8,962,292 WGC, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 35 chains; the run uses BNB Chain. Who can change it: nobody on the app's side. Its owner is 0x0 and no delegate is set at the endpoint, so nobody can call setConfig, setReceiveLibrary or setDelegate. The receive library and its required verifiers are its own setting; its optional verifiers follow LayerZero's default, which the library's owner 0xbe010a7e could extend with a post-quantum verifier once one exists.

Rating: a forged mint creates new units, so the loss falls on holders by dilution and on whoever buys the minted tokens. Nothing in the token's administration can change the verifiers. LayerZero's default is shared infrastructure, not the token's administration, so it is no fix (census, 2027-01-02): HIGH.

### Checks

- eth_getCode at block 26,740,000: 12,467 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xc53ac24320e3a54c7211e4993c8095078a0cb3cf: verified, name WGC_OFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Peers on other chains (record: check peers-read), read with public RPCs on 2027-01-02: 30 of the 35 peers are contracts whose token() is themselves with a balance of 0, so they burn and mint and hold no escrow. Aptos and Solana (not EVM) and Lyra, Lisk and Swell (no public RPC answered) are not read.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: HIGH, step 3: a shared-infrastructure setting is not a fix (census, 2027-01-02).
- 2027-01-02: peers on other chains read for the home-lockbox rule (#7524): no EVM peer read escrows the token; five peers are a question.

### Questions

- Is any of the peers on Aptos, Solana, Lyra, Lisk or Swell a lockbox holding real WGC? Nothing here reads them. If one is, forged tokens minted here and sent there redeem it, which makes this CRITICAL by the home-lockbox rule (#7524).

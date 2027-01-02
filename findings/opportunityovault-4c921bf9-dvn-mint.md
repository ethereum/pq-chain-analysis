---
id: opportunityovault-4c921bf9-dvn-mint
format: 2
title: "Forged bridge messages mint oVault without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140"
  name: "OpportunityOVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf23d535a88ebf8faf018b64cdeb1d27c8414dc69"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140"
  file: "lib/LayerZero-v2/packages/layerzero-v2/evm/oapp/contracts/oft/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140"
  fn: "symbol()(string)"
  is: "oVault"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140"
  fn: "totalSupply()(uint256)"
  is: 1950356000000000000
  says: "the supply here is 1.95 oVault"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x0000000000000000000000009326c8ee831229e69faa0fee60c7c119bc3a5688"
  says: "a sender is set for Polygon, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140", 30109]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Polygon counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000004c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Polygon counts with one required verifier, no optional one"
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
  args: ["0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140"]
  is: "0xf23d535a88ebf8faf018b64cdeb1d27c8414dc69"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf23d535a88ebf8faf018b64cdeb1d27c8414dc69"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, evidence-2, notes]
- id: "delegate-code"
  code: "0xf23d535a88ebf8faf018b64cdeb1d27c8414dc69"
  is: "delegation"
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "that account is a key with an EIP-7702 delegation"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0xf23d535a88ebf8faf018b64cdeb1d27c8414dc69"
  min: 3407
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140"
  fn: "owner()(address)"
  is: "0xf23d535a88ebf8faf018b64cdeb1d27c8414dc69"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/MintersBelow11.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-target"
  code: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  is: "contract"
  says: "the EIP-7702 code the account runs; its call to the endpoint succeeds (switch)"
  for: [what, evidence-2, notes]
- id: "asset"
  call: "0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140"
  fn: "asset()(address)"
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "the vault's underlying asset is USDC"
  for: [what, notes]
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140"]
  is: 1000000
  says: "the vault holds 1 USDC"
  for: [what, notes]
- id: "redeem-rule"
  source: "0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140"
  file: "src/OpportunityOVault.sol"
  line: 257
  has: "function redeem(uint256 shares, address receiver, address owner)"
  says: "any share holder can redeem shares for the vault's USDC"
  for: [what, notes]
- id: "preview-redeem"
  call: "0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140"
  fn: "previewRedeem(uint256)(uint256)"
  args: [1000000000000000000]
  is: 994488
  says: "one forged share redeems for 0.994488 USDC"
  for: [what, notes]
- id: "deposit-tx"
  tx: "0x9bc3ecdefdad64eab80e02bae02ab5a26d6142114bc9c601c20a6d3132f40fa0"
  says: "a plain account deposited 1 USDC into the vault"
  for: [whose, notes]
- id: "depositor-key"
  code: "0xc5ec166c532385709b0ac6d93a9b85602bedf9c2"
  is: "empty"
  says: "the depositor is a plain key"
  for: [whose, notes]
- id: "depositor-shares"
  call: "0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc5ec166c532385709b0ac6d93a9b85602bedf9c2"]
  is: 1000000000000000000
  says: "the depositor holds the vault's 1 share"
  for: [whose, notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/d01a8ffd56b17bedf1bb54ef3d8485d392e35589/minter-homes-7411/README.md"
  says: "on Polygon the other end is OV-OFT, which mints and burns and holds none; nothing is locked"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d444-df43-7447-9ae5-19ef0bb62391, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Polygon needs two verifier keys, or one forged key of the delegate 0xf23d535a (EIP-7702), which can switch the verifiers first; minted oVault redeems for the vault's 1 USDC."
  claims: "938cb5635ddabee70913595b07b2bd5a29473c20442ddc1d9ce15b724526c79f"
related: []
---

## What happens

This LayerZero bridge mints oVault when a message from Polygon says so. Two forged verifier keys on the route from Polygon are enough, or one forged key of the delegate 0xf23d535a, a single key, which can switch the verifiers first. Either way they redeem in its own vault for the 1 USDC held there.

## Evidence

- [Its code](https://etherscan.io/address/0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140#code) mints whatever amount a delivered message states.
- [One key](https://etherscan.io/address/0xf23d535a88ebf8faf018b64cdeb1d27c8414dc69) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Polygon through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt), test keys in the verifiers' place mint 1.95 oVault, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain, Polygon. Who can change it: 0xf23d535a, a key with an EIP-7702 delegation that has sent 3,407 transactions, sets the verifiers and is also the owner; its account runs an EIP-7702 delegator (delegate-target).

A shorter way in: the account's own key can name other verifiers at once (switch). That is fewer than the two keys the verifiers need.

The bridge mint is the library's `_credit` (OFT.sol line 85); the vault does not override it, and its ERC-4626 limits do not apply to it. No cap, pause or rate limit. Any share holder can redeem shares for the vault's USDC (redeem-rule). The vault held 1 USDC at the block (usdc), and one share redeems for 0.994488 USDC (preview-redeem), so forged shares can take it.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 19,110 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xf23d535a88ebf8faf018b64cdeb1d27c8414dc69
- Sourcify for 0x4c921bf9dfa88ef92c86c17ce5a30e9bb3b0a140: verified, name OpportunityOVault
- value at block 26,740,000: 0.00 ETH + 1 priced token = $1
- `value.usd` is what the contract holds; the run minted the supply again, not measured.
- Refused in the run: the same message with one verifier missing.
- Routes read at block 26,740,000: Polygon is the only chain with a sender; its one verifier needs two keys.
- Fewest keys: two, through Polygon (verifiers, quorum-589dedbd); the delegate 0xf23d535a needs one key, fewer than that (delegate, switch).
- Whose money: the $1 is 1 USDC a plain account 0xc5ec166c deposited for itself (deposit-tx, depositor-key); it holds the 1 share (depositor-shares); it is read as the depositor's.
- Guards: no cap, pause or rate limit on the bridge mint; the vault's ERC-4626 limits do not apply.
- Where forged oVault can go: redeemed in the vault for the 1 USDC it holds (redeem-rule, usdc, preview-redeem); on Polygon the other end mints (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the actors behind the delegate, the mint guards, the vault's redemption path and where forged oVault can go (#7428).
- 2027-01-02: every open route read; the named route needs the fewest keys (#7428).
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).

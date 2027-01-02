---
id: worldshardsoft-6efe65c2-dvn-mint
format: 2
title: "Forged bridge messages mint SHARDS without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens; MEDIUM while the team account that switches verifiers controls the home release."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x6efe65c2426b51e9aa0427b96c313e5d8715fd06"
  name: "WorldShardsOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6efe65c2426b51e9aa0427b96c313e5d8715fd06#code
  proxy_of: "0x3732015ccaaa6f86f43ab7fe5ddbceeadbcc5d07"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2d7f74ec61e8d4d70f54fa61222676da02b1a29f"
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
  source: "0x3732015ccaaa6f86f43ab7fe5ddbceeadbcc5d07"
  file: "@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x6efe65c2426b51e9aa0427b96c313e5d8715fd06"
  fn: "symbol()(string)"
  is: "SHARDS"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x6efe65c2426b51e9aa0427b96c313e5d8715fd06"
  fn: "totalSupply()(uint256)"
  is: 2243344862219562000000000000
  says: "the supply here is 2,243,344,862 SHARDS"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x6efe65c2426b51e9aa0427b96c313e5d8715fd06"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000006efe65c2426b51e9aa0427b96c313e5d8715fd06"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x6efe65c2426b51e9aa0427b96c313e5d8715fd06", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000006efe65c2426b51e9aa0427b96c313e5d8715fd060000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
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
  args: ["0x6efe65c2426b51e9aa0427b96c313e5d8715fd06"]
  is: "0xdf00f45fae7dd4a19b3709fee483347477af68d4"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006efe65c2426b51e9aa0427b96c313e5d8715fd06000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xdf00f45fae7dd4a19b3709fee483347477af68d4"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000006efe65c2426b51e9aa0427b96c313e5d8715fd06000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xdf00f45fae7dd4a19b3709fee483347477af68d4"
  is: "contract"
  says: "that account is a contract"
  for: [what, evidence-2, justification, action, notes]
- id: "delegate-threshold"
  call: "0xdf00f45fae7dd4a19b3709fee483347477af68d4"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "it is a Safe that needs 3 of its 5 owners"
  for: [what, evidence-2, justification, action, notes]
- id: "owner"
  call: "0x6efe65c2426b51e9aa0427b96c313e5d8715fd06"
  fn: "owner()(address)"
  is: "0xdf00f45fae7dd4a19b3709fee483347477af68d4"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/MintersBelow27.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/routes.txt"
  says: "every chain with a peer set, the verifiers each needs and their keys, and who can switch them"
  for: [what, evidence-2, justification, notes]
- id: "routes-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/lz2routes.py"
  says: "the script that read them"
  for: [notes]
- id: "peers-held"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/peers.md"
  says: "what each peer on another EVM chain holds of its token"
  for: [notes]
- id: "home-reads"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/home-reads.txt"
  says: "the contract on BNB Chain locks 2,243,344,862 SHARDS, is set back to this one, and is owned by 0xdf00f45f"
  for: [what, notes]
- id: "home-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/homeread.py"
  says: "the script that read it, with its calls"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5d4-447e-70b9-86b6-7ea9fe4868e6, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint at OFT source line; 2 keys on BNB Chain, fewer than the 3-of-5 Safe; switch passes from Safe, refused elsewhere; SHARDS unpriced"
  claims: "e638cb362d7a2c5fb54fd3f36ac7b00b71077b43569296084fbef3beb6371cad"
related: []
---

## What happens

This contract is the LayerZero bridge of SHARDS: it mints SHARDS when a message from BNB Chain says so. Two forged verifier keys are enough. Sent home to BNB Chain, the tokens release the 2.24 billion SHARDS locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x3732015ccaaa6f86f43ab7fe5ddbceeadbcc5d07#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/run-1.txt), test keys in the verifiers' place mint 2,243,344,862 SHARDS, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94.

A sender is set for one chain, BNB Chain; its one verifier needs two keys (routes). Who can change it: 0xdf00f45f, a Safe that needs 3 of 5 owners, sets the verifiers (switch; refused from another account): more keys than the route's two.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x3732015ccaaa6f86f43ab7fe5ddbceeadbcc5d07
- EIP-1967 admin slot at block 26,740,000: 0x2d7f74ec61e8d4d70f54fa61222676da02b1a29f
- Sourcify for 0x6efe65c2426b51e9aa0427b96c313e5d8715fd06: verified, name TransparentUpgradeableProxy
- Sourcify for 0x3732015ccaaa6f86f43ab7fe5ddbceeadbcc5d07: verified, name WorldShardsOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Every v2 chain id of LayerZero's metadata read for a peer (routes): 30102 only.
- Where forged SHARDS can go: the contract on BNB Chain that this one sends to (peer) locks 2,243,344,862 SHARDS, the whole supply here, and pays them out on a genuine message from here (home-reads, read on that chain on 2 January 2027). Its owner there is 0xdf00f45f, the same Safe address that switches the verifiers here (delegate), with the same five owners, though there it needs only one of them. No market for that token on BNB Chain was found, so its price is not checked, and it is not established that the lock holds more than $1M: `value.basis` stays held.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5d4-447e-70b9-86b6-7ea9fe4868e6 (#7531): every open route read; the front names the route's two keys (#7194).
- 2027-01-02: MEDIUM kept, step 2: the team's own account switches the verifiers and controls the home release (#7531, 8305243313; #7194, 8295541869).

---
id: oftburnselfmint-e0f9483d-dvn-mint
format: 2
title: "Forged bridge messages mint CADC without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint unbacked tokens; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe0f9483de044b8e0c069a8561bdb580778854143"
  name: "OFTBurnSelfMint"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe0f9483de044b8e0c069a8561bdb580778854143#code
  proxy_of: "0x37cd012e768049da4426e5b401daca4461b4c107"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa959aed1c969895b1ac5233c6209e7c1d6c406e2"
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
  source: "0x37cd012e768049da4426e5b401daca4461b4c107"
  file: "node_modules/@layerzerolabs/oft-upgradeable-evm-contracts/contracts/extended/OFTBurnMintExtendedRBACUpgradeable.sol"
  line: 127
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "inflow"
  call: "0xe0f9483de044b8e0c069a8561bdb580778854143"
  fn: "getRateLimitUsages(uint256)(uint256,uint256,uint256,uint256)"
  args: [30109]
  is: [0, 1000000000000, 0, 115792089237316195423570985008687907853269984665640564039457584007913129639935]
  says: "from Polygon, the bridge itself sets no inbound limit"
  for: [what, notes]
- id: "token"
  call: "0xe0f9483de044b8e0c069a8561bdb580778854143"
  fn: "token()(address)"
  is: "0x49a6f6aeab68ea001beaa4815186eb22fbdccf2a"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0x49a6f6aeab68ea001beaa4815186eb22fbdccf2a"
  fn: "symbol()(string)"
  is: "CADC"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x49a6f6aeab68ea001beaa4815186eb22fbdccf2a"
  fn: "totalSupply()(uint256)"
  is: 63926489753
  says: "the supply here is 63,926 CADC"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xe0f9483de044b8e0c069a8561bdb580778854143"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x000000000000000000000000f004f8c27851f4f7123b974bf4d106a1aa5c0ef5"
  says: "a sender is set for Polygon, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe0f9483de044b8e0c069a8561bdb580778854143", 30109]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Polygon counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e0f9483de044b8e0c069a8561bdb580778854143000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c4000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  says: "a message from Polygon counts with two required verifiers, and one of 3 optional"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-c61af570"
  call: "0xc61af5706b80ca941a0aab1c7b3d7a953e4dd8c4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-06559ee3"
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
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
- id: "quorum-d56e4eab"
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xe0f9483de044b8e0c069a8561bdb580778854143"]
  is: "0x3f09aa24004082a1fa799517a6cb32233cb387fe"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e0f9483de044b8e0c069a8561bdb580778854143000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c4000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0x3f09aa24004082a1fa799517a6cb32233cb387fe"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e0f9483de044b8e0c069a8561bdb580778854143000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000007800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000c61af5706b80ca941a0aab1c7b3d7a953e4dd8c4000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x3f09aa24004082a1fa799517a6cb32233cb387fe"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0x3f09aa24004082a1fa799517a6cb32233cb387fe"
  min: 14
  says: "transactions it has sent"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e4881eb8e35f4e3c0739cc15daee63f46e6275ef/message-minters-below-9/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e4881eb8e35f4e3c0739cc15daee63f46e6275ef/message-minters-below-9/MintersBelow6.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "allowance-rule"
  source: "0xcdad8ba818bbe1c4de7329e896ccb15ce7ef887b"
  file: "contracts/v1/FiatTokenV1.sol"
  line: 120
  has: "require(_amount <= mintingAllowedAmount, \"FiatToken: mint amount exceeds minterAllowance\");"
  says: "the token refuses a mint above the minter's allowance"
  for: [what, notes]
- id: "allowance"
  call: "0x49a6f6aeab68ea001beaa4815186eb22fbdccf2a"
  fn: "minterAllowance(address)(uint256)"
  args: ["0xe0f9483de044b8e0c069a8561bdb580778854143"]
  is: 19999998900000
  says: "this bridge may still mint 19,999,998.9 CADC"
  for: [what, notes]
- id: "allowance-run"
  call: "0xe0f9483de044b8e0c069a8561bdb580778854143"
  data: "0x13137d65000000000000000000000000000000000000000000000000000000000000759d000000000000000000000000f004f8c27851f4f7123b974bf4d106a1aa5c0ef500000000000000000000000000000000000000000000000000000000000f4240010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000c73790010000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000c7379001000012309cd477200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  is: "0x"
  says: "a delivered message for all of that is accepted"
  for: [what, notes]
- id: "allowance-over"
  call: "0xe0f9483de044b8e0c069a8561bdb580778854143"
  data: "0x13137d65000000000000000000000000000000000000000000000000000000000000759d000000000000000000000000f004f8c27851f4f7123b974bf4d106a1aa5c0ef500000000000000000000000000000000000000000000000000000000000f4240010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000c73790010000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000c7379001000012309cd477210000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  reverts: true
  says: "one unit more is refused"
  for: [what, notes]
- id: "master-minter"
  call: "0x49a6f6aeab68ea001beaa4815186eb22fbdccf2a"
  fn: "masterMinter()(address)"
  is: "0x99b582c209b976ae05f8f1cb899285f5ab15cae2"
  says: "this account sets the allowance and names minters"
  for: [notes]
- id: "master-minter-key"
  code: "0x99b582c209b976ae05f8f1cb899285f5ab15cae2"
  is: empty
  says: "that account is a plain key"
  for: [notes]
- id: "admin-owner"
  call: "0xa959aed1c969895b1ac5233c6209e7c1d6c406e2"
  fn: "owner()(address)"
  is: "0xe3f572396aa7311b0bc20f2e4676e43abd95dd3c"
  says: "this account owns the proxy admin, so it can replace the code"
  for: [notes]
- id: "admin-owner-key"
  code: "0xe3f572396aa7311b0bc20f2e4676e43abd95dd3c"
  is: empty
  says: "that account is a plain key"
  for: [notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0f97c1a694d1c476e2b061293037118b04113f88/minter-homes-3/README.md"
  says: "the allowance run on each route, and what the other ends hold"
  for: [notes]
- id: run-one-key
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/run-one-key.txt"
  says: "the run on a fork: that account names itself the only verifier and a message it invented mints"
  for: [what, justification, notes]
- id: run-one-key-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/OneKey.t.sol"
  says: "the test that made it"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every re-runnable check holds at the block: three verifiers of four keys in all, and the token's allowance stops the mint at 19,999,998.9 CADC"
  claims: "b9609b190239191ecaac3e0c7a4369a9c2eda5d7ec9ff365a5b30bc7dc422052"
- who: "skylenet:T-01a2d574-8f2e-76a5-99cd-7219541d6875, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Front names the plain key 0x3f09aa24 as the one switch key; switch passes from it and reverts from another; three verifiers give four keys; the one-key run mints."
  claims: "abee6e2de74901a89127df6a011ddea7a1ba363abcf941420d722adf8e292626"
related: []
---

## What happens

This LayerZero bridge mints CADC on messages from Polygon. One counts once three verifiers sign it with ECDSA keys. With four keys, or just the plain key 0x3f09aa24, which can first switch the verifiers, a quantum attacker mints up to 19,999,998 CADC, what the token still lets this bridge mint.

## Evidence

- [Its code](https://etherscan.io/address/0x37cd012e768049da4426e5b401daca4461b4c107#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Polygon through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e4881eb8e35f4e3c0739cc15daee63f46e6275ef/message-minters-below-9/run-1.txt), test keys in the verifiers' place mint 63,926 CADC, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and, in its own `_credit`, applies the route's inbound limit (line 124) before it mints at OFTBurnMintExtendedRBACUpgradeable.sol line 127. From Polygon no inbound limit is switched on. The token itself bounds the amount: this bridge may still mint 19,999,998.9 CADC (allowance), and one unit more is refused (allowance-over). The master minter, a plain key, sets that.

Peers are set for 4 chains; the run uses Polygon. Who can change it: 0x3f09aa24, a plain account that has sent 14 transactions, sets the verifiers.

- Where forged CADC can go: nowhere that pays out something else, by the contracts. On Solana, Polygon, Arbitrum and Base the other ends mint too, and hold none locked (home). What the issuer redeems off chain was not read.
- A shorter way in: one plain ECDSA key is enough three times over: 0x3f09aa24 can name other verifiers (switch), 0xe3f57239 can replace this contract's code (admin-owner), and 0x99b582c2 can name another minter on the token (master-minter). The verifiers need four.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 858 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x37cd012e768049da4426e5b401daca4461b4c107
- EIP-1967 admin slot at block 26,740,000: 0xa959aed1c969895b1ac5233c6209e7c1d6c406e2
- Sourcify for 0xe0f9483de044b8e0c069a8561bdb580778854143: verified, name TransparentUpgradeableProxy
- Sourcify for 0x37cd012e768049da4426e5b401daca4461b4c107: verified, name OFTBurnSelfMint
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Fewest keys: one. 0x3f09aa24 can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: the token's mint allowance found and run to the edge, so "at will" is corrected to an amount; shorter ways in and the other ends added; confirmed for #7399.
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).

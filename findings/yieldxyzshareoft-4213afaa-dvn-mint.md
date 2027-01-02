---
id: yieldxyzshareoft-4213afaa-dvn-mint
format: 2
title: "Forged bridge messages mint stksmUSDCpf without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x4213afaacfb40ede65cf40cf87d22f7a9a6c8ebd"
  name: "YieldXyzShareOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4213afaacfb40ede65cf40cf87d22f7a9a6c8ebd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb35167ee98a193b34fefa9d012087ed4f0de2677"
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
  source: "0x4213afaacfb40ede65cf40cf87d22f7a9a6c8ebd"
  file: "@layerzerolabs/oft-evm-impl/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x4213afaacfb40ede65cf40cf87d22f7a9a6c8ebd"
  fn: "symbol()(string)"
  is: "stksmUSDCpf"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x4213afaacfb40ede65cf40cf87d22f7a9a6c8ebd"
  fn: "totalSupply()(uint256)"
  is: 1053007706634000000000000
  says: "the supply here is 1,053,007 stksmUSDCpf"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x4213afaacfb40ede65cf40cf87d22f7a9a6c8ebd"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x000000000000000000000000dcbe72b02bcefb80c8923a7d140a31b1cbbae38d"
  says: "a sender is set for Polygon, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x4213afaacfb40ede65cf40cf87d22f7a9a6c8ebd", 30109]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Polygon counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000004213afaacfb40ede65cf40cf87d22f7a9a6c8ebd000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Polygon counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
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
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x4213afaacfb40ede65cf40cf87d22f7a9a6c8ebd"]
  is: "0xb35167ee98a193b34fefa9d012087ed4f0de2677"
  says: "this account may change the verifiers"
  for: [justification, action, what, evidence-2]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004213afaacfb40ede65cf40cf87d22f7a9a6c8ebd000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb35167ee98a193b34fefa9d012087ed4f0de2677"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action, what, evidence-2]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000004213afaacfb40ede65cf40cf87d22f7a9a6c8ebd000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xb35167ee98a193b34fefa9d012087ed4f0de2677"
  is: "contract"
  says: "that account is a contract"
  for: [notes, what, evidence-2]
- id: "delegate-threshold"
  call: "0xb35167ee98a193b34fefa9d012087ed4f0de2677"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [notes, what, evidence-2]
- id: "owner"
  call: "0x4213afaacfb40ede65cf40cf87d22f7a9a6c8ebd"
  fn: "owner()(address)"
  is: "0xb35167ee98a193b34fefa9d012087ed4f0de2677"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/MintersBelow31.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/routes.txt"
  says: "every chain with a peer at the block, the verifiers each route needs and the fewest of their keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/rt.py"
  says: "the script that read them"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/README.md"
  says: "where forged stksmUSDCpf can go: the originals locked at the other end, paid to whoever sends the token home"
  for: [what, notes]
- id: "home-data"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/peers.txt"
  says: "what the other chains answered"
  for: [notes]
- id: "home-release"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/release.txt"
  says: "the lockbox pays what it locks on a message from this token, and refuses more"
  for: [notes]
- id: "send-home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/sendout.txt"
  says: "what is locked there can be sent from here"
  for: [notes]
- id: "safe-owners"
  call: "0xb35167ee98a193b34fefa9d012087ed4f0de2677"
  fn: "getOwners()(address[])"
  is: ["0x15775b23340c0f50e0428d674478b0e9d3d0a759", "0x6877bb79f680216bbdf01704939037f22193e771", "0xb94c3bc487542552fd1d2cac615a63f3342ff0fc"]
  says: "the Safe's owners"
  for: [what, notes]
- id: "signer-1-key"
  code: "0x15775b23340c0f50e0428d674478b0e9d3d0a759"
  is: "empty"
  says: "an owner of the Safe that is a plain key"
  for: [what, notes]
- id: "signer-1-sent"
  nonce: "0x15775b23340c0f50e0428d674478b0e9d3d0a759"
  min: 970
  says: "transactions that owner has sent, so its key has signed"
  for: [what, notes]
- id: "signer-2-key"
  code: "0xb94c3bc487542552fd1d2cac615a63f3342ff0fc"
  is: "empty"
  says: "an owner of the Safe that is a plain key"
  for: [what, notes]
- id: "signer-2-sent"
  nonce: "0xb94c3bc487542552fd1d2cac615a63f3342ff0fc"
  min: 26
  says: "transactions that owner has sent, so its key has signed"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each route needs 3 DVNs of quorum 1; the 2-of-3 Safe switches (refused elsewhere) and two plain-key owners have nonces 970 and 26; release.txt shows the Base lockbox pays its 3,577,711"
  claims: "11eb420bae08f6e68813e50fc3bb1336eb19c04bad79037f8e5c53dc610f1871"
related: []
---

## What happens

This LayerZero bridge mints stksmUSDCpf when a message from Polygon, Arbitrum or Base says so. Three forged verifier keys on each route are enough, or two forged keys of the Safe that can switch the verifiers first. Sent home to Base, forged stksmUSDCpf releases the 3.6 million shares locked there.

## Evidence

- [Its code](https://etherscan.io/address/0x4213afaacfb40ede65cf40cf87d22f7a9a6c8ebd#code) mints whatever amount a delivered message states.
- [A Safe](https://etherscan.io/address/0xb35167ee98a193b34fefa9d012087ed4f0de2677), two of whose owners suffice, may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Polygon through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt), test keys in the verifiers' place mint 1,053,007 stksmUSDCpf, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs (routes): Polygon, Arbitrum and Base: three keys. Who can change it: 0xb35167ee, a Safe that needs 2 of its 3 owners, sets the verifiers (switch; refused from another account). Two of its owners, 0x15775b23 and 0xb94c3bc4, are plain keys that have sent transactions (signer-1, signer-2).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,860 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xb35167ee98a193b34fefa9d012087ed4f0de2677
- Sourcify for 0x4213afaacfb40ede65cf40cf87d22f7a9a6c8ebd: verified, name YieldXyzShareOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes).
- Fewest keys: 3, through Polygon, Arbitrum and Base; the switch: two keys, fewer than any route needs.
- Runs: Polygon (run). Not run: a pause by the team.
- Where forged stksmUSDCpf can go: its lockbox on Base, 0x66f5498d, locks 3,577,711.44 stksmUSDCpf and pays them to whoever sends them home (home); a message for one unit more, from another sender or another caller is refused. Sending the whole supply here to Base passed (send-home). That message home is genuine, so no further key is needed.
- What it is worth: about $4 at a market price that no feed here checks, under $1 million, so `value.basis` stays `held`. `value.usd` leaves it out, because our price list has no feed for it.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7552): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194), and where forged tokens can go.

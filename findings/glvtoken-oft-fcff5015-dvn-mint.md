---
id: glvtoken-oft-fcff5015-dvn-mint
format: 2
title: "Forged bridge messages mint GM tokens of the ETH market without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens; MEDIUM while the team account that switches verifiers controls the home release."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xfcff5015627b8ce9ceaa7f5b38a6679f65fe39a7"
  name: "GlvToken_OFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfcff5015627b8ce9ceaa7f5b38a6679f65fe39a7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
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
  source: "0xfcff5015627b8ce9ceaa7f5b38a6679f65fe39a7"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xfcff5015627b8ce9ceaa7f5b38a6679f65fe39a7"
  fn: "symbol()(string)"
  is: "GM: ETH/USD [WETH-USDC]"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xfcff5015627b8ce9ceaa7f5b38a6679f65fe39a7"
  fn: "totalSupply()(uint256)"
  is: 112583860835000000000000
  says: "the supply here is 112,583 GM: ETH/USD [WETH-USDC]"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xfcff5015627b8ce9ceaa7f5b38a6679f65fe39a7"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000fcff5015627b8ce9ceaa7f5b38a6679f65fe39a7"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xfcff5015627b8ce9ceaa7f5b38a6679f65fe39a7", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000fcff5015627b8ce9ceaa7f5b38a6679f65fe39a70000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
  says: "a message from BNB Chain counts with two required verifiers, and one of 2 optional"
  for: [what, evidence-2, justification]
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
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xfcff5015627b8ce9ceaa7f5b38a6679f65fe39a7"]
  is: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000fcff5015627b8ce9ceaa7f5b38a6679f65fe39a7000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
  from: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000fcff5015627b8ce9ceaa7f5b38a6679f65fe39a7000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
  is: "contract"
  says: "that account is a contract"
  for: [what, evidence-2, justification, action, notes]
- id: "delegate-threshold"
  call: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "it is a Safe that needs 5 of its 8 owners"
  for: [what, evidence-2, justification, action, notes]
- id: "owner"
  call: "0xfcff5015627b8ce9ceaa7f5b38a6679f65fe39a7"
  fn: "owner()(address)"
  is: "0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d"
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
  says: "the contract on Arbitrum locks 150,019 GM: ETH/USD, is set back to this one, and is owned by 0x8d1d2e24"
  for: [what, notes]
- id: "home-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/97ee0a4326d75f45131579d18035b0177740de77/minter-routes-7531/homeread.py"
  says: "the script that read it, with its calls"
  for: [notes]
- id: "home-peer"
  call: "0xfcff5015627b8ce9ceaa7f5b38a6679f65fe39a7"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x000000000000000000000000fcff5015627b8ce9ceaa7f5b38a6679f65fe39a7"
  says: "the contract on Arbitrum that this one sends to"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Mint at OFT source line; 4 keys on any of 4 routes, Safe needs more signed owners; switch passes from Safe, refused elsewhere; Arbitrum lock ~$245k, basis held"
  claims: "47dd70520f3d2e993cd785e63ec0276b9a912ffb0c47bf2c12c6e932cc562513"
related: []
---

## What happens

This contract is the LayerZero bridge of a GMX market token, GM: ETH/USD [WETH-USDC]: it mints it when a message from one of four chains says so. Four forged verifier keys on any route are enough. Sent home to Arbitrum, the tokens release the 150,019 locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xfcff5015627b8ce9ceaa7f5b38a6679f65fe39a7#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/run-1.txt), test keys in the verifiers' place mint 112,583 GM: ETH/USD [WETH-USDC], the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 4 chains, BNB Chain, Arbitrum (30110), Base (30184) and Berachain (30362); each asks for two required verifiers and one of two optional ones, four keys (routes). The run uses BNB Chain. Who can change it: 0x8d1d2e24, a Safe that needs 5 of 8 owners, sets the verifiers (switch; refused from another account). Only four of its owners have sent a transaction (routes), so it is no shorter way in.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,543 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x8d1d2e24ec641edc6a1ebe0f3ae7af0ebc573e0d
- Sourcify for 0xfcff5015627b8ce9ceaa7f5b38a6679f65fe39a7: verified, name GlvToken_OFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Every v2 chain id of LayerZero's metadata read for a peer (routes): 30102, 30110, 30184 and 30362. The peers on BNB Chain, Base and Berachain burn and mint and hold none (peers-held).
- Where forged GM can go: the contract on Arbitrum that this one sends to (home-peer) locks 150,019 GM: ETH/USD and pays them out on a genuine message from here (home-reads, read on that chain on 2 January 2027). Its owner there is 0x8d1d2e24, the same Safe address that switches the verifiers here (delegate), 5 of 8 owners there too. What it is worth: about $245,000 at the value of GMX's pool, which no feed here checks; under $1M, so `value.basis` stays held.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5d4-447e-70b9-86b6-7ea9fe4868e6 (#7531): every open route read; the front names the route's four keys (#7194).
- 2027-01-02: MEDIUM kept, step 2: the team's own account switches the verifiers and controls the home release (#7531, 8305243313; #7194, 8295541869).

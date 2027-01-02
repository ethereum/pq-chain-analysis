---
id: gulloft-ab5bff30-dvn-mint
format: 2
title: "Forged bridge messages mint GULL without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens; MEDIUM while the team account that switches verifiers controls the home release."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xab5bff303312e24dc77bb71a451343f9feb20093"
  name: "GullOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab5bff303312e24dc77bb71a451343f9feb20093#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x37bd1bfc55d7337746fa9d8635488f74a7b62512"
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
  source: "0xab5bff303312e24dc77bb71a451343f9feb20093"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 84
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xab5bff303312e24dc77bb71a451343f9feb20093"
  fn: "symbol()(string)"
  is: "GULL"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xab5bff303312e24dc77bb71a451343f9feb20093"
  fn: "totalSupply()(uint256)"
  is: 42409198174501000000000000
  says: "the supply here is 42,409,198 GULL"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xab5bff303312e24dc77bb71a451343f9feb20093"
  fn: "peers(uint32)(bytes32)"
  args: [30217]
  is: "0x000000000000000000000000617f1536dafd893994b9f51381f78875c86d2e95"
  says: "a sender is set for Manta, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xab5bff303312e24dc77bb71a451343f9feb20093", 30217]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Manta counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000ab5bff303312e24dc77bb71a451343f9feb200930000000000000000000000000000000000000000000000000000000000007609"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Manta counts with one required verifier, no optional one"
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
  args: ["0xab5bff303312e24dc77bb71a451343f9feb20093"]
  is: "0x37bd1bfc55d7337746fa9d8635488f74a7b62512"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ab5bff303312e24dc77bb71a451343f9feb20093000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076090000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x37bd1bfc55d7337746fa9d8635488f74a7b62512"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000ab5bff303312e24dc77bb71a451343f9feb20093000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076090000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x37bd1bfc55d7337746fa9d8635488f74a7b62512"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, justification, action, notes]
- id: "delegate-sent"
  nonce: "0x37bd1bfc55d7337746fa9d8635488f74a7b62512"
  min: 25
  says: "transactions it has sent"
  for: [what, evidence-2, justification, action, notes]
- id: "owner"
  call: "0xab5bff303312e24dc77bb71a451343f9feb20093"
  fn: "owner()(address)"
  is: "0x37bd1bfc55d7337746fa9d8635488f74a7b62512"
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
  says: "the contract on Manta locks 42,409,198 GULL, is set back to this one, and is owned by 0x37bd1bfc"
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
  note: "tools/verify_card.py, another model, from --prepare: Mint at OFT source line; 2 keys on Manta, or the delegate's one plain key (nonce check); switch passes from it, refused elsewhere; Manta lock ~$5.6k"
  claims: "acae0eae281cf62221caa74fa1e1e75d2f681a2d77210bd84a00827f4d3546d2"
related: ["gulloft-ab5bff30-signed-shortcut-lost"]
---

## What happens

This contract is the LayerZero bridge of GULL: it mints GULL when a message from Manta says so. Two forged verifier keys are enough, or one forged key of the delegate, which can switch the verifiers first. Sent home to Manta, the tokens release the 42.4 million GULL locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xab5bff303312e24dc77bb71a451343f9feb20093#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0x37bd1bfc55d7337746fa9d8635488f74a7b62512) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Manta through once one verifier signs it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/309d908d95d07b9f3ac728f577592f60364aed05/message-minters-below-27/run-1.txt), test keys in the verifiers' place mint 42,409,198 GULL, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 84.

A sender is set for one chain, Manta; its one verifier needs two keys (routes). Who can change it: 0x37bd1bfc, the delegate and owner, a plain key that has sent 25 transactions, sets the verifiers (switch; refused from another account). That is one key, fewer than the route's two.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 15,667 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x37bd1bfc55d7337746fa9d8635488f74a7b62512
- Sourcify for 0xab5bff303312e24dc77bb71a451343f9feb20093: verified, name GullOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Every v2 chain id of LayerZero's metadata read for a peer (routes): 30217 only.
- Where forged GULL can go: the contract on Manta that this one sends to (peer) locks 42,409,198 GULL, the whole supply here, and pays them out on a genuine message from here (home-reads, read on that chain on 2 January 2027). Its owner there is 0x37bd1bfc, the same key that switches the verifiers here (delegate). What it is worth: about $5,600 at a market price that no feed here checks; under $1M, so `value.basis` stays held.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5d4-447e-70b9-86b6-7ea9fe4868e6 (#7531): every open route read; the front names the delegate's one key (#7194).
- 2027-01-02: MEDIUM kept, step 2: the team's own account switches the verifiers and controls the home release (#7531, 8305243313; #7194, 8295541869).

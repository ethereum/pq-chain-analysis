---
id: mellowoft-e42215bd-dvn-mint
format: 2
title: "Forged bridge messages mint 0G OFT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe42215bd71e190b3864267569c2f66077260eae4"
  name: "MellowOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe42215bd71e190b3864267569c2f66077260eae4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfc7350b0d7a358db58875148faf3bdeaafc82911"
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
  source: "0xe42215bd71e190b3864267569c2f66077260eae4"
  file: "lib/devtools/packages/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xe42215bd71e190b3864267569c2f66077260eae4"
  fn: "symbol()(string)"
  is: "0G OFT"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xe42215bd71e190b3864267569c2f66077260eae4"
  fn: "totalSupply()(uint256)"
  is: 14607513865395000000000000
  says: "the supply here is 14,607,513 0G OFT"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xe42215bd71e190b3864267569c2f66077260eae4"
  fn: "peers(uint32)(bytes32)"
  args: [30388]
  is: "0x00000000000000000000000028ecbdbf7aa257a42d786409c7a27b9ce92aa1ff"
  says: "a sender is set for 0G, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe42215bd71e190b3864267569c2f66077260eae4", 30388]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from 0G counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e42215bd71e190b3864267569c2f66077260eae400000000000000000000000000000000000000000000000000000000000076b4"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from 0G counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xe42215bd71e190b3864267569c2f66077260eae4"]
  is: "0xfc7350b0d7a358db58875148faf3bdeaafc82911"
  says: "this account may change the verifiers"
  for: [justification, action, what, evidence-2]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e42215bd71e190b3864267569c2f66077260eae4000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076b40000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xfc7350b0d7a358db58875148faf3bdeaafc82911"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action, what, evidence-2]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e42215bd71e190b3864267569c2f66077260eae4000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076b40000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xfc7350b0d7a358db58875148faf3bdeaafc82911"
  is: "contract"
  says: "that account is a contract"
  for: [notes, what, evidence-2]
- id: "delegate-threshold"
  call: "0xfc7350b0d7a358db58875148faf3bdeaafc82911"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 4 owners"
  for: [notes, what, evidence-2]
- id: "owner"
  call: "0xe42215bd71e190b3864267569c2f66077260eae4"
  fn: "owner()(address)"
  is: "0xfc7350b0d7a358db58875148faf3bdeaafc82911"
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
  says: "where forged 0G OFT can go: the originals locked at the other end, paid to whoever sends the token home"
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
  call: "0xfc7350b0d7a358db58875148faf3bdeaafc82911"
  fn: "getOwners()(address[])"
  is: ["0x1b2354dd55d885449c3fb8516d44c4190e631414", "0x86e2b654074d32d45ecd5a37fa016430d621b48a", "0x4b0dc9814e88fa0d9fa4ff480c125e6a18efdc72", "0xfa47c17e9d2bccd30c59bdd4811d5019c3c728b2"]
  says: "the Safe's four owners"
  for: [what, evidence-2, notes]
- id: "safe-nonce"
  call: "0xfc7350b0d7a358db58875148faf3bdeaafc82911"
  fn: "nonce()(uint256)"
  is: 5
  says: "the Safe has run five transactions, each carrying its owners' signatures"
  for: [what, evidence-2, notes]
- id: "safe-sigs"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/904ff2ec3be3778572bec402a01583526a6c267e/minter-homes-7552/safesigs.txt"
  says: "one of them carries ECDSA signatures of all four owners, so each owner's key has signed"
  for: [what, evidence-2, notes]
- id: "safe-sigs-script"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/904ff2ec3be3778572bec402a01583526a6c267e/minter-homes-7552/safesigs.py"
  says: "the script that recovered them"
  for: [notes]
- id: "safe-sigs-readme"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/904ff2ec3be3778572bec402a01583526a6c267e/minter-homes-7552/README.md"
  says: "how the signers were recovered"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: switch passes from 2-of-4 Safe 0xfc7350b0, refused elsewhere; safe-nonce 5 and safesigs.txt recover all 4 owners' ECDSA signatures on 0xdcb81b9c, so 2 keys beat the 3-key 0G route"
  claims: "b1e82beb6a76cd5a9c135fbe19a8c06922b61f6991fbdc2ac98e56520b25b02f"
related: []
---

## What happens

This LayerZero bridge mints 0G OFT when a message from 0G says so. Three forged verifier keys are enough, or two forged keys of the Safe that can switch the verifiers first. Sent home to 0G, forged 0G OFT releases the 14.6 million W0G locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xe42215bd71e190b3864267569c2f66077260eae4#code) mints whatever amount a delivered message states.
- [A Safe](https://etherscan.io/address/0xfc7350b0d7a358db58875148faf3bdeaafc82911), two of whose owners suffice, may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from 0G through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt), test keys in the verifiers' place mint 14,607,513 0G OFT, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs (routes): 0G: three keys. Who can change it: 0xfc7350b0, a Safe that needs 2 of its 4 owners, sets the verifiers (switch; refused from another account). Its owners have sent no transaction themselves, but the Safe has run five (safe-nonce), and the one at 0xdcb81b9c carries ECDSA signatures of all four (safe-owners, safe-sigs), so their keys have signed.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,244 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xfc7350b0d7a358db58875148faf3bdeaafc82911
- Sourcify for 0xe42215bd71e190b3864267569c2f66077260eae4: verified, name MellowOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes).
- Fewest keys: 3, through 0G; the switch: two keys of the Safe, fewer than the route.
- Runs: 0G (run). Not run: a pause by the team.
- Where forged 0G OFT can go: its lockbox on 0G, 0x28ecbdbf, locks 14,607,513.87 W0G and pays them to whoever sends 0G OFT home (home); a message for one unit more, from another sender or another caller is refused. Sending the whole supply here to 0G passed (send-home). That message home is genuine, so no further key is needed.
- What it is worth: about $880,000 at a market price that no feed here checks, under $1 million, so `value.basis` stays `held`. `value.usd` leaves it out, because our price list has no feed for it.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7552): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194), and where forged tokens can go.

---
id: contract-453095fc-signer-quorum
format: 2
title: "USDT vault pays anyone its validators' forgeable ECDSA signatures name"
status: confirmed
severity: CRITICAL
justification: "Forged validator keys empty the vault; nobody can change its code, its validators or their weights."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  name:
  project:
  label:
  code: "decompiled"
  code_url: "code/0xaeae05815629010f33d20730096eac1ad0e9360753d0a42f62dc131f1f01d40d.sol"
  proxy_of:
  copies: 3
  family: 643a74e6c4169d97a08938ed6a811316
  upgradeable: "no"
  admin: "0xecba1d33b889f66ad426535f970d1e033ba5c79c"
value:
  usd: 150746
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the validators sign the funds over to a new vault that checks post-quantum signatures."
evidence_level: bytecode
checks:
- id: "tvw"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "totalVoteWeight()(uint256)"
  is: "445000000"
  says: "total vote weight is 445,000,000"
  for:
  - what
  - evidence-1
- id: "half"
  bytecode: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  has: "6002600354811515610fc357fe5b04811115"
  says: "the summed weight of recovered signers must exceed totalVoteWeight (slot 3) divided by 2"
  for:
  - what
  - evidence-1
  - justification
- id: "wtx"
  tx: "0x3580dac3384dcfeebfc319bbdbed92d7d6bb603f9197f1131a88b2ffa0758bc0"
  to: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  ok: true
  says: "a real withdrawal by validator signatures succeeded"
  for:
  - evidence-2
- id: "owner"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "owner()(address)"
  is: "0xecba1d33b889f66ad426535f970d1e033ba5c79c"
  says: "the owner at the block"
  for:
  - notes
  - admin
- call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x453095fc585c5fda2756ed16990463038a6d8a17"]
  is: "149312462608"
  says: "the vault holds about 149,312 USDT"
  id: "bal"
  for:
  - what
  - evidence-3
  - whose
- id: "caller-is-payee"
  bytecode: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  has: "3373ffffffffffffffffffffffffffffffffffffffff16141515610c38"
  says: "the withdrawal compares the caller with the named recipient and reverts unless they are equal"
  for:
  - what
  - notes
  - justification
- id: "w0"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "voteWeight(address)(uint256)"
  args: ["0x8931622ac74bc681a71f487d2876f39b6656a1b9"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w1"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "voteWeight(address)(uint256)"
  args: ["0x094b8ca5a999732d1eb5be05fa879ed768b5a1fd"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w2"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "voteWeight(address)(uint256)"
  args: ["0x162bf73f67589c2f2963bb872d1b3624fe972a50"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w3"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "voteWeight(address)(uint256)"
  args: ["0x5a432590efa0e69bbe5e005f0275439be8bdf77d"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w4"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "voteWeight(address)(uint256)"
  args: ["0x113e5ddf16acab15b1a677136a25da4faab30ca0"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w5"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "voteWeight(address)(uint256)"
  args: ["0x34875a4539ff75f52f6189c9753bf663c79dcad2"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w6"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "voteWeight(address)(uint256)"
  args: ["0x3d5da9b05bc7b5ae0b71d9709f29e91e1b408b8f"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w7"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "voteWeight(address)(uint256)"
  args: ["0x11683984df6c4eb544c99222109fe6b350ff191a"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w8"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "voteWeight(address)(uint256)"
  args: ["0x5293d47154a7c7b08fdb950a2fa2a624a6b6b230"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w9"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "voteWeight(address)(uint256)"
  args: ["0x948761924cca06338b71efde1108a15808da3dea"]
  is: "40000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "w10"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "voteWeight(address)(uint256)"
  args: ["0xa933a35c87d988a9fc1fb49016bd876bf5dfc467"]
  is: "45000000"
  says: "validator weight"
  for:
  - what
  - justification
- id: "owner-code"
  code: "0xecba1d33b889f66ad426535f970d1e033ba5c79c"
  is: empty
  says: "the owner has no code"
  for:
  - notes
- id: "impl-slot"
  storage: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for:
  - justification
  - notes
- id: "no-upgrade"
  selector: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - justification
  - action
- id: "no-upgrade2"
  selector: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - justification
  - action
- id: "wbs"
  selector: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "withdrawBySigns(bytes20,address,address,uint256,address[],bytes32[],bytes32[],uint8[])"
  says: "the code has withdrawBySigns"
  for:
  - what
  - evidence-1
- id: "no-set-validator"
  selector: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "setValidator(address)"
  absent: true
  says: "no setValidator function in the code"
  for:
  - what
  - justification
- id: "no-set-weight"
  selector: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "setVoteWeight(address,uint256)"
  absent: true
  says: "no setVoteWeight function in the code"
  for:
  - what
  - justification
- id: "no-set-total"
  selector: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "setTotalVoteWeight(uint256)"
  absent: true
  says: "no setTotalVoteWeight function in the code"
  for:
  - what
  - justification
- id: "deposit-event"
  bytecode: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  has: "9abc03496c1032d5360782ca78af72ed77b086c26cb5a6a98b01178546795ec0"
  says: "the deposit functions emit DepositEvent"
  for:
  - whose
  - what
- id: "release-ok"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "withdrawBySigns(bytes20,address,address,uint256,address[],bytes32[],bytes32[],uint8[])()"
  args:
  - "0x4444444444444444444444444444444444444444"
  - "0x0000000000000000000000000000000000000000"
  - "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  - 1
  - ["0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"]
  - ["0x369ced634510b7526c4e6cf35941064b1acc216cc648d7e81196df1e1c2ac76d"]
  - ["0x532e2528ac31730d819b003717bb69f75a4d424fb056cfea4283e69e2219295a"]
  - [27]
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  override:
    "0x453095fc585c5fda2756ed16990463038a6d8a17":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x1bb56c6965069180500858efaaf2afe604915d0468a1e798ce91e68a19351cb4": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: ""
  says: "with a test key's signature and its weight set by stateDiff, withdrawBySigns pays the caller 1 wei"
  for:
  - what
  - justification
  - action
- id: "payout-reached"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "withdrawBySigns(bytes20,address,address,uint256,address[],bytes32[],bytes32[],uint8[])()"
  args:
  - "0x7878787878787878787878787878787878787878"
  - "0x0000000000000000000000000000000000000000"
  - "0xdac17f958d2ee523a2206206994597c13d831ec7"
  - 1
  - ["0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"]
  - ["0x8ec1d6bbe343ec243549320d06e9dfe4079f61e2bdb3afd3360d5ed9019e211f"]
  - ["0x7838a8bae0cb6de10aacc18c3b52e3c463d3d4e43a89db0790e10ca54db6c13f"]
  - [27]
  from: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  override:
    "0x453095fc585c5fda2756ed16990463038a6d8a17":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x1bb56c6965069180500858efaaf2afe604915d0468a1e798ce91e68a19351cb4": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with the signer's weight above half, the withdrawal reaches the ETH transfer to the recipient and reverts when the recipient rejects it"
  for:
  - what
  - justification
- id: "below-half"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "withdrawBySigns(bytes20,address,address,uint256,address[],bytes32[],bytes32[],uint8[])()"
  args:
  - "0x7878787878787878787878787878787878787878"
  - "0x0000000000000000000000000000000000000000"
  - "0xdac17f958d2ee523a2206206994597c13d831ec7"
  - 1
  - ["0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"]
  - ["0x8ec1d6bbe343ec243549320d06e9dfe4079f61e2bdb3afd3360d5ed9019e211f"]
  - ["0x7838a8bae0cb6de10aacc18c3b52e3c463d3d4e43a89db0790e10ca54db6c13f"]
  - [27]
  from: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  override:
    "0x453095fc585c5fda2756ed16990463038a6d8a17":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000003"
        "0x1bb56c6965069180500858efaaf2afe604915d0468a1e798ce91e68a19351cb4": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: ""
  says: "with weight 1 against total 3, the same call returns without paying"
  for:
  - what
  - justification
- id: "not-payee"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "withdrawBySigns(bytes20,address,address,uint256,address[],bytes32[],bytes32[],uint8[])()"
  args:
  - "0x4444444444444444444444444444444444444444"
  - "0x0000000000000000000000000000000000000000"
  - "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  - 1
  - ["0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"]
  - ["0x369ced634510b7526c4e6cf35941064b1acc216cc648d7e81196df1e1c2ac76d"]
  - ["0x532e2528ac31730d819b003717bb69f75a4d424fb056cfea4283e69e2219295a"]
  - [27]
  from: "0xd5A3E372E68a5b242Feb69d203A4f138Fd5Cf041"
  override:
    "0x453095fc585c5fda2756ed16990463038a6d8a17":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x1bb56c6965069180500858efaaf2afe604915d0468a1e798ce91e68a19351cb4": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "a caller that is not the named recipient reverts"
  for:
  - what
  - notes
- id: "replay"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "withdrawBySigns(bytes20,address,address,uint256,address[],bytes32[],bytes32[],uint8[])()"
  args:
  - "0xf97e113f6dc858912d1388e54c6dcc774525e68f"
  - "0x0000000000000000000000000000000000000000"
  - "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  - 1
  - ["0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"]
  - ["0x3efbe3af30c5cc3b71cb3926a85ab1c77da35965fce8678665c3a57de5995e14"]
  - ["0x4442d6ffa3fe7f5365f00e9373921b6cf13638b87013963742c26aefec86e604"]
  - [28]
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  override:
    "0x453095fc585c5fda2756ed16990463038a6d8a17":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x1bb56c6965069180500858efaaf2afe604915d0468a1e798ce91e68a19351cb4": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "a transaction id already used reverts"
  for:
  - notes
  - justification
- id: "dup-signers"
  call: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  fn: "withdrawBySigns(bytes20,address,address,uint256,address[],bytes32[],bytes32[],uint8[])()"
  args:
  - "0x6666666666666666666666666666666666666666"
  - "0x0000000000000000000000000000000000000000"
  - "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  - 1
  - ["0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57", "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"]
  - ["0x647f2672ffdab3113a3420db8c5d69f6a39c46559c121ce878bc53d745038f5b", "0x647f2672ffdab3113a3420db8c5d69f6a39c46559c121ce878bc53d745038f5b"]
  - ["0x3206d6cc7bb993597bd106cc044cb2548d4dad9cd46fa9f78163d0c957793170", "0x3206d6cc7bb993597bd106cc044cb2548d4dad9cd46fa9f78163d0c957793170"]
  - [27, 27]
  from: "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57"
  override:
    "0x453095fc585c5fda2756ed16990463038a6d8a17":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x1bb56c6965069180500858efaaf2afe604915d0468a1e798ce91e68a19351cb4": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "a signer listed twice reverts"
  for:
  - what
  - justification
- id: "logs-none"
  logs: "0x453095fc585c5fda2756ed16990463038a6d8a17"
  topic: "0x1f57a1c5b6fc2c932e07efa54e40446c010acc2e30e1d017e592b7d0f90bc8fc"
  from: 26000000
  to: 26700000
  count: 0
  says: "no WithdrawEvent in blocks 26,000,000 to 26,700,000"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-cbd3-7648-84eb-25b39702001e, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: 149,312 USDT held; withdrawBySigns pays when recovered signers' weight exceeds half of 445,000,000; weights, validators and code fixed (no setters, no proxy); a test-key withdrawal pays with its weight set."
  claims: "40783b626ceb1f1619d38f3f39d4d20de31e812ed6a413372abfcdedda58e8f6"
related:
- contract-453095fc-fixed-signer
---

## What happens

This vault holds 149,312 USDT. It pays the caller when validators with more than half of a fixed vote weight sign the withdrawal with ECDSA. A quantum attacker who derives six of their keys can sign withdrawals to itself until the vault is empty. No function changes the validators.

## Evidence

- [The code](code/0xaeae05815629010f33d20730096eac1ad0e9360753d0a42f62dc131f1f01d40d.sol) adds up the vote weight of the recovered signers and compares it with half of the total.
- [A withdrawal](https://etherscan.io/tx/0x3580dac3384dcfeebfc319bbdbed92d7d6bb603f9197f1131a88b2ffa0758bc0) went through on validator signatures.
- The vault holds [149,312 USDT](https://etherscan.io/address/0x453095fc585c5fda2756ed16990463038a6d8a17) at the block.

## Reviewer notes

### Mechanism

Unverified code. withdrawBySigns (0x3dc17a52) takes a 20-byte transaction id, token (address(0) for ETH), recipient, amount and signer, r, s, v arrays; it rejects a repeated signer, recovers each signer with ecrecover over keccak256(transaction id, token, recipient, amount), sums voteWeight of the recovered addresses and pays only when the sum exceeds totalVoteWeight / 2 (445,000,000: ten validators at 40,000,000 and one at 45,000,000; six suffice). The caller must be the recipient, the transaction id unused, the amount positive and the token not this contract. The owner can only transfer ownership; no function writes voteWeight (slot 2) or totalVoteWeight (slot 3), and there is no proxy or upgrade. The release path is live: no pause or end guard. The latest WithdrawEvent in the study's logs is at block 17,949,669 (August 2023), and there is no WithdrawEvent in blocks 26,000,000 to 26,700,000; nothing shows the validators still sign. Rated CRITICAL (exposure rubric, steps 2 and 4): the verification cannot change and users cannot move; with the validators not signing since 2023, the fix (a new vault the validators sign the funds to) cannot be counted on.

### Checks

- eth_getCode at block 26,700,000: 7,454 bytes; 3 addresses run this code.
- EIP-1967 implementation slot empty; no upgradeTo, upgradeToAndCall or setter selectors; not a proxy.
- owner() at block 26,700,000: 0xecba1d33b889f66ad426535f970d1e033ba5c79c (no code, nonce 456); the owner can only transfer ownership.
- Validator weights at the block: ten 40,000,000 and one 45,000,000; total 445,000,000.
- A test key's signature, with its weight set by stateDiff, reaches the ETH transfer; below half the same call returns without paying; a caller that is not the recipient, a used transaction id and a repeated signer revert.
- Sourcify and Etherscan for 0x453095fc585c5fda2756ed16990463038a6d8a17: not verified.
- Value at block 26,700,000: 0.35 ETH + 6 priced tokens = $150,746; deposits users made, and the owner has no withdrawal path.
- Ruled out: an owner path to the funds; an upgrade; a setter for the validators or weights; ERC-1271.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by second reading at block 26,700,000; CRITICAL kept (steps 2 and 4); checks added for the release path, threshold and setters.

---
id: contract-972eed35-admin-owner-keys
format: 2
title: "Six forged owner keys can take over WBTC's minting from this 6-of-10 wallet"
status: candidate
severity: MEDIUM
justification: "Six forged owner keys give any order, a new minter too; the owners can be replaced by post-quantum accounts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x972eed35781f09987a5c40f761f6a24623c570de"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x972eed35781f09987a5c40f761f6a24623c570de#code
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
action: "Replace the owners with post-quantum accounts that confirm by calling, and put a delay before WBTC's factory can be changed."
evidence_level: executed
checks:
- id: required
  call: "0x972eed35781f09987a5c40f761f6a24623c570de"
  fn: "required()(uint256)"
  is: 6
  says: "six owners must confirm"
  for: [what, evidence-1, justification, notes]
- id: owners
  call: "0x972eed35781f09987a5c40f761f6a24623c570de"
  fn: "getOwners()(address[])"
  is: ["0x512fce9b07ce64590849115ee6b32fd40ec0f5f3", "0x157b1e5ba2302308461f64a8606f2d5970df129e", "0xcbf19d8f01146e3ec89aed604485fabefa66b268", "0x65ce9dc44591d3b35c6c47b0a42baeb7191a9d11", "0xa9e777d56c0ad861f6a03967e080e767ad8d39b6", "0xd00e0079b8cab524f3fa20ea879a7736e512a5fc", "0x0940c5bcaae6e9fbd22e869c2a3cd7a21604ed8d", "0xd3a12abee178795b9ef94791168826933d9f08d4", "0xa2f5e57800da954be440fcafcb02bf2b3fb5adb7", "0x7e25156df6cfc563b5811ef7214d092e660483c8"]
  says: "of these ten"
  for: [what, evidence-1, action, notes]
- id: owner-1
  code: "0x512fce9b07ce64590849115ee6b32fd40ec0f5f3"
  is: empty
  says: "owner 1 has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-sent
  nonce: "0x512fce9b07ce64590849115ee6b32fd40ec0f5f3"
  is: 9949
  says: "owner 1 has sent transactions, so its public key is known"
  for: [evidence-1, notes]
- id: owner-2
  code: "0x157b1e5ba2302308461f64a8606f2d5970df129e"
  is: contract
  says: "owner 2 is a contract"
  for: [notes]
- id: owner-3
  code: "0xcbf19d8f01146e3ec89aed604485fabefa66b268"
  is: empty
  says: "owner 3 has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3-sent
  nonce: "0xcbf19d8f01146e3ec89aed604485fabefa66b268"
  is: 18
  says: "owner 3 has sent transactions, so its public key is known"
  for: [evidence-1, notes]
- id: owner-4
  code: "0x65ce9dc44591d3b35c6c47b0a42baeb7191a9d11"
  is: contract
  says: "owner 4 is a contract"
  for: [notes]
- id: owner-5
  code: "0xa9e777d56c0ad861f6a03967e080e767ad8d39b6"
  is: contract
  says: "owner 5 is a contract"
  for: [notes]
- id: owner-6
  code: "0xd00e0079b8cab524f3fa20ea879a7736e512a5fc"
  is: empty
  says: "owner 6 has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6-sent
  nonce: "0xd00e0079b8cab524f3fa20ea879a7736e512a5fc"
  is: 287
  says: "owner 6 has sent transactions, so its public key is known"
  for: [evidence-1, notes]
- id: owner-7
  code: "0x0940c5bcaae6e9fbd22e869c2a3cd7a21604ed8d"
  is: empty
  says: "owner 7 has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7-sent
  nonce: "0x0940c5bcaae6e9fbd22e869c2a3cd7a21604ed8d"
  is: 16
  says: "owner 7 has sent transactions, so its public key is known"
  for: [evidence-1, notes]
- id: owner-8
  code: "0xd3a12abee178795b9ef94791168826933d9f08d4"
  is: empty
  says: "owner 8 has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-8-sent
  nonce: "0xd3a12abee178795b9ef94791168826933d9f08d4"
  is: 3
  says: "owner 8 has sent transactions, so its public key is known"
  for: [evidence-1, notes]
- id: owner-9
  code: "0xa2f5e57800da954be440fcafcb02bf2b3fb5adb7"
  is: empty
  says: "owner 9 has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-9-sent
  nonce: "0xa2f5e57800da954be440fcafcb02bf2b3fb5adb7"
  is: 4
  says: "owner 9 has sent transactions, so its public key is known"
  for: [evidence-1, notes]
- id: owner-10
  code: "0x7e25156df6cfc563b5811ef7214d092e660483c8"
  is: empty
  says: "owner 10 has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-10-sent
  nonce: "0x7e25156df6cfc563b5811ef7214d092e660483c8"
  is: 3
  says: "owner 10 has sent transactions, so its public key is known"
  for: [evidence-1, notes]
- id: wbtc-owner
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "owner()(address)"
  is: "0xca06411bd7a7296d7dbdd0050dfc846e95febeb7"
  says: "this contract owns WBTC and may mint it"
  for: [what, evidence-2, notes]
- id: controller-owner
  call: "0xca06411bd7a7296d7dbdd0050dfc846e95febeb7"
  fn: "owner()(address)"
  is: "0x972eed35781f09987a5c40f761f6a24623c570de"
  says: "and the wallet owns that contract"
  for: [what, evidence-2, justification, notes]
- id: factory-now
  call: "0xca06411bd7a7296d7dbdd0050dfc846e95febeb7"
  fn: "factory()(address)"
  is: "0xe5a5f138005e19a3e6d0fe68b039397eeef2322b"
  says: "today this factory is the only one that may order a mint"
  for: [what, notes]
- id: may-mint
  source: "0xca06411bd7a7296d7dbdd0050dfc846e95febeb7"
  file: "Controller.sol"
  line: 767
  has: "function mint(address to, uint amount) external onlyFactory returns (bool)"
  says: "the contract mints for its factory only"
  for: [what, evidence-2, notes]
- id: new-factory
  call: "0xca06411bd7a7296d7dbdd0050dfc846e95febeb7"
  data: "0x5bb478080000000000000000000000009999999999999999999999999999999999999999"
  from: "0x972eed35781f09987a5c40f761f6a24623c570de"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the wallet can name a new factory in one call"
  for: [what, evidence-3, justification, notes]
- id: new-factory-stranger
  call: "0xca06411bd7a7296d7dbdd0050dfc846e95febeb7"
  data: "0x5bb478080000000000000000000000009999999999999999999999999999999999999999"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: replace-owner
  call: "0x972eed35781f09987a5c40f761f6a24623c570de"
  data: "0xe20056e6000000000000000000000000512fce9b07ce64590849115ee6b32fd40ec0f5f3000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x972eed35781f09987a5c40f761f6a24623c570de"
  is: "0x"
  says: "the wallet can put a contract in an owner's place"
  for: [action, justification]
- id: supply
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "totalSupply()(uint256)"
  is: 11748462297102
  says: "there are 117,484.62 WBTC"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/run.txt"
  says: "the run on a fork: the new factory mints 1 million WBTC, and one key fewer does nothing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/Ctrl.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/README.md"
  says: "the supply, its price or why there is none, and the path step by step"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [wbtc-2260fac5-custodian-keys]
---

## What happens

This wallet owns the contract that mints WBTC. It obeys six of its ten owners, seven of them ECDSA keys. A quantum attacker who derives six can at once name himself the one who orders mints, and make any amount. Another wallet needs fewer: two custodian keys and one merchant's also mint WBTC.

## Evidence

- [The wallet](https://etherscan.io/address/0x972eed35781f09987a5c40f761f6a24623c570de#readContract) needs six of its ten owners to confirm an order. Seven are plain accounts that have sent transactions.
- [WBTC](https://etherscan.io/address/0x2260fac5e5542a773aa44fbcfedf7c193bc2c599#readContract) is owned by [its controller](https://etherscan.io/address/0xca06411bd7a7296d7dbdd0050dfc846e95febeb7#readContract), which mints for whatever factory the wallet names. No wait applies.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/run.txt), six owners' accounts name a new factory, and it mints 1 million WBTC. With five nothing happens, and a stranger is refused.

## Reviewer notes

### Mechanism

The wallet counts an owner's confirmation by who sends the transaction. A forged key signs such a transaction from the owner's account. At the sixth confirmation the wallet calls the controller's setFactory, and the controller then mints for the new factory. There is no wait.

Rating: owners replace owners, by an order of the wallet itself, and a new owner with code can confirm by calling. So they can move to post-quantum accounts without a protocol change: MEDIUM.

### Checks

- **The fewest keys are not here.** The custodian's wallet needs two of three signers, and with one merchant's key they mint WBTC: three keys (wbtc-2260fac5-custodian-keys). What six keys of this wallet add: they put a new factory in place, so that neither the custodian nor a merchant counts any more.
- `value.usd` is $0: the wallet holds nothing our tool prices. **The WBTC it can have minted are not held and not counted.** Holders could lose up to the token's supply, 117,484.62 WBTC, $5.66 billion at DefiLlama's price for the block's time, $48,211. That is a ceiling and not what an attacker gets.
- Three owners are contracts: two Safes that need three and two signatures, and an old BitGo wallet that needs two (read). So six plain keys is the fewest.
- The run sends each confirmation from a real owner's account, which stands for a transaction signed with its forged key.
- The wallet's own code isn't verified at this address; Etherscan shows a Similar Match, a 2018 MultiSigWalletWithDailyLimit. So its behaviour is taken from calls and the run, not from source lines.

### History

- 2027-01-02: filed for #7194, from the search of who controls the large tokens.

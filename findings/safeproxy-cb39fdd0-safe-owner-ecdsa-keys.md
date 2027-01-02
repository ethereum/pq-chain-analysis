---
id: safeproxy-cb39fdd0-safe-owner-ecdsa-keys
format: 2
title: "Two forged keys reach a fund's exchange account through this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged keys of its owner Safe control the fund's account; those keys can be swapped for post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner on the owner Safe 0x93f96d07 to replace each of its ECDSA owners with a post-quantum signer contract."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, evidence-1, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [what, evidence-1, notes]
- id: owner-ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: the owner Safe recovers its own owners' signatures with ECDSA
  for: [what, evidence-1, justification]
- id: owner-swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner of that Safe, on its owners' approval
  for: [action, justification]
- id: owner-selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized functions run only when the Safe calls itself, that is on its owners' approval
  for: [action, justification, notes]
- id: owner-1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: there a contract owner is asked through the legacy isValidSignature(bytes,bytes)
  for: [action, notes]
- id: threshold
  call: "0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, justification, notes]
- id: owners
  call: "0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"
  fn: "getOwners()(address[])"
  is: ["0x93f96d0775e3d915228bab5e91f5ef09262847aa"]
  says: "its one owner is the Safe 0x93f96d07"
  for: [what, evidence-1, justification, action, notes]
- id: owner-need
  call: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that Safe needs two signatures"
  for: [what, evidence-1, justification, action, notes]
- id: owner-keys
  call: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  fn: "getOwners()(address[])"
  is: ["0x6fbdecf45442977e9b7d15f80613edb596400144", "0x7a7033d0b3177e4c71b5cae48247e4c3ba9b9cee", "0x92df32b7684173727c6b7e1a84da7875dc2ecdef"]
  says: "of these three owners"
  for: [what, evidence-1, justification, action, notes]
- id: owner-singleton
  storage: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "and runs the Safe 1.3.0 code whose source is cited"
  for: [what, evidence-1, action, notes]
- id: key-1
  code: "0x6fbdecf45442977e9b7d15f80613edb596400144"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1, justification, notes]
- id: key-2
  code: "0x7a7033d0b3177e4c71b5cae48247e4c3ba9b9cee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1, justification, notes]
- id: key-3
  code: "0x92df32b7684173727c6b7e1a84da7875dc2ecdef"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1, justification, notes]
- id: version
  call: "0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"
  fn: "nonce()(uint256)"
  is: 12
  says: "the Safe has run 12 transactions"
  for: [notes]
- id: module
  call: "0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x16b141d0f9fc710b809c64f7b3aa4e94851910d2"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, a roles module"
  for: [notes]
- id: module-owner
  call: "0x16b141d0f9fc710b809c64f7b3aa4e94851910d2"
  fn: "owner()(address)"
  is: "0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"
  says: "only this Safe can change its roles"
  for: [notes]
- id: no-guard
  storage: "0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: fund-safe
  call: "0xccae58287955fb468f8a7c8b345a976cf6e12e6e"
  fn: "safe()(address)"
  is: "0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"
  says: "the fund names this Safe as the keeper of its money"
  for: [what, evidence-2, notes]
- id: fund-name
  call: "0xccae58287955fb468f8a7c8b345a976cf6e12e6e"
  fn: "name()(string)"
  is: "CCM Hedged ETH"
  says: "the fund is CCM Hedged ETH"
  for: [what, evidence-2]
- id: fund-reports
  call: "0xccae58287955fb468f8a7c8b345a976cf6e12e6e"
  fn: "totalAssets()(uint256)"
  is: 4966927498183676803667
  says: "it last reported 4,967 ETH"
  for: [evidence-2, notes]
- id: lighter-account
  call: "0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7"
  fn: "addressToAccountIndex(address)(uint48)"
  args: ["0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"]
  is: 769651
  says: "this Safe has account 769651 on Lighter"
  for: [what, evidence-2, evidence-3, notes]
- id: weth-empty
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"]
  is: 0
  says: "the Safe holds no WETH"
  for: [evidence-2, notes]
- id: eth-empty
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"]
  is: 8835776253
  says: "and next to no ETH"
  for: [evidence-2, notes]
- id: owner-acts
  call: "0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"
  data: "0x6a761202000000000000000000000000183ef7195d443a3da7ec1d7003baca1ff490757d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000000c417010c6800000000000000000000000000000000000000000000000000000000000bbe730000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000280000000000000007000000000000000700000000000000070000000000000007000000000000000700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004100000000000000000000000093f96d0775e3d915228bab5e91f5ef09262847aa00000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000"
  from: "0x93f96d0775e3d915228bab5e91f5ef09262847aa"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a call from the owner Safe makes this Safe ask Lighter for a new trading key"
  for: [what, evidence-1, evidence-3, justification, notes]
- id: stranger
  call: "0xcb39fdd05d9477778ae2aaf457655815fbb9b8e7"
  data: "0x6a761202000000000000000000000000183ef7195d443a3da7ec1d7003baca1ff490757d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000000c417010c6800000000000000000000000000000000000000000000000000000000000bbe730000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000280000000000000007000000000000000700000000000000070000000000000007000000000000000700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004100000000000000000000000093f96d0775e3d915228bab5e91f5ef09262847aa00000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "GS025"
  says: "the same call from anyone else is refused"
  for: [evidence-1, notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/089698e62208e4fd6afa5a89fa102fc8319b3609/multisig-power/lagoon-ccm/run.txt"
  says: "the run on a fork: what two keys queue at Lighter and take from the Safe, and who is refused"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/089698e62208e4fd6afa5a89fa102fc8319b3609/multisig-power/lagoon-ccm/LagoonLighter.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/089698e62208e4fd6afa5a89fa102fc8319b3609/multisig-power/lagoon-ccm/README.md"
  says: "where the money went, who paid in, the module's limits, and what could not be run"
  for: [what, notes]
- id: lighter-says
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/089698e62208e4fd6afa5a89fa102fc8319b3609/multisig-power/lagoon-ccm/lighter-account.json"
  says: "what Lighter's public API said of the account on 2 January 2027"
  for: [notes]
- id: lighter-withdraw
  source: '0x15c3fea3f0a18bfc308f5c9ce7996e44062ad1bb'
  file: contracts/messaging/L1CoreMessaging.sol
  line: 430
  has: uint48 _masterAccountIndex = _getAccountIndexFromAddress(msg.sender);
  says: "an L1 withdraw request is queued for the master account of the address that calls"
  for: [notes]
- id: lighter-key
  source: '0x15c3fea3f0a18bfc308f5c9ce7996e44062ad1bb'
  file: contracts/messaging/L1CoreMessaging.sol
  line: 459
  has: uint48 _masterAccountIndex = _getAccountIndexFromAddress(msg.sender);
  says: "an L1 key change is queued for the master account of the address that calls"
  for: [notes]
- id: lighter-expiry
  call: "0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7"
  fn: "PRIORITY_EXPIRATION()(uint256)"
  is: 1209600
  says: "a queued request expires 14 days after it is queued"
  for: [notes]
- id: lighter-stamp
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: contracts/AdditionalZkLighter.sol
  line: 222
  has: uint64 expirationTimestamp = SafeCast.toUint64(block.timestamp + PRIORITY_EXPIRATION);
  says: "the contract stamps each queued request with that expiration"
  for: [notes]
- id: lighter-desert
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: contracts/ZkLighter.sol
  lines:
  - 674
  - 677
  has: block.timestamp >= priorityRequests[executedPriorityRequestCount].expirationTimestamp
  says: "desert mode opens to any account once the oldest queued request has passed its deadline"
  for: [notes]
- id: lighter-freeze
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: contracts/Storage.sol
  lines:
  - 134
  - 139
  has: "if (desertMode) { // Desert mode activated revert ZkLighter_DesertModeActive(); }"
  says: "desert mode makes batch commits and new requests revert, freezing Core"
  for: [notes]
- id: lighter-exit
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: contracts/ZkLighter.sol
  line: 232
  has: bytes32 commitment = createExitCommitment(uint256(stateRoot), _accountIndex, masterAccountIndex, _l1Address, _assetIndex, _totalBaseAmount);
  says: "a desert exit proof binds the account and its own L1 address"
  for: [notes]
- id: lighter-credit
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: contracts/ZkLighter.sol
  line: 239
  has: increaseBalanceToWithdraw(masterAccountIndex, _assetIndex, _totalBaseAmount);
  says: "a desert exit credits the account's balance for withdrawal"
  for: [notes]
- id: lighter-claim
  source: '0xabe5f0ea56cb91a7f6e18fe6905520c7935c250a'
  file: contracts/ZkLighter.sol
  line: 623
  has: uint48 masterAccountIndex = getAccountIndexFromAddress(_owner);
  says: "the pending balance is paid to the L1 address that owns the account"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:01a2d635-6bac-74b7-8fb8-109aa912331c, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Its one owner Safe needs 2 of 3 ECDSA keys; two test keys queue a Lighter key change and withdrawal, and Lighter's docs and contracts say the sequencer must process them, or it exits to this Safe."
  claims: "7ebceea7acaf7be822d9d92fa34312773a335bbc404bd090861c05694433c835"
- who: "skylenet:01a2d635-6bac-74b7-8fb8-109aa912331c, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Its one owner Safe needs 2 of 3 ECDSA keys; two test keys queue a Lighter key change and withdrawal, and Lighter's docs and contracts say the sequencer must process them, or it exits to this Safe."
  claims: "88322e88168ba309bdecda1649980f8070099963d4aa2b5cb3501174599d0f00"
related: [gnosissafe-93f96d07-owner-ecdsa-keys, safeproxy-3e4c3c77-owner-ecdsa-keys]
---

## What happens

This Safe keeps the money of the fund CCM Hedged ETH, on the Lighter exchange. It obeys one owner, another Safe, which needs two of its three ECDSA keys. A quantum attacker who derives two of them can trade with the fund's account, have its money sent back to this Safe, and take it from there.

## Evidence

- This Safe's [execTransaction](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) takes a call from its owner as approval. [That owner](https://etherscan.io/address/0x93f96d0775e3d915228bab5e91f5ef09262847aa#readProxyContract) is a Safe that two of three ECDSA keys run.
- [The fund](https://etherscan.io/address/0xccae58287955fb468f8a7c8b345a976cf6e12e6e#readProxyContract) names this Safe as the keeper of its money and last reported 4,967 ETH. The Safe holds next to nothing itself: the ETH is in its account at [Lighter](https://etherscan.io/address/0x3b4d794a66304f130a4db8f2551b0070dfcf5ca7).
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/089698e62208e4fd6afa5a89fa102fc8319b3609/multisig-power/lagoon-ccm/run.txt), two test keys have a trading key for that account and a withdrawal to this Safe queued at Lighter. With the real owners, or with one key, the Safe refuses.

## Reviewer notes

### Mechanism

execTransaction accepts v == 1 when the sender is the owner it names, so the owner Safe needs no signature here: it just calls. It does so once two of its own owners sign, and it recovers them with ecrecover without asking their accounts.

Lighter's L1 contract queues a key change or withdrawal for the master account of the caller, so this Safe's call queues them for account 769651; its docs say the sequencer must process them.

Rating: the owners can fix it in place. Each key of 0x93f96d07 can be swapped for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- `value.usd` is $0: the Safe itself holds nothing our tool prices, and ETH deposited at Lighter belongs to Lighter's own contract on chain, whose cards count it. At the block's ETH price of $1,539 the fund's last report is $7.6M.
- At Lighter: on 2 January 2027 its public API gave the account 5,583 ETH of margin against a short position of 4,963 ETH, about $7.7M net (lighter-says). That is the exchange's own figure.
- What was run ends at Lighter's queue; money coming back to this Safe was shown to go to a stranger. Lighter's docs (docs.lighter.xyz, Priority Transactions and Technical Architecture: Lighter Core) and contracts say what the queue does next: the sequencer must process priority requests, with no exception for a suspicious one. Each request expires after 14 days (lighter-expiry, lighter-stamp); once the oldest open one passes, any account can turn on desert mode, freezing Core (lighter-desert, lighter-freeze), and the account's balance can exit on L1 to its own L1 address, this Safe (lighter-exit, lighter-credit, lighter-claim). The run's requests come from this Safe, the L1 address of account 769651 (lighter-withdraw, lighter-key). Core can still reject an operation with an error code, such as an account-level restriction.
- No position at the block in Compound v2 and v3, Aave v2, v3 and v4, Spark, Liquity v1, Maker, Lido's withdrawal queue, Ethena, EigenLayer, Uniswap v3 and v4, Fluid, or the trove and withdrawal NFTs. The Lighter account is the only place its money sits.
- The roles module lets one key and one other Safe unwrap WETH, move ETH to this Safe's own Lighter account and settle the fund (read). Its limits name this Safe as the receiver. No guard is set.
- Who paid into the fund: all 5,404.5 WETH came from 0x1578ed83 and its own Safe 0x3e4c3c77 (safeproxy-3e4c3c77-owner-ecdsa-keys). That key once owned 0x93f96d07. So no outside depositor was found. Where its money came from wasn't read to the end, and `whose` stays empty, as the Safe itself holds nothing.
- The owner Safe holds money of its own, on its own card: gnosissafe-93f96d07-owner-ecdsa-keys. The fund's money is counted on neither.

### History

- 2027-01-02: filed for #7481, from the contracts that name our wallets.
- 2027-01-02: confirmed for #7556. What Lighter does with the queued requests read from its docs and contracts; the rating stands.

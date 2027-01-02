---
id: safe-21b203dd-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x21b203dda252b19c0194f704daf1fd2738ae0205"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x21b203dda252b19c0194f704daf1fd2738ae0205#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1422301
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x21b203dda252b19c0194f704daf1fd2738ae0205"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x21b203dda252b19c0194f704daf1fd2738ae0205"
  fn: "getOwners()(address[])"
  is: ["0x73f39a63f5aedb5c6a4b9ad2b1a3f1597eb6e148", "0x38fc537c14806823b2f68e35f631078fdc369fb4", "0xd6311e1f9e773e239eaeb4cd9629bc932baf4e8e"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x73f39a63f5aedb5c6a4b9ad2b1a3f1597eb6e148"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x38fc537c14806823b2f68e35f631078fdc369fb4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xd6311e1f9e773e239eaeb4cd9629bc932baf4e8e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x21b203dda252b19c0194f704daf1fd2738ae0205"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x21b203dda252b19c0194f704daf1fd2738ae0205"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x21b203dda252b19c0194f704daf1fd2738ae0205"
  fn: "nonce()(uint256)"
  is: 13
  says: "the Safe has run 13 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x21b203dda252b19c0194f704daf1fd2738ae0205"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x21b203dda252b19c0194f704daf1fd2738ae0205"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa3931d71877c0e7a3148cb7eb4463524fec27fbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x21b203dda252b19c0194f704daf1fd2738ae0205"]
  is: 587031220644679995183274
  says: "the Safe holds 587,031 sUSDS"
  for: [what, evidence-3]
- id: taken
  call: "0x21b203dda252b19c0194f704daf1fd2738ae0205"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000007c4f06b777a19aad50aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bf0e5f3402db1c3fcf01291e189cbaacd08295dde188f9b60358d4a00d3366276af7891b319b7c6e7acfd2c5d4beb2d2a6136ddb044f35d81fd63db2e714582d1b40b424b5d81da64aeca1a87108582c50075d393ad2a937432315b94ca8ffeb2c093cb013c29409c160fe126a4ed01950d08e76803685ec564a46670668b798a21b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x21b203dda252b19c0194f704daf1fd2738ae0205":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the sUSDS to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x21b203dda252b19c0194f704daf1fd2738ae0205"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000007c4f06b777a19aad50aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bf0e5f3402db1c3fcf01291e189cbaacd08295dde188f9b60358d4a00d3366276af7891b319b7c6e7acfd2c5d4beb2d2a6136ddb044f35d81fd63db2e714582d1b40b424b5d81da64aeca1a87108582c50075d393ad2a937432315b94ca8ffeb2c093cb013c29409c160fe126a4ed01950d08e76803685ec564a46670668b798a21b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x21b203dda252b19c0194f704daf1fd2738ae0205"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000007c4f06b777a19aad50aa000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bf0e5f3402db1c3fcf01291e189cbaacd08295dde188f9b60358d4a00d3366276af7891b319b7c6e7acfd2c5d4beb2d2a6136ddb044f35d81fd63db2e714582d1b40b424b5d81da64aeca1a87108582c50075d393ad2a937432315b94ca8ffeb2c093cb013c29409c160fe126a4ed01950d08e76803685ec564a46670668b798a21b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x21b203dda252b19c0194f704daf1fd2738ae0205":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x21b203dda252b19c0194f704daf1fd2738ae0205"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000073f39a63f5aedb5c6a4b9ad2b1a3f1597eb6e148000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x21b203dda252b19c0194f704daf1fd2738ae0205"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x21b203dda252b19c0194f704daf1fd2738ae0205"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000073f39a63f5aedb5c6a4b9ad2b1a3f1597eb6e148000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/368c9a00388d6734fc673bd23859b54980a4a1e4/safe-cards/whose/group-b2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: bridge-mint-1
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xab8530f87dc9b59234c4623bf917212bb2536d647574c8e7e5da92c2ede0c9f8"
  topics: ["0x000000000000000000000000fd78ee919681417d192449715b2594ab58f5d002", "0x00000000000000000000000021b203dda252b19c0194f704daf1fd2738ae0205"]
  from: 26006863
  to: 26006863
  count: 1
  says: "the minter 0xfd78ee91 mints USDC straight to this Safe at block 26,006,863"
  for: [notes]
- id: bridge-mint-2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xab8530f87dc9b59234c4623bf917212bb2536d647574c8e7e5da92c2ede0c9f8"
  topics: ["0x000000000000000000000000fd78ee919681417d192449715b2594ab58f5d002", "0x00000000000000000000000021b203dda252b19c0194f704daf1fd2738ae0205"]
  from: 26235721
  to: 26235721
  count: 1
  says: "the minter 0xfd78ee91 mints USDC straight to this Safe at block 26,235,721"
  for: [notes]
- id: bridge-mint-3
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xab8530f87dc9b59234c4623bf917212bb2536d647574c8e7e5da92c2ede0c9f8"
  topics: ["0x000000000000000000000000fd78ee919681417d192449715b2594ab58f5d002", "0x00000000000000000000000021b203dda252b19c0194f704daf1fd2738ae0205"]
  from: 26480008
  to: 26480008
  count: 1
  says: "the minter 0xfd78ee91 mints USDC straight to this Safe at block 26,480,008"
  for: [notes]
- id: bridge-minter
  source: "0xfd78ee919681417d192449715b2594ab58f5d002"
  file: src/v2/TokenMinterV2.sol
  line: 32
  has: "contract TokenMinterV2 is ITokenMinterV2, TokenMinter {"
  says: "that minter is Circle's cross-chain TokenMinterV2, a bridge"
  for: [notes]
- id: circle-mints
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/cc0238653032f691b83f4432a7661e1bf3e3de82/safe-cards/whose/circle-mints.md"
  says: "who burned the bridged USDC, what went out and came back, and the recount"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 587,031 sUSDS.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x21b203dda252b19c0194f704daf1fd2738ae0205#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [sUSDS](https://etherscan.io/address/0xa3931d71877c0e7a3148cb7eb4463524fec27fbd?a=0x21b203dda252b19c0194f704daf1fd2738ae0205) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x21b203dda252b19c0194f704daf1fd2738ae0205: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 4 priced tokens = $1,422,301, of it $764,060 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: sUSDS $658k, steakUSDC $496k, aEthUSDC $268k.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. All its money came from one account, 0x2744dfd9 ($1.5M); nothing shows whose that is. In August 2026 the Safe sent 475,500 USDC over Circle's bridge to its own address on HyperEVM, and 382,332 came back in three mints from September to November (bridge-mint-1 to bridge-mint-3, bridge-minter). The burner named in Circle's messages is this Safe's own address there, so that isn't the owners' money either. An earlier reading counted it as theirs, 23% (circle-mints).

### Questions

- Whose is what it holds? It all came from 0x2744dfd9, which nothing ties to the owners. What the Safe did with its USDC on HyperEVM was not read. The rating does not depend on it.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: whose left open: the owners' part in the reading is bridged USDC (#7517).
- 2027-01-02: the bridged USDC followed to its burner, this Safe itself; the owners paid in nothing (#7517).

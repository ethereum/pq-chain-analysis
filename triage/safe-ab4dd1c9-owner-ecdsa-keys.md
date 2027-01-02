---
id: safe-ab4dd1c9-owner-ecdsa-keys
format: 2
title: "One forged owner key can empty this 1-of-1 Safe"
status: candidate
severity: MEDIUM
justification: "One forged owner key moves all it holds; its owner can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 120058
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace the ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652"
  fn: "getOwners()(address[])"
  is: ["0x2bb0092dc8d331ec2ee382ae8e8261307aa7884d"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x2bb0092dc8d331ec2ee382ae8e8261307aa7884d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652"
  fn: "nonce()(uint256)"
  is: 18
  says: "the Safe has run 18 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbeef0c075da5d01112ae5cf34d257074fb5ddb2f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652"]
  is: 1360537688344593290302780
  says: "the Safe holds 1,360,538 steakEURCV"
  for: [what, evidence-3]
- id: taken
  call: "0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652"
  data: "0x6a761202000000000000000000000000beef0c075da5d01112ae5cf34d257074fb5ddb2f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001201ae557e7cb88e5153c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418e5c9fdd818ff55e0643c8383bed861e3fc57c5543423cd9a97d280d5aa4759e1592c0f25ad4f78a65a598fbde4f6d4c80ebb245950991aaa4dcd61ad708f96b1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends all of the steakEURCV to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652"
  data: "0x6a761202000000000000000000000000beef0c075da5d01112ae5cf34d257074fb5ddb2f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001201ae557e7cb88e5153c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418e5c9fdd818ff55e0643c8383bed861e3fc57c5543423cd9a97d280d5aa4759e1592c0f25ad4f78a65a598fbde4f6d4c80ebb245950991aaa4dcd61ad708f96b1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002bb0092dc8d331ec2ee382ae8e8261307aa7884d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002bb0092dc8d331ec2ee382ae8e8261307aa7884d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/051de587b0ab9f9f1426e62d636b087b163929cf/safe-cards/whose/group-b1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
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

This Safe runs any transaction that its one owner signs. Its one owner is an ECDSA key. A quantum attacker who derives that key can take all it holds, above all 1,360,538 steakEURCV.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send all its [steakEURCV](https://etherscan.io/address/0xbeef0c075da5d01112ae5cf34d257074fb5ddb2f?a=0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xab4dd1c9d11c0e9e04c1a5476013edcc927ed652: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $120,058
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: XAUt $120k. `value.usd` doesn't count steakEURCV $1.49M. That price is the vault's own rate, times the price of what it takes in.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x2bb0092d paid in $1.6M; the owners took out nothing. No owner was ever removed. By who paid in, nearly all of it would count as the owner's. But 0xbe351b68, which nothing ties to an owner, had sent him the money as EUTBL within the hour before each payment. So nothing shows that it is his.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

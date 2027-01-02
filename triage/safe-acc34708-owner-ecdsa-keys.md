---
id: safe-acc34708-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xacc3470885332e670cd05f74a77c75db37db714d"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xacc3470885332e670cd05f74a77c75db37db714d#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 161989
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
  call: "0xacc3470885332e670cd05f74a77c75db37db714d"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xacc3470885332e670cd05f74a77c75db37db714d"
  fn: "getOwners()(address[])"
  is: ["0x9c8573a683dea8b7251913e008168cf94dda1491", "0xf2d87d8562f6b5866e863ed8e55b9244c2cd7347", "0x9516e20e2b985a98fa5219b37614e8d09c1e9d8b", "0xe24e28c5786df5a9d9a40762258bba9e6630bf9a"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x9c8573a683dea8b7251913e008168cf94dda1491"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xf2d87d8562f6b5866e863ed8e55b9244c2cd7347"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x9516e20e2b985a98fa5219b37614e8d09c1e9d8b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xe24e28c5786df5a9d9a40762258bba9e6630bf9a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xacc3470885332e670cd05f74a77c75db37db714d"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xacc3470885332e670cd05f74a77c75db37db714d"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xacc3470885332e670cd05f74a77c75db37db714d"
  fn: "nonce()(uint256)"
  is: 37
  says: "the Safe has run 37 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xacc3470885332e670cd05f74a77c75db37db714d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xacc3470885332e670cd05f74a77c75db37db714d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xad55aebc9b8c03fc43cd9f62260391c13c23e7c0"
  fn: "balanceOf(address)(uint256)"
  args: ["0xacc3470885332e670cd05f74a77c75db37db714d"]
  is: 1810994431079168686457926
  says: "the Safe holds 1,810,994 cUSDO"
  for: [what, evidence-3]
- id: taken
  call: "0xacc3470885332e670cd05f74a77c75db37db714d"
  data: "0x6a761202000000000000000000000000ad55aebc9b8c03fc43cd9f62260391c13c23e7c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000017f7e346f86c849288446000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082304b53e1fa21e5c9798e90934a2af1ed80cb10c2c7ecff67b4ba2fc36081743c1e90788c994a48698de1cc92b420a44056aebce7b7040d7282d1ffbd694cac421ba43cdaa5f901bab646ec038934bc057d8a361bd42f27066be781c8b4dd308baf38ce9e1bcb6f8befc3651f7fa88af38d67bf99672c00b1f6ae33e4a65d35044e1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xacc3470885332e670cd05f74a77c75db37db714d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the cUSDO to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xacc3470885332e670cd05f74a77c75db37db714d"
  data: "0x6a761202000000000000000000000000ad55aebc9b8c03fc43cd9f62260391c13c23e7c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000017f7e346f86c849288446000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082304b53e1fa21e5c9798e90934a2af1ed80cb10c2c7ecff67b4ba2fc36081743c1e90788c994a48698de1cc92b420a44056aebce7b7040d7282d1ffbd694cac421ba43cdaa5f901bab646ec038934bc057d8a361bd42f27066be781c8b4dd308baf38ce9e1bcb6f8befc3651f7fa88af38d67bf99672c00b1f6ae33e4a65d35044e1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xacc3470885332e670cd05f74a77c75db37db714d"
  data: "0x6a761202000000000000000000000000ad55aebc9b8c03fc43cd9f62260391c13c23e7c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000017f7e346f86c849288446000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082304b53e1fa21e5c9798e90934a2af1ed80cb10c2c7ecff67b4ba2fc36081743c1e90788c994a48698de1cc92b420a44056aebce7b7040d7282d1ffbd694cac421ba43cdaa5f901bab646ec038934bc057d8a361bd42f27066be781c8b4dd308baf38ce9e1bcb6f8befc3651f7fa88af38d67bf99672c00b1f6ae33e4a65d35044e1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xacc3470885332e670cd05f74a77c75db37db714d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xacc3470885332e670cd05f74a77c75db37db714d"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009c8573a683dea8b7251913e008168cf94dda1491000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xacc3470885332e670cd05f74a77c75db37db714d"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xacc3470885332e670cd05f74a77c75db37db714d"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009c8573a683dea8b7251913e008168cf94dda1491000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e33bb63c8dfc13220aad2c2c45f211180ba7b9e6/safe-cards/whose/group-n3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0x96d3240954648405fa5a7d8cf2a91b882d67fde9"
  fn: "getOwners()(address[])"
  is: ["0xe24e28c5786df5a9d9a40762258bba9e6630bf9a", "0xec0ba205b2d233de34cf505dcfc1a5eda2f00518", "0xf2d87d8562f6b5866e863ed8e55b9244c2cd7347", "0x9516e20e2b985a98fa5219b37614e8d09c1e9d8b"]
  says: "Safe 0x96d32409 has three of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x96d3240954648405fa5a7d8cf2a91b882d67fde9"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-96d32409-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,810,994 cUSDO. Two of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xacc3470885332e670cd05f74a77c75db37db714d#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [cUSDO](https://etherscan.io/address/0xad55aebc9b8c03fc43cd9f62260391c13c23e7c0?a=0xacc3470885332e670cd05f74a77c75db37db714d) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xacc3470885332e670cd05f74a77c75db37db714d: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 3 priced tokens = $161,989
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: syrupUSDT $162k. `value.usd` doesn't count cUSDO $1.93M. The price is the vault's own rate, times the price of what it takes in.
- Shared keys: one forgery of two keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x96d32409 (safe-96d32409-owner-ecdsa-keys), $2.6M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0xec0ba205 paid in $3.3M, and gave an owner most of its ETH before that owner ran the Safe. 0xd39dcc71, a wallet contract tied to the owners, paid in $1.3M; where that came from isn't read, so it doesn't count as theirs. No owner was ever removed. Of what it holds today, under 1% is shown to be the owners'. The rest came from other accounts, the most from 0xd39dcc71 ($1.0M), 0xb6949dba ($1.0M), 0x28c6c062 ($632k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: amounts outside our price list now use the block's time and name their source (#7395).

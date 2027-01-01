---
id: safe-b63b7bba-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-9 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xb63b7bba920f388f56114bf783a546531c1aaa74"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb63b7bba920f388f56114bf783a546531c1aaa74#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4325386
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
  call: "0xb63b7bba920f388f56114bf783a546531c1aaa74"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xb63b7bba920f388f56114bf783a546531c1aaa74"
  fn: "getOwners()(address[])"
  is: ["0xce6285809b241edc34473c49345e8a1e8234e253", "0x3bd33125b2e5284be30e558a9e77c101b2af0401", "0xb4f45ec251be689780e60b6728f9fcf85adc2ea5", "0x2fbcd6da663b110ecbfc38e2702aa4a1f849d422", "0xb66d30a2c27407ddf3440552b2256ba6d33eb876", "0x80f02ab080164b6bcd8f8aea08a5021cdaac762b", "0x6d0c5e2851312f166099a7c7edd7dc7f35ddd0f9", "0xdacf5f443c21ea4303b760448905adcdbcb5bd68", "0xe7cdc9106cdb010b2c65dd0c386b9edd8cc53b73"]
  says: "the nine owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xce6285809b241edc34473c49345e8a1e8234e253"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x3bd33125b2e5284be30e558a9e77c101b2af0401"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb4f45ec251be689780e60b6728f9fcf85adc2ea5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x2fbcd6da663b110ecbfc38e2702aa4a1f849d422"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xb66d30a2c27407ddf3440552b2256ba6d33eb876"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x80f02ab080164b6bcd8f8aea08a5021cdaac762b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x6d0c5e2851312f166099a7c7edd7dc7f35ddd0f9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xdacf5f443c21ea4303b760448905adcdbcb5bd68"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0xe7cdc9106cdb010b2c65dd0c386b9edd8cc53b73"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xb63b7bba920f388f56114bf783a546531c1aaa74"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xb63b7bba920f388f56114bf783a546531c1aaa74"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xb63b7bba920f388f56114bf783a546531c1aaa74"
  fn: "nonce()(uint256)"
  is: 15
  says: "the Safe has run 15 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xb63b7bba920f388f56114bf783a546531c1aaa74"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xb63b7bba920f388f56114bf783a546531c1aaa74"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb63b7bba920f388f56114bf783a546531c1aaa74"]
  is: 2524500000584
  says: "the Safe holds 2,524,500 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xb63b7bba920f388f56114bf783a546531c1aaa74"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000024bc7ecff48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104544d1201b1cb5439213893e9829a52cd4871c86b99a68583d04539c9709119207b6a11db28a228e153156c3c79b1ed47a510e5b41602e8b8038cdc9151d53d181bd99a787e24341f8652db3581bf522d56d5684cce58d97f9fa0589a3e5cb411ac766397f70eda67b7746a7b40f142de2069bd875cc962739c727ca95651efc10d1c88e3a8f9057941a38c959514a55b24dd499ba7a293d77de4468bc5d8c78d226977f6ba0381c95a34f926c5aa6dc912f109229dbb7e6389fe7cb1c83d956348221b09074f96dcab3c7605b846edd36a842b905640d18e3ed28dfaff7c8cd239d193211e99aa01a856e8f826f2e0f3154549fa4092f81735009eda0dd987f3fba7e91b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb63b7bba920f388f56114bf783a546531c1aaa74":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb63b7bba920f388f56114bf783a546531c1aaa74"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000024bc7ecff48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104544d1201b1cb5439213893e9829a52cd4871c86b99a68583d04539c9709119207b6a11db28a228e153156c3c79b1ed47a510e5b41602e8b8038cdc9151d53d181bd99a787e24341f8652db3581bf522d56d5684cce58d97f9fa0589a3e5cb411ac766397f70eda67b7746a7b40f142de2069bd875cc962739c727ca95651efc10d1c88e3a8f9057941a38c959514a55b24dd499ba7a293d77de4468bc5d8c78d226977f6ba0381c95a34f926c5aa6dc912f109229dbb7e6389fe7cb1c83d956348221b09074f96dcab3c7605b846edd36a842b905640d18e3ed28dfaff7c8cd239d193211e99aa01a856e8f826f2e0f3154549fa4092f81735009eda0dd987f3fba7e91b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xb63b7bba920f388f56114bf783a546531c1aaa74"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000024bc7ecff48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104544d1201b1cb5439213893e9829a52cd4871c86b99a68583d04539c9709119207b6a11db28a228e153156c3c79b1ed47a510e5b41602e8b8038cdc9151d53d181bd99a787e24341f8652db3581bf522d56d5684cce58d97f9fa0589a3e5cb411ac766397f70eda67b7746a7b40f142de2069bd875cc962739c727ca95651efc10d1c88e3a8f9057941a38c959514a55b24dd499ba7a293d77de4468bc5d8c78d226977f6ba0381c95a34f926c5aa6dc912f109229dbb7e6389fe7cb1c83d956348221b09074f96dcab3c7605b846edd36a842b905640d18e3ed28dfaff7c8cd239d193211e99aa01a856e8f826f2e0f3154549fa4092f81735009eda0dd987f3fba7e91b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb63b7bba920f388f56114bf783a546531c1aaa74":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xb63b7bba920f388f56114bf783a546531c1aaa74"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ce6285809b241edc34473c49345e8a1e8234e253000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb63b7bba920f388f56114bf783a546531c1aaa74"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xb63b7bba920f388f56114bf783a546531c1aaa74"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ce6285809b241edc34473c49345e8a1e8234e253000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/6dcdf95fa37584c5c9f15bb88b3db258e4c12fb9/safe-cards/whose/group-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that four of its nine owners sign. All nine owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 2,524,500 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xb63b7bba920f388f56114bf783a546531c1aaa74#readProxyContract) needs four of its nine owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0xb63b7bba920f388f56114bf783a546531c1aaa74) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xb63b7bba920f388f56114bf783a546531c1aaa74: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 3 priced tokens = $4,325,386, of it $3,322 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDC $2.52M, USDT $1.80M, aEthUSDT $3k.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Nine former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x845dfa53 ($4.8M), 0x5a699299 ($1.8M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

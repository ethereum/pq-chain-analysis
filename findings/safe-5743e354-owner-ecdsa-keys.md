---
id: safe-5743e354-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-6 Safe"
status: confirmed
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x5743e35477363241300fcedc2f5eb0195f300817"
  name: "Safe"
  project: gitcoin
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5743e35477363241300fcedc2f5eb0195f300817#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4428209
  whose: operator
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
  call: "0x5743e35477363241300fcedc2f5eb0195f300817"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x5743e35477363241300fcedc2f5eb0195f300817"
  fn: "getOwners()(address[])"
  is: ["0xdb2a18533309fcbbecc69bb0345d4ad8e8b6d743", "0x0edeea07fb4e700a2a502fdb43414bde3c75f8ee", "0x00de4b13153673bcae2616b67bf822500d325fc3", "0x393bc37ea5493233d2bdc68fd59dd97ee01b18cf", "0xc2e2b715d9e302947ec7e312fd2384b5a1296099", "0x5a5d9ab7b1bd978f80909503ebb828879daca9c3"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xdb2a18533309fcbbecc69bb0345d4ad8e8b6d743"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0edeea07fb4e700a2a502fdb43414bde3c75f8ee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x00de4b13153673bcae2616b67bf822500d325fc3"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x393bc37ea5493233d2bdc68fd59dd97ee01b18cf"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xc2e2b715d9e302947ec7e312fd2384b5a1296099"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x5a5d9ab7b1bd978f80909503ebb828879daca9c3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x5743e35477363241300fcedc2f5eb0195f300817"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x5743e35477363241300fcedc2f5eb0195f300817"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x5743e35477363241300fcedc2f5eb0195f300817"
  fn: "nonce()(uint256)"
  is: 5
  says: "the Safe has run 5 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x5743e35477363241300fcedc2f5eb0195f300817"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x5743e35477363241300fcedc2f5eb0195f300817"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5743e35477363241300fcedc2f5eb0195f300817"]
  is: 4321564332682
  says: "the Safe holds 4,321,564 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x5743e35477363241300fcedc2f5eb0195f300817"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003ee314e928a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104a6dba55754dbf9dc34e1199e945b9b7d1ba74b1c719e9752acca82ce62f7d72159bf30ca8a5d0b55899cc74721ae85000305670036fba97425d10478907257841baf600230dbc55267a4153f2fd5f9881f13e6cf231d78764e5feaa98be03f3eeb5e80a1505ee00cf53834b3a4e8ac333de3ca88f22c3e98417beb65a1982043a71c0a30e41a93ac9af1bafa5b0f13ac5d0da4e47f290e236f8c4712490a1c26a2820bd0586b4c0a9c397c036f0739ce944272ff412e32bc1572030470c47ff753c31c812b48735de688713edc038145c7e6dfd59315387ec818da34d4a1969e29ede061c55c477706f7da26b665a6cfa2532a312552282f6423da52f9a1a66668e8571b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5743e35477363241300fcedc2f5eb0195f300817":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x5743e35477363241300fcedc2f5eb0195f300817"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003ee314e928a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104a6dba55754dbf9dc34e1199e945b9b7d1ba74b1c719e9752acca82ce62f7d72159bf30ca8a5d0b55899cc74721ae85000305670036fba97425d10478907257841baf600230dbc55267a4153f2fd5f9881f13e6cf231d78764e5feaa98be03f3eeb5e80a1505ee00cf53834b3a4e8ac333de3ca88f22c3e98417beb65a1982043a71c0a30e41a93ac9af1bafa5b0f13ac5d0da4e47f290e236f8c4712490a1c26a2820bd0586b4c0a9c397c036f0739ce944272ff412e32bc1572030470c47ff753c31c812b48735de688713edc038145c7e6dfd59315387ec818da34d4a1969e29ede061c55c477706f7da26b665a6cfa2532a312552282f6423da52f9a1a66668e8571b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x5743e35477363241300fcedc2f5eb0195f300817"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003ee314e928a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104a6dba55754dbf9dc34e1199e945b9b7d1ba74b1c719e9752acca82ce62f7d72159bf30ca8a5d0b55899cc74721ae85000305670036fba97425d10478907257841baf600230dbc55267a4153f2fd5f9881f13e6cf231d78764e5feaa98be03f3eeb5e80a1505ee00cf53834b3a4e8ac333de3ca88f22c3e98417beb65a1982043a71c0a30e41a93ac9af1bafa5b0f13ac5d0da4e47f290e236f8c4712490a1c26a2820bd0586b4c0a9c397c036f0739ce944272ff412e32bc1572030470c47ff753c31c812b48735de688713edc038145c7e6dfd59315387ec818da34d4a1969e29ede061c55c477706f7da26b665a6cfa2532a312552282f6423da52f9a1a66668e8571b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5743e35477363241300fcedc2f5eb0195f300817":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x5743e35477363241300fcedc2f5eb0195f300817"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000db2a18533309fcbbecc69bb0345d4ad8e8b6d743000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x5743e35477363241300fcedc2f5eb0195f300817"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x5743e35477363241300fcedc2f5eb0195f300817"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000db2a18533309fcbbecc69bb0345d4ad8e8b6d743000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  fn: "getOwners()(address[])"
  is: ["0xdb2a18533309fcbbecc69bb0345d4ad8e8b6d743", "0xd58bb7ae72b5b2fdc980c908bab75013a3628820", "0x0edeea07fb4e700a2a502fdb43414bde3c75f8ee", "0x00de4b13153673bcae2616b67bf822500d325fc3", "0x393bc37ea5493233d2bdc68fd59dd97ee01b18cf", "0x5a5d9ab7b1bd978f80909503ebb828879daca9c3", "0xc2e2b715d9e302947ec7e312fd2384b5a1296099"]
  says: "Safe 0x25a84cc1 has six of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs four signatures"
  for: [what, notes]
- id: guardian
  call: "0xef41cbd211076e8b1901e214bf751d404cf06638"
  fn: "proposalGuardian()(address)"
  is: "0x5743e35477363241300fcedc2f5eb0195f300817"
  says: "Gitcoin's governor names this Safe as its proposal guardian"
  for: [project, whose, notes]
- id: governor-name
  call: "0xef41cbd211076e8b1901e214bf751d404cf06638"
  fn: "name()(string)"
  is: "Gitcoin Governor Charlie"
  says: "the name of that governor"
  for: [project, notes]
- id: governor-timelock
  call: "0xef41cbd211076e8b1901e214bf751d404cf06638"
  fn: "timelock()(address)"
  is: "0x57a8865cfb1ecef7253c27da6b4bc3daee5be518"
  says: "the governor's timelock, which paid this Safe"
  for: [whose, notes]
- id: dao-paid
  tx: "0x61635e893f15368183d29982458b600a8b643d116612eaad12b55da1a153e18a"
  ok: true
  says: "the DAO's payment of 5,000,000 USDC to this Safe"
  for: [whose, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/6dcdf95fa37584c5c9f15bb88b3db258e4c12fb9/safe-cards/whose/group-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d1cd-aac0-7078-b6f7-45cf135c1cca, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 4-of-6 Safe, six ECDSA owners (two 7702 delegations), no module or guard; four test keys move all 4,321,564 USDC and the real owners are refused; swapOwner and legacy 1271 selector hold; whose operator and project gitcoin are backed."
  claims: "a91f9b1cf206ffcbe4751c55ed4354e1501b042bfe1f40de1bcf7ac617a45af3"
related: []
---

## What happens

This Safe runs any transaction that four of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 4,321,564 USDC. Four of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x5743e35477363241300fcedc2f5eb0195f300817#readProxyContract) needs four of its six owners; two of them carry an EIP-7702 delegation.
- In a simulation, four test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x5743e35477363241300fcedc2f5eb0195f300817) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x5743e35477363241300fcedc2f5eb0195f300817: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 70.00 ETH + 1 priced token = $4,428,209
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDC $4.32M, ETH $108k.
- Shared keys: one forgery of four keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x25a84cc1, $6.6M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. $5.0M came from the timelock of Gitcoin's governor (0x57a8865c), so by a vote of the DAO. $505k came from 0xed95d629, a Safe that the same timelock had paid in GTC, and $108k from 0x50ccf308, a Safe with the same three owners as three of this one's. The governor names this Safe as its guardian. So the money is read as Gitcoin's own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

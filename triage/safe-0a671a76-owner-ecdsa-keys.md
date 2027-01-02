---
id: safe-0a671a76-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0a671a76472505ab1b9af7c0e50c93adc295c3e7#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2910823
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
  call: "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7"
  fn: "getOwners()(address[])"
  is: ["0x3a3693c90dac7aea35304cb6a67b90b8e376c8b8", "0xc938a30659ff63069e5d5792a1e157b7bebcf61e", "0x05a77420a4ae7b388e70aa2601c8525ce6320cc9", "0x1e1f067e690f74a1309d10d68400bcd19a145cd6", "0x5fd33651342811bba1559347237871dd00107233", "0x1cb5019add9d3a8b45dc7aa46699c90eefab55ed", "0x3853587f270eeec00e70d83280ff7081abe2c960"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x3a3693c90dac7aea35304cb6a67b90b8e376c8b8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xc938a30659ff63069e5d5792a1e157b7bebcf61e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x05a77420a4ae7b388e70aa2601c8525ce6320cc9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x1e1f067e690f74a1309d10d68400bcd19a145cd6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x5fd33651342811bba1559347237871dd00107233"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x1cb5019add9d3a8b45dc7aa46699c90eefab55ed"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x3853587f270eeec00e70d83280ff7081abe2c960"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7"
  fn: "nonce()(uint256)"
  is: 12
  says: "the Safe has run 12 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0a671a76472505ab1b9af7c0e50c93adc295c3e7"]
  is: 31857804888000000000000
  says: "the Safe holds 31,858 AAVE"
  for: [what, evidence-3]
- id: taken
  call: "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7"
  data: "0x6a7612020000000000000000000000007fc66500c84a76ad7e9c93437bfc5ac33e2ddae90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000006bf03db33c06f1d80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31874da540ac49d4fd9c6b72639e335658056a5a7afe65091bc6524aef11e712f72a7a27e990b51c069df6149b857a668e6834dc531cb3fb6bfbb72db71f72dd61c505645bec3fc1cc7c1e83612591509d9e4f265afe391cfc8f4ab6087ccc1b1b663e712b00dc7ac6a57f0a4bbb52f149e661eee7c2d515ebbe866bbab14773c241cb7881d042b69e6b890cf4eb42640b02da40e22d60908c726900a4ead251672862f9856e73924cdb5d54ee3d9a96aeb45b08e0d17420e90b2fb60cf9cefa356561b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the AAVE to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7"
  data: "0x6a7612020000000000000000000000007fc66500c84a76ad7e9c93437bfc5ac33e2ddae90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000006bf03db33c06f1d80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31874da540ac49d4fd9c6b72639e335658056a5a7afe65091bc6524aef11e712f72a7a27e990b51c069df6149b857a668e6834dc531cb3fb6bfbb72db71f72dd61c505645bec3fc1cc7c1e83612591509d9e4f265afe391cfc8f4ab6087ccc1b1b663e712b00dc7ac6a57f0a4bbb52f149e661eee7c2d515ebbe866bbab14773c241cb7881d042b69e6b890cf4eb42640b02da40e22d60908c726900a4ead251672862f9856e73924cdb5d54ee3d9a96aeb45b08e0d17420e90b2fb60cf9cefa356561b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7"
  data: "0x6a7612020000000000000000000000007fc66500c84a76ad7e9c93437bfc5ac33e2ddae90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000006bf03db33c06f1d80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31874da540ac49d4fd9c6b72639e335658056a5a7afe65091bc6524aef11e712f72a7a27e990b51c069df6149b857a668e6834dc531cb3fb6bfbb72db71f72dd61c505645bec3fc1cc7c1e83612591509d9e4f265afe391cfc8f4ab6087ccc1b1b663e712b00dc7ac6a57f0a4bbb52f149e661eee7c2d515ebbe866bbab14773c241cb7881d042b69e6b890cf4eb42640b02da40e22d60908c726900a4ead251672862f9856e73924cdb5d54ee3d9a96aeb45b08e0d17420e90b2fb60cf9cefa356561b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003a3693c90dac7aea35304cb6a67b90b8e376c8b8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x0a671a76472505ab1b9af7c0e50c93adc295c3e7"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003a3693c90dac7aea35304cb6a67b90b8e376c8b8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c7e7d199fee57707267209896f2a9cf67ee63f48/safe-cards/whose/group-46d3-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: bridge-senders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/59ce707ce98f768eb1533d9a0cb1818643ed981b/safe-owner-payments/bridge-senders/README.md"
  says: "who deposited the owner's AAVE on Polygon, and the owners' share without it"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 31,858 AAVE.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x0a671a76472505ab1b9af7c0e50c93adc295c3e7#readProxyContract) needs three of its seven owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [AAVE](https://etherscan.io/address/0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9?a=0x0a671a76472505ab1b9af7c0e50c93adc295c3e7) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x0a671a76472505ab1b9af7c0e50c93adc295c3e7: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $2,910,823
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: AAVE $2.9M; $2.9M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: open. Read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (who-paid). Owner 0x3a3693c9 paid in $3.9M; the owners took out nothing. The AAVE he paid in had been deposited to him on Polygon hours before by 0x8036e34d, a plain account nothing ties to an owner (bridge-senders). Without it, the owners' share of what the Safe holds is 0.1%, 1.0% and 0.1% by three counts. The rest came from other accounts, the most from 0xf8191d98 ($1.8M).

### Questions

- Whose money is it? Whose is 0x8036e34d, which deposited the AAVE for owner 0x3a3693c9 on Polygon? And whose are 0xf8191d98 and 0x66be97a1?

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.
- 2027-01-02: `whose` open again and the card back to a candidate: the senders behind the owners' payments were read on the other chains (#6677).

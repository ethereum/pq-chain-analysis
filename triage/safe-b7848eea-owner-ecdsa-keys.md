---
id: safe-b7848eea-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3424235
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the Allowance Module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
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
  call: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  fn: "getOwners()(address[])"
  is: ["0x0c8a483975008cd946eb923593879e355cdecace", "0x0842d7042dc282a0451ea0678c1a1e4a8564095e", "0x5faf77878b93099e2b31d7379b711c3c862c6992", "0xdbf06e9befd4de1507ea0c6ac69ac311af6505b5", "0x87663e7e58d676278d94eef279e749837857fa56"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0c8a483975008cd946eb923593879e355cdecace"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0842d7042dc282a0451ea0678c1a1e4a8564095e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x5faf77878b93099e2b31d7379b711c3c862c6992"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xdbf06e9befd4de1507ea0c6ac69ac311af6505b5"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x87663e7e58d676278d94eef279e749837857fa56"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  fn: "nonce()(uint256)"
  is: 820
  says: "the Safe has run 820 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [what, action, notes]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0xeb37abe0000000000000000000000000b7848eeaad5d44c50d0b7bf8e7d0f8afb892fb4400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000032"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dbf06e9befd4de1507ea0c6ac69ac311af6505b50000000000000000000000005361ebc7cf6689565ec4c380b7793e238ad6be45"
  says: "every delegate the Allowance Module lists for this Safe"
  for: [what, notes]
- id: delegate-1
  code: "0xdbf06e9befd4de1507ea0c6ac69ac311af6505b5"
  is: delegation
  says: "this delegate, also an owner, is an account; an EIP-7702 delegation, its key still acts"
  for: [what, action, notes]
- id: allowance-1-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44", "0xdbf06e9befd4de1507ea0c6ac69ac311af6505b5", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [5000000000, 0, 43200, 29948732, 4]
  says: "0xdbf06e9b may send 5,000 USDC a month (30 days)"
  for: [what, action, notes]
- id: allowance-1-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000b7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000012a05f20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dbf06e9befd4de1507ea0c6ac69ac311af6505b500000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xdbf06e9befd4de1507ea0c6ac69ac311af6505b5"
  is: "0x"
  says: "that key alone sends 5,000 USDC of the Safe to a stranger"
  for: [what, notes]
- id: allowance-other
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000b7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000012a05f20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dbf06e9befd4de1507ea0c6ac69ac311af6505b500000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [what, notes]
- id: allowance-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"]
  is: 2599999996308
  says: "the Safe holds 2,600,000 syrupUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  data: "0x6a76120200000000000000000000000080ac24aa929eaf5013f6436cda2a7ba190f5cc0b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000025d5c1381940000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3cf808afed019153cec72ca2b6cd1df9ca68b3bbee7548978bfc74efa59ada5a0570ef89169f360a18064fed3b364ecae9a76517a54fa58709804d34c12c3922c1be78693ca648be2461370ef550adce6e4be65d3bd14fff1dbb87450c22085cf1e26b6bebb039ddcd844dfa35a45d9d43256af44cfd42288d8834a2803b653912f1bba9156859fdc8a08858d6c46f26a1e22821e22f3cb96da2860363ed717ba9302737353abab61c992938065d653e8ea0fb071455eb4901a334eed981484784cc01c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the syrupUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  data: "0x6a76120200000000000000000000000080ac24aa929eaf5013f6436cda2a7ba190f5cc0b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000025d5c1381940000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3cf808afed019153cec72ca2b6cd1df9ca68b3bbee7548978bfc74efa59ada5a0570ef89169f360a18064fed3b364ecae9a76517a54fa58709804d34c12c3922c1be78693ca648be2461370ef550adce6e4be65d3bd14fff1dbb87450c22085cf1e26b6bebb039ddcd844dfa35a45d9d43256af44cfd42288d8834a2803b653912f1bba9156859fdc8a08858d6c46f26a1e22821e22f3cb96da2860363ed717ba9302737353abab61c992938065d653e8ea0fb071455eb4901a334eed981484784cc01c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  data: "0x6a76120200000000000000000000000080ac24aa929eaf5013f6436cda2a7ba190f5cc0b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000025d5c1381940000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3cf808afed019153cec72ca2b6cd1df9ca68b3bbee7548978bfc74efa59ada5a0570ef89169f360a18064fed3b364ecae9a76517a54fa58709804d34c12c3922c1be78693ca648be2461370ef550adce6e4be65d3bd14fff1dbb87450c22085cf1e26b6bebb039ddcd844dfa35a45d9d43256af44cfd42288d8834a2803b653912f1bba9156859fdc8a08858d6c46f26a1e22821e22f3cb96da2860363ed717ba9302737353abab61c992938065d653e8ea0fb071455eb4901a334eed981484784cc01c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000c8a483975008cd946eb923593879e355cdecace000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000c8a483975008cd946eb923593879e355cdecace000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/3fc0226291193118c1c37c43da4e5b25d6fa5b66/safe-cards/whose/group-n2.md"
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

This Safe obeys three of its five owners, all ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 2,600,000 syrupUSDC. One owner key can also send 5,000 USDC a month alone, through the Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44#readProxyContract) needs three of its five owners; two of them carry an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send all its [syrupUSDC](https://etherscan.io/address/0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b?a=0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xb7848eeaad5d44c50d0b7bf8e7d0f8afb892fb44: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.33 ETH + 4 priced tokens = $3,424,235
- The Allowance Module is a second way in, with one delegate (checks allowance-…). Swapping the owners leaves the delegates their limits. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: syrupUSDC $3.12M, USDC $300k, USDT $3k.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x5faf7787 paid in $20k; the owners took out $522k. 0x447fc047 paid in $384k, and gave an owner most of its ETH before that owner ran the Safe. 0xa52c829e paid in $304k, and gave an owner most of its ETH before that owner ran the Safe. Twelve former owners count as owners. Of what it holds today, under 1% is shown to be the owners'. The rest came from other accounts, the most from 0xf89d7b9c ($8.2M), 0x0d070796 ($4.7M), 0x7491f26a ($3.8M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

---
id: safe-8e49728c-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1731459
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
  call: "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a"
  fn: "getOwners()(address[])"
  is: ["0x419781ffebc83ab57f9bb766d6e8b71291563c27", "0xc12062aaa3b41553d5dd62c9a9760d3952d7038d", "0xed035cce3315f65a0c08fdb67b9f8ea9a326c3f5", "0xae4d41df51d47c359177fc25d06f55c5cd7b94ae", "0xf0e3862f6d3bb7b7ccd1f3e6bdead3fcfffb1879", "0x7b17479e5a570930ec67b42c9d7601b3abb871b6", "0x1196a2f8913b97b2db4e71920e405bc56c343061", "0xd0df46f262771509fcfbfe70f90817e3a7d6e809"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x419781ffebc83ab57f9bb766d6e8b71291563c27"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xc12062aaa3b41553d5dd62c9a9760d3952d7038d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xed035cce3315f65a0c08fdb67b9f8ea9a326c3f5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xae4d41df51d47c359177fc25d06f55c5cd7b94ae"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xf0e3862f6d3bb7b7ccd1f3e6bdead3fcfffb1879"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x7b17479e5a570930ec67b42c9d7601b3abb871b6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x1196a2f8913b97b2db4e71920e405bc56c343061"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xd0df46f262771509fcfbfe70f90817e3a7d6e809"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a"
  fn: "nonce()(uint256)"
  is: 58
  says: "the Safe has run 58 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a"]
  is: 662212068856982082548801
  says: "the Safe holds 662,212 KPK_USDC_Yield"
  for: [what, evidence-3]
- id: taken
  call: "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a"
  data: "0x6a761202000000000000000000000000d5cce260e7a755ddf0fb9cdf06443d593aaeaa130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000008c3a96934b83c5e5f44100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010466636a4c6366ddc227ff87b1fcb423ffb92ce5d861f751af477845b71d8ffa27634b0a19607ce71eb0d4ffd3bd76603db64453e523e494444e6ba0e6076c9df71bf1faf5de7975c5a43120e2be351fe4edcbfc01af2653257bae3ab7eb03f3dcd51c88557d0151e99ab8bc0d335013b5219752f0a5047ad8e8c4f5775e40c595341ba738992c69d84cd9308782ee1d1905b876112ba584a9f8c76b57b3319666d3006fd3322e3d845be5ad7ae7a8e146107b7074c37f1e5554e2acfe5b9a0346c5b01be4a8a9a6ef6279f739e784ab2275f0dcc1aafbc484926e4fd18e8e5a956f7e25686a4301dca6489cdebdef4b89014072f80b6adcda3d7b3ce6892632a42fbe041c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the KPK_USDC_Yield to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a"
  data: "0x6a761202000000000000000000000000d5cce260e7a755ddf0fb9cdf06443d593aaeaa130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000008c3a96934b83c5e5f44100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010466636a4c6366ddc227ff87b1fcb423ffb92ce5d861f751af477845b71d8ffa27634b0a19607ce71eb0d4ffd3bd76603db64453e523e494444e6ba0e6076c9df71bf1faf5de7975c5a43120e2be351fe4edcbfc01af2653257bae3ab7eb03f3dcd51c88557d0151e99ab8bc0d335013b5219752f0a5047ad8e8c4f5775e40c595341ba738992c69d84cd9308782ee1d1905b876112ba584a9f8c76b57b3319666d3006fd3322e3d845be5ad7ae7a8e146107b7074c37f1e5554e2acfe5b9a0346c5b01be4a8a9a6ef6279f739e784ab2275f0dcc1aafbc484926e4fd18e8e5a956f7e25686a4301dca6489cdebdef4b89014072f80b6adcda3d7b3ce6892632a42fbe041c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a"
  data: "0x6a761202000000000000000000000000d5cce260e7a755ddf0fb9cdf06443d593aaeaa130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000008c3a96934b83c5e5f44100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010466636a4c6366ddc227ff87b1fcb423ffb92ce5d861f751af477845b71d8ffa27634b0a19607ce71eb0d4ffd3bd76603db64453e523e494444e6ba0e6076c9df71bf1faf5de7975c5a43120e2be351fe4edcbfc01af2653257bae3ab7eb03f3dcd51c88557d0151e99ab8bc0d335013b5219752f0a5047ad8e8c4f5775e40c595341ba738992c69d84cd9308782ee1d1905b876112ba584a9f8c76b57b3319666d3006fd3322e3d845be5ad7ae7a8e146107b7074c37f1e5554e2acfe5b9a0346c5b01be4a8a9a6ef6279f739e784ab2275f0dcc1aafbc484926e4fd18e8e5a956f7e25686a4301dca6489cdebdef4b89014072f80b6adcda3d7b3ce6892632a42fbe041c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000419781ffebc83ab57f9bb766d6e8b71291563c27000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000419781ffebc83ab57f9bb766d6e8b71291563c27000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/051de587b0ab9f9f1426e62d636b087b163929cf/safe-cards/whose/group-b1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  fn: "getOwners()(address[])"
  is: ["0x419781ffebc83ab57f9bb766d6e8b71291563c27", "0xc12062aaa3b41553d5dd62c9a9760d3952d7038d", "0xed035cce3315f65a0c08fdb67b9f8ea9a326c3f5", "0xae4d41df51d47c359177fc25d06f55c5cd7b94ae", "0xf0e3862f6d3bb7b7ccd1f3e6bdead3fcfffb1879", "0x7b17479e5a570930ec67b42c9d7601b3abb871b6", "0x1196a2f8913b97b2db4e71920e405bc56c343061", "0xd0df46f262771509fcfbfe70f90817e3a7d6e809"]
  says: "Safe 0xa1be0fd4 has eight of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs four signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-a1be0fd4-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that four of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 662,212 KPK_USDC_Yield. Four of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a#readProxyContract) needs four of its eight owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [KPK_USDC_Yield](https://etherscan.io/address/0xd5cce260e7a755ddf0fb9cdf06443d593aaeaa13?a=0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x8e49728cefcc28999f9b5a8f5c06b4fdce6e327a: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 5 priced tokens = $1,731,459, of it $1,731,456 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: KPK_USDC_Yield $707k, skyMoneyUsdsFlagship $522k, steakUSDC $302k, gtusdcp $201k.
- Shared keys: one forgery of four keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0xa1be0fd4 (safe-a1be0fd4-owner-ecdsa-keys).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. One former owner counts as owner. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xaa8ba7d4 ($2.5M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

---
id: safe-720d8790-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 10950205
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
  call: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  fn: "getOwners()(address[])"
  is: ["0xd8a6a3ca1739423de5f634dfaa8ba224eaf16d0e", "0x223c0ef36fee905a40175d92704b1d3624218ee7", "0xd6970196ff8cef3cdd61256c1841a085eecd3ae8", "0x18b7ff0370456db6b7710714d9dcc25a0a3b3016"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xd8a6a3ca1739423de5f634dfaa8ba224eaf16d0e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x223c0ef36fee905a40175d92704b1d3624218ee7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xd6970196ff8cef3cdd61256c1841a085eecd3ae8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x18b7ff0370456db6b7710714d9dcc25a0a3b3016"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  fn: "nonce()(uint256)"
  is: 468
  says: "the Safe has run 468 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"]
  is: 5134031246950385165599
  says: "the Safe holds 5,134 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000011650ff09d6897da51f00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c327ecc9ae35bd251c3d373401a8d79baa686dbd6cd997007dde7952e8c8966504318f6bbd02e3087e33f3a8eb5e9d230c6e1cb1e93577f8f5c9c212fe509774231c2f8bb331a68434aec366db30e5238c06ef1078f63e93d594248bf6cb8b4fa502215ae74df4377e0a63e7a6c842ec23daacb839ff786481cf2f01e7d2deb930e61bd2f48fb5a5167db2480126866e68db4493c25ff04af710eab9950e6652f423cc419d134ef9f77a780b6353c7f0b80f39654ab5721d30e2dab5aabf03c169f7aa1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000011650ff09d6897da51f00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c327ecc9ae35bd251c3d373401a8d79baa686dbd6cd997007dde7952e8c8966504318f6bbd02e3087e33f3a8eb5e9d230c6e1cb1e93577f8f5c9c212fe509774231c2f8bb331a68434aec366db30e5238c06ef1078f63e93d594248bf6cb8b4fa502215ae74df4377e0a63e7a6c842ec23daacb839ff786481cf2f01e7d2deb930e61bd2f48fb5a5167db2480126866e68db4493c25ff04af710eab9950e6652f423cc419d134ef9f77a780b6353c7f0b80f39654ab5721d30e2dab5aabf03c169f7aa1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000011650ff09d6897da51f00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c327ecc9ae35bd251c3d373401a8d79baa686dbd6cd997007dde7952e8c8966504318f6bbd02e3087e33f3a8eb5e9d230c6e1cb1e93577f8f5c9c212fe509774231c2f8bb331a68434aec366db30e5238c06ef1078f63e93d594248bf6cb8b4fa502215ae74df4377e0a63e7a6c842ec23daacb839ff786481cf2f01e7d2deb930e61bd2f48fb5a5167db2480126866e68db4493c25ff04af710eab9950e6652f423cc419d134ef9f77a780b6353c7f0b80f39654ab5721d30e2dab5aabf03c169f7aa1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d8a6a3ca1739423de5f634dfaa8ba224eaf16d0e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d8a6a3ca1739423de5f634dfaa8ba224eaf16d0e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x9eeb2a2946ee0ba3553e64918db10288256be185"
  fn: "getOwners()(address[])"
  is: ["0xd8a6a3ca1739423de5f634dfaa8ba224eaf16d0e", "0x18b7ff0370456db6b7710714d9dcc25a0a3b3016", "0x223c0ef36fee905a40175d92704b1d3624218ee7", "0xd6970196ff8cef3cdd61256c1841a085eecd3ae8", "0x5ca8ad8bf315866ca7d5b51e374fd1da26abdf59"]
  says: "Safe 0x9eeb2a29 has four of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x9eeb2a2946ee0ba3553e64918db10288256be185"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-2
  call: "0x225d3822de44e58ee935440e0c0b829c4232086e"
  fn: "getOwners()(address[])"
  is: ["0xd8a6a3ca1739423de5f634dfaa8ba224eaf16d0e", "0x223c0ef36fee905a40175d92704b1d3624218ee7", "0xd6970196ff8cef3cdd61256c1841a085eecd3ae8", "0x18b7ff0370456db6b7710714d9dcc25a0a3b3016"]
  says: "Safe 0x225d3822 has four of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0x225d3822de44e58ee935440e0c0b829c4232086e"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-3
  call: "0xc6df52720671833e9da45b2eddc8ac08a402ca27"
  fn: "getOwners()(address[])"
  is: ["0x52790b81fd484dd7842b02f1c89a8554d4cd2b59", "0x18b7ff0370456db6b7710714d9dcc25a0a3b3016", "0x223c0ef36fee905a40175d92704b1d3624218ee7", "0xd6970196ff8cef3cdd61256c1841a085eecd3ae8"]
  says: "Safe 0xc6df5272 has three of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0xc6df52720671833e9da45b2eddc8ac08a402ca27"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: shared-4
  call: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  fn: "getOwners()(address[])"
  is: ["0xd8a6a3ca1739423de5f634dfaa8ba224eaf16d0e", "0x18b7ff0370456db6b7710714d9dcc25a0a3b3016", "0x223c0ef36fee905a40175d92704b1d3624218ee7", "0xd6970196ff8cef3cdd61256c1841a085eecd3ae8"]
  says: "Safe 0x3fbc2bee has four of the same owners"
  for: [what, notes]
- id: shared-4-need
  call: "0x3fbc2beeec0647ac3999c67bc4ea3a3dd6a4fb85"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: staked
  call: "0x9a0c8ff858d273f57072d714bca7411d717501d7"
  fn: "depositors(address)(uint40,uint40,uint176)"
  args: ["0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"]
  is: [1789032899, 1820568599, 25000000000000000000000000]
  says: "it has 25,000,000 1INCH staked, locked until September 2027"
  for: [notes]
- id: pools
  call: "0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e"
  fn: "balanceOf(address)(uint256)"
  args: ["0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3"]
  is: 16
  says: "it owns 16 positions in Uniswap v4 pools"
  for: [notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/62399901b084ac08a75fca6ae5a211261145f6b9/safe-cards/whose/group-1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-9eeb2a29-owner-ecdsa-keys, proxy-225d3822-safe-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 5,134 ETH. Three of the same keys also open four more Safes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3#readProxyContract) needs three of its four owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 170 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x720d8790666bd40b9ca289cbe73cb1334f0ae7e3: verified, name Proxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 5,134.03 ETH + 8 priced tokens = $10,950,205
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: ETH $7.90M, 1INCH $3.05M. `value.usd` doesn't count uniswap4 1INCH $3.74M, uniswap4 wstETH $1.74M, uniswap4 WBTC $920k, uniswap4 CRV $199k, uniswap4 LINK $153k, uniswap4 USDC $44k, uniswap4 AAVE $26k.
- Shared keys: one forgery of three keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x9eeb2a29 (safe-9eeb2a29-owner-ecdsa-keys); 0x225d3822 (proxy-225d3822-safe-owner-ecdsa-keys); 0xc6df5272, $4.5M; 0x3fbc2bee, $1.9M.
- It also has 25,000,000 1INCH staked, about $1.2M, locked until September 2027 (check staked). Those and the pool positions (check pools) are the same owners' to move.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x68a17b58 paid in $262k, and gave an owner most of its ETH before that owner ran the Safe. 0x225d3822, a wallet contract tied to the owners, paid in $4.6M; where that came from isn't read, so it doesn't count as theirs. Four former owners count as owners. Of what it holds today, under 1% is shown to be the owners'. The rest came from other accounts, the most from 0x86b8eeb4 ($30.2M), 0x56428636 ($10.1M), 0x708396f1 ($7.6M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

---
id: gnosissafe-61fa1ec0-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can take the money of this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61#code
  proxy_of: "0x34cfac646f301356faa8b21e94227e3583fe3f5f"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1478535
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 797
  - 800
  has: checkSignatures(txHash, txHashData, signatures, true);
  says: execTransaction checks the owners' signatures before executing the call
  for: [what, justification]
- id: ecdsa
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 911
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an owner's approval is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ecdsa-prefixed
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 908
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign approval is also recovered with ECDSA
  for: [evidence-1, notes]
- id: owner-match
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 913
  - 916
  has: currentOwner > lastOwner && owners[currentOwner] != address(0)
  says: each recovered address must be a distinct owner
  for: [what, evidence-1, justification]
- id: legacy-magic
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 583
  has: EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: a contract owner must answer the legacy ERC-1271 magic value 0x20c13b0b
  for: [action, notes]
- id: legacy-bytes
  bytecode: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  has: 20c13b0b
  says: the singleton's code holds the legacy isValidSignature(bytes,bytes) selector and magic value
  for: [action, notes]
- id: no-final
  selector: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the singleton's code never uses the final ERC-1271 selector 0x1626ba7e
  for: [action, notes]
- id: approve
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 950
  - 954
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: an owner can approve a transaction hash by calling approveHash from its own account
  for: [notes]
- id: erc1271
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 895
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner's approval is asked through ERC-1271
  for: [action, justification, notes]
- id: swap
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 392
  - 408
  has: owners[prevOwner] = newOwner;
  says: swapOwner replaces an owner with a new address
  for: [action, justification]
- id: self-only
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  lines:
  - 392
  - 394
  has: authorized
  says: swapOwner carries the authorized modifier
  for: [action, justification]
- id: authorized
  source: '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  file: GnosisSafe.sol
  line: 7
  has: require(msg.sender == address(this)
  says: the authorized modifier admits only the Safe itself, so a transaction the owners approve
  for: [action, justification]
- id: threshold
  call: "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"
  fn: "getOwners()(address[])"
  is: ["0x705cb688d80a5c1bdd04a748d13ca3fabcf45cf5", "0x72490f48564a39ec879cb057e976074c1d05eee8", "0x3a9a1b6f83371dfa39da092ddedf526678b4c41b", "0xf4924c4ad35dba4dd9b6b8917491dd6a68edcd7e", "0xfffc0d3bb3ad95190dd7eba31e78938e80832c45"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x705cb688d80a5c1bdd04a748d13ca3fabcf45cf5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x72490f48564a39ec879cb057e976074c1d05eee8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x3a9a1b6f83371dfa39da092ddedf526678b4c41b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xf4924c4ad35dba4dd9b6b8917491dd6a68edcd7e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xfffc0d3bb3ad95190dd7eba31e78938e80832c45"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"
  fn: "VERSION()(string)"
  is: "1.1.1"
  says: "the Safe runs version 1.1.1"
  for: [notes]
- id: singleton
  storage: "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"
  slot: "0x0"
  is: "0x00000000000000000000000034cfac646f301356faa8b21e94227e3583fe3f5f"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"
  fn: "nonce()(uint256)"
  is: 44
  says: "the Safe has run 44 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"]
  is: 932071058699320412120
  says: "the Safe holds 932 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002d7993709b4bbb33dc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e1b02e4eca48af72303795a2f411241cd51bdd66f676d24730ef687f04ed4b6f76918975d58623b2f01c5dfe36595066a133fba63555bfb1beec0e68ac3daa431c4bacaa9e453cb80851bedcaf349a57170bf1dd0994b1ac4516c956ded817ac507b8073f413cd23007c414e2810bacafebe298ceae7c8ded6e50a2118c6cacc3c1c2c0d8ca5edaea207378632f13e2b72873f9747965c83e544c7e66726ce4220dc4a8840ee00af9d0950a7778d14c71e9a56be6d1b8f78631c3b880af6a5a2144b1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send 839 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002d7993709b4bbb33dc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e1b02e4eca48af72303795a2f411241cd51bdd66f676d24730ef687f04ed4b6f76918975d58623b2f01c5dfe36595066a133fba63555bfb1beec0e68ac3daa431c4bacaa9e453cb80851bedcaf349a57170bf1dd0994b1ac4516c956ded817ac507b8073f413cd23007c414e2810bacafebe298ceae7c8ded6e50a2118c6cacc3c1c2c0d8ca5edaea207378632f13e2b72873f9747965c83e544c7e66726ce4220dc4a8840ee00af9d0950a7778d14c71e9a56be6d1b8f78631c3b880af6a5a2144b1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002d7993709b4bbb33dc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e1b02e4eca48af72303795a2f411241cd51bdd66f676d24730ef687f04ed4b6f76918975d58623b2f01c5dfe36595066a133fba63555bfb1beec0e68ac3daa431c4bacaa9e453cb80851bedcaf349a57170bf1dd0994b1ac4516c956ded817ac507b8073f413cd23007c414e2810bacafebe298ceae7c8ded6e50a2118c6cacc3c1c2c0d8ca5edaea207378632f13e2b72873f9747965c83e544c7e66726ce4220dc4a8840ee00af9d0950a7778d14c71e9a56be6d1b8f78631c3b880af6a5a2144b1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000705cb688d80a5c1bdd04a748d13ca3fabcf45cf5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000705cb688d80a5c1bdd04a748d13ca3fabcf45cf5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"]
  is: 840903560
  says: "the Safe holds 8.41 aEthWBTC"
  for: [what, notes]
- id: taken-2
  call: "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"
  data: "0x6a7612020000000000000000000000005ee5bf7ae06d1be5997a1a72006fe6c607ec6de80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000000000000000321f2b880000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c334c0a616f2e7bef7257b51abfb428980130c3967e72708381ce8b252a290d4510a3301ba60882be5f7caa08a20aadecdcca98143df7005aa24548fda293e91221cf26c6dfb0c8444f67a1f47063861cb6932820f135b09ba652a72d4a53dc7167144767d5ce0d5739beb5d6457190713362948186ea0d70892d5dee2a8ce9419461b4cbf7a49e1b38e55e01191b489ff8c2281f6aa1d93089521c78698870231b0850c805a3d2893210ced9a979ecae945b96fcc839676effe19ae06a66ea0217f001c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 8.41 aEthWBTC to a stranger"
  for: [what, notes]
- id: debt-aave3
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61"]
  is: [183199646136387, 36028133540329, 112363579830144, 8421, 8100, 4282491214075873284]
  says: "Aave counts $1.8M of this Safe's deposits and $0.4M of its debt"
  for: [what, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take what it holds, above all 932 aEthWETH and 8.41 aEthWBTC, less the $0.4M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x34cfac646f301356faa8b21e94227e3583fe3f5f#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send 839 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x34cfac646f301356faa8b21e94227e3583fe3f5f
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x61fa1ec0a0ce383ae6d60f2dc6257881cf5e7a61: verified, name Proxy
- Sourcify for 0x34cfac646f301356faa8b21e94227e3583fe3f5f: verified, name GnosisSafe
- value at block 26,738,500: 0.97 ETH + 10 priced tokens = $1,478,535, of it $1,471,748 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 932 aEthWETH ($1.4M), 8.41 aEthWBTC ($0.4M). It owes $0.4M to Aave. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. Other accounts left $10.3M, the largest 0xac2b003a with $9.2M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).

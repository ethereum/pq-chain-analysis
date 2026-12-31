---
id: gnosissafe-529619a1-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x529619a10129396a2f642cae32099c1ea7fa2834"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x529619a10129396a2f642cae32099c1ea7fa2834#code
  proxy_of: "0x34cfac646f301356faa8b21e94227e3583fe3f5f"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 100077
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
  call: "0x529619a10129396a2f642cae32099c1ea7fa2834"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x529619a10129396a2f642cae32099c1ea7fa2834"
  fn: "getOwners()(address[])"
  is: ["0x957947b78857811a7c7bf62a0c6cd23c87adc7cc", "0x6a75d4dda3849f6755a0f83e5f9f29a4c9461eb3", "0x72b7bddfd2ab1bab6fce0aa8c3ba38953c3a4cef", "0x8f02b4a44eacd9b8ee7739aa0ba58833dd45d002", "0xf8b3b2ae2c97799249874a32f033b931e59fc349", "0x34eb88ead486a09cacd8dabe013682dc5f1dc41d"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x957947b78857811a7c7bf62a0c6cd23c87adc7cc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x6a75d4dda3849f6755a0f83e5f9f29a4c9461eb3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x72b7bddfd2ab1bab6fce0aa8c3ba38953c3a4cef"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x8f02b4a44eacd9b8ee7739aa0ba58833dd45d002"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xf8b3b2ae2c97799249874a32f033b931e59fc349"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x34eb88ead486a09cacd8dabe013682dc5f1dc41d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x529619a10129396a2f642cae32099c1ea7fa2834"
  fn: "VERSION()(string)"
  is: "1.1.1"
  says: "the Safe runs version 1.1.1"
  for: [notes]
- id: singleton
  storage: "0x529619a10129396a2f642cae32099c1ea7fa2834"
  slot: "0x0"
  is: "0x00000000000000000000000034cfac646f301356faa8b21e94227e3583fe3f5f"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x529619a10129396a2f642cae32099c1ea7fa2834"
  fn: "nonce()(uint256)"
  is: 294
  says: "the Safe has run 294 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x529619a10129396a2f642cae32099c1ea7fa2834"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x529619a10129396a2f642cae32099c1ea7fa2834"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x8c106eedad96553e64287a5a6839c3cc78afa3d0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x529619a10129396a2f642cae32099c1ea7fa2834"]
  is: 2777966098292595686417267
  says: "the Safe holds 2,777,966 gtusdcp"
  for: [what, evidence-3]
- id: taken
  call: "0x529619a10129396a2f642cae32099c1ea7fa2834"
  data: "0x6a7612020000000000000000000000008c106eedad96553e64287a5a6839c3cc78afa3d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000024c41d80ca5edeae8a373000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104695b761061c90485801d1137022360e3647af7238b4b70ceb29427483ede04a92763a00f787abb23fe6f1aa5b5801e2bad138f3b169bdf12ad78414986f1f74b1c049df7f2c89d6e823ca644bf8ab68671d6b24fbf3b4dfc9fbf3cf02c7336d3d24585605ed0160fc1be1e6e985049a165d01190f830a1367fb9c6d37e22cbd2bd1cc52aa4296d24ac93cb4498a7389f0dea0febf3c3a6bc1c1d16e0f7cb7f99ae5371b4e032ca27319d41c584286de00a28ec4fc0d83d0fff9816ec543a1ec093561beed305e1a56c83fdbb23c5426465ac28ec3abe1f44c8b0d0012554593bfcbf992b34ae3992465256a424056b3ec2f3027a5d84c4186f56ca809dde609de2913d1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x529619a10129396a2f642cae32099c1ea7fa2834":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the gtusdcp to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x529619a10129396a2f642cae32099c1ea7fa2834"
  data: "0x6a7612020000000000000000000000008c106eedad96553e64287a5a6839c3cc78afa3d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000024c41d80ca5edeae8a373000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104695b761061c90485801d1137022360e3647af7238b4b70ceb29427483ede04a92763a00f787abb23fe6f1aa5b5801e2bad138f3b169bdf12ad78414986f1f74b1c049df7f2c89d6e823ca644bf8ab68671d6b24fbf3b4dfc9fbf3cf02c7336d3d24585605ed0160fc1be1e6e985049a165d01190f830a1367fb9c6d37e22cbd2bd1cc52aa4296d24ac93cb4498a7389f0dea0febf3c3a6bc1c1d16e0f7cb7f99ae5371b4e032ca27319d41c584286de00a28ec4fc0d83d0fff9816ec543a1ec093561beed305e1a56c83fdbb23c5426465ac28ec3abe1f44c8b0d0012554593bfcbf992b34ae3992465256a424056b3ec2f3027a5d84c4186f56ca809dde609de2913d1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x529619a10129396a2f642cae32099c1ea7fa2834"
  data: "0x6a7612020000000000000000000000008c106eedad96553e64287a5a6839c3cc78afa3d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000024c41d80ca5edeae8a373000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104695b761061c90485801d1137022360e3647af7238b4b70ceb29427483ede04a92763a00f787abb23fe6f1aa5b5801e2bad138f3b169bdf12ad78414986f1f74b1c049df7f2c89d6e823ca644bf8ab68671d6b24fbf3b4dfc9fbf3cf02c7336d3d24585605ed0160fc1be1e6e985049a165d01190f830a1367fb9c6d37e22cbd2bd1cc52aa4296d24ac93cb4498a7389f0dea0febf3c3a6bc1c1d16e0f7cb7f99ae5371b4e032ca27319d41c584286de00a28ec4fc0d83d0fff9816ec543a1ec093561beed305e1a56c83fdbb23c5426465ac28ec3abe1f44c8b0d0012554593bfcbf992b34ae3992465256a424056b3ec2f3027a5d84c4186f56ca809dde609de2913d1b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x529619a10129396a2f642cae32099c1ea7fa2834":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x529619a10129396a2f642cae32099c1ea7fa2834"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000957947b78857811a7c7bf62a0c6cd23c87adc7cc000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x529619a10129396a2f642cae32099c1ea7fa2834"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x529619a10129396a2f642cae32099c1ea7fa2834"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000957947b78857811a7c7bf62a0c6cd23c87adc7cc000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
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

This Safe runs any transaction that four of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 2,777,966 gtusdcp.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x34cfac646f301356faa8b21e94227e3583fe3f5f#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x529619a10129396a2f642cae32099c1ea7fa2834#readProxyContract) needs four of its six owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [gtusdcp](https://etherscan.io/address/0x8c106eedad96553e64287a5a6839c3cc78afa3d0?a=0x529619a10129396a2f642cae32099c1ea7fa2834) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x34cfac646f301356faa8b21e94227e3583fe3f5f
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x529619a10129396a2f642cae32099c1ea7fa2834: verified, name Proxy
- Sourcify for 0x34cfac646f301356faa8b21e94227e3583fe3f5f: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 3 priced tokens = $100,077
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 2,777,966 gtusdcp ($2.9M), 100,100 USDC ($0.1M). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. Other accounts left $10.9M, the largest 0xb08ab433 with $4.8M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.

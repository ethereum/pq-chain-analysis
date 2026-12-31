---
id: safe-2a7bc142-owner-ecdsa-keys
format: 2
title: Safe multisig lets a quantum attacker with owner ECDSA keys move its assets
status: confirmed
severity: MEDIUM
justification: Owners approve via ECDSA; MEDIUM since owners can swap EOAs for post-quantum signer contracts in
  place.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a7bc14200aafde5b8541683f7131c8117079b59'
  name: Safe
  code: verified
  code_url: https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code
  proxy_of: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  copies: 1
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Replace EOA owners with post-quantum signer contracts via swapOwner, which are checked through isValidSignature.
evidence_level: source
checks:
- id: c1
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 325
  has: currentOwner = ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", dataHash)), v - 4,
    r, s);
  says: eth_sign flow recovers the signer with ecrecover.
  for:
  - evidence-2
  - what
- id: c2
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: Default flow recovers the signer with ecrecover.
  for:
  - evidence-1
  - justification
  - what
- id: v0
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature)
  line: 315
  says: Contract owners are verified via ERC-1271 with the full signature.
  for:
  - action
  - evidence-3
  - justification
  - what
- id: own
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  has: owners[currentOwner] != address(0)
  line: 331
  says: The recovered signer must be an owner.
  for:
  - what
- id: threshold
  call: '0x2a7bc14200aafde5b8541683f7131c8117079b59'
  fn: getThreshold()(uint256)
  args: []
  is: '2'
  says: the Safe runs a transaction on two owner approvals
  for:
  - what
  - notes
- id: singleton
  storage: "0x2a7bc14200aafde5b8541683f7131c8117079b59"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "the proxy's singleton, read from slot 0, is 0x41675c09, Safe 1.4.1 and not its L2 build"
  for: [notes, proxy_of]
- id: version
  call: "0x2a7bc14200aafde5b8541683f7131c8117079b59"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe answers version 1.4.1"
  for: [notes]
- id: owners
  call: "0x2a7bc14200aafde5b8541683f7131c8117079b59"
  fn: "getOwners()(address[])"
  is: ["0x7161d289261a7814b447d3c078fbb4a2908ec994", "0xb29ebfdc14b1a1161c81c4bb79e713e6655023ac", "0xa005b5bb7ec1d57e20dcf92e03f2589b2c2beacf"]
  says: "its three owners"
  for: [what, notes]
- id: owner-1-key
  code: "0x7161d289261a7814b447d3c078fbb4a2908ec994"
  is: empty
  says: "this owner has no code: it signs with an ECDSA key"
  for: [what, notes]
- id: owner-2-key
  code: "0xb29ebfdc14b1a1161c81c4bb79e713e6655023ac"
  is: empty
  says: "this owner has no code: it signs with an ECDSA key"
  for: [what, notes]
- id: owner-3-key
  code: "0xa005b5bb7ec1d57e20dcf92e03f2589b2c2beacf"
  is: empty
  says: "this owner has no code: it signs with an ECDSA key"
  for: [what, notes]
- id: no-guard
  storage: "0x2a7bc14200aafde5b8541683f7131c8117079b59"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the transaction guard slot is empty"
  for: [notes]
- id: modules
  call: "0x2a7bc14200aafde5b8541683f7131c8117079b59"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", "10"]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification, notes]
- id: no-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x2a7bc14200aafde5b8541683f7131c8117079b59"]
  is: 0
  says: "the Safe holds no ETH"
  for: [notes]
- id: no-bard
  call: "0xf0db65d17e30a966c2ae6a21f6bba71cea6e9754"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2a7bc14200aafde5b8541683f7131c8117079b59"]
  is: 0
  says: "and no BARD, the only token it ever received"
  for: [notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: eip-8151-impact
  who: Claude (source of 1.3.0 read, two real transactions replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
reviews:
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the Safe moves what it holds only with its owners' threshold of approvals, so its funds are the owners', and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "22767cd7de1fd3c2d05f872880682c79a9f30c988295173611f1d65a37f3c567"
related: []
---

## What happens

This Safe accepts owner approvals recovered with ecrecover from secp256k1 signatures. A quantum attacker who recovers threshold-many owner keys can sign transactions that this Safe accepts as theirs. Contract owners are checked through their own isValidSignature instead.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers the signer with ecrecover(dataHash, v, r, s).
- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) also accepts eth_sign-prefixed ECDSA signatures when v > 30.
- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) checks contract owners with isValidSignature on the full signature.

## Reviewer notes

### Mechanism

The proxy delegates to singleton 0x41675c09 (Safe 1.4.1). In checkNSignatures (Safe.sol lines 286-333) each 65-byte slot is dispatched on v. v == 0 is a contract signature checked through ISignatureValidator.isValidSignature (line 315). v == 1 is approveHash or msg.sender (line 321). v > 30 is ecrecover of the eth_sign-prefixed hash (line 325). Otherwise the signer is ecrecover(dataHash, v, r, s) (line 329). Line 331 requires each recovered address to be an owner, in ascending order. EOA owners are therefore satisfied by secp256k1 keys, so forging threshold-many of them passes execTransaction. Owner changes such as swapOwner need the same threshold.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Read at block 26,438,999: the singleton in slot 0 is 0x41675c09 (Safe 1.4.1, not the L2 build); three owners, all plain keys, two of them needed; the guard slot is empty. No module is enabled.
- `whose` is empty: the Safe holds no ETH and no BARD at the block, and Etherscan's full lists show that it never received ETH or another token.
- `contract.project` is empty: the team that has to act is the key holders, and no check names them.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-31: project: safe removed and the unbacked whose emptied (#6921's ruling, #6978); singleton, owners, guard and modules checked.
- 2026-12-31: checks for the empty balances and for swapOwner added (#6978).

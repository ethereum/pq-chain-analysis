---
id: gnosissafel2-ba555fef-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xba555fef68c54d94ed19b564b1791e088d79b5cf"
  name: "GnosisSafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xba555fef68c54d94ed19b564b1791e088d79b5cf#code
  proxy_of: "0x3e5c63644e683549055b9be8653de26e0b4cd36e"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 9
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
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0x3e5c63644e683549055b9be8653de26e0b4cd36e'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xba555fef68c54d94ed19b564b1791e088d79b5cf"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xba555fef68c54d94ed19b564b1791e088d79b5cf"
  fn: "getOwners()(address[])"
  is: ["0x8d9cb3289599328da3c23073b7a9d6c1052a9cca", "0x184738458c147c68b1bcd81973ba972b7c5eb43e", "0xc3e9d7f4fd4bc7486713c6a5bd76b4868a1027a8", "0x9c4a3a87e0ad41d6988c52198187372615b78197", "0xba2257a70fe17bf683f3737997f0acbfc9280a6e"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x8d9cb3289599328da3c23073b7a9d6c1052a9cca"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x184738458c147c68b1bcd81973ba972b7c5eb43e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xc3e9d7f4fd4bc7486713c6a5bd76b4868a1027a8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x9c4a3a87e0ad41d6988c52198187372615b78197"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xba2257a70fe17bf683f3737997f0acbfc9280a6e"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-5-need
  call: "0xba2257a70fe17bf683f3737997f0acbfc9280a6e"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0xba555fef68c54d94ed19b564b1791e088d79b5cf"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xba555fef68c54d94ed19b564b1791e088d79b5cf"
  slot: "0x0"
  is: "0x0000000000000000000000003e5c63644e683549055b9be8653de26e0b4cd36e"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xba555fef68c54d94ed19b564b1791e088d79b5cf"
  fn: "nonce()(uint256)"
  is: 68
  says: "the Safe has run 68 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xba555fef68c54d94ed19b564b1791e088d79b5cf"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xba555fef68c54d94ed19b564b1791e088d79b5cf"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xba555fef68c54d94ed19b564b1791e088d79b5cf"]
  is: 6000000000000000
  says: "the Safe holds 0.01 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xba555fef68c54d94ed19b564b1791e088d79b5cf"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000001550f7dca7000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3034e49d99ae79e90474dadb428107d90c4b3a720a428ce70709aa88ebf7d0f1f2e399ded8aa55aefc0c8abdfda72c8b9322332f49fd6a918ee25c91aa8673ee11cd673d08ee9a61d8456687942642f96b33d5fd22e521b33a3fbc1f2000b5141f40e7d35663609e3be28b7e7845e7615e9d46be7b8fa1f63d95c75e50d344081ab1c255c558a69ed198d05316791d3061caeb0ec0c48e85dddfe63682e3cf359f3df68e7b4a57ddbc2799a03204a985d72945fe3b13a5cb80a20ddbfdf97a4717d7c1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xba555fef68c54d94ed19b564b1791e088d79b5cf":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xba555fef68c54d94ed19b564b1791e088d79b5cf"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000001550f7dca7000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3034e49d99ae79e90474dadb428107d90c4b3a720a428ce70709aa88ebf7d0f1f2e399ded8aa55aefc0c8abdfda72c8b9322332f49fd6a918ee25c91aa8673ee11cd673d08ee9a61d8456687942642f96b33d5fd22e521b33a3fbc1f2000b5141f40e7d35663609e3be28b7e7845e7615e9d46be7b8fa1f63d95c75e50d344081ab1c255c558a69ed198d05316791d3061caeb0ec0c48e85dddfe63682e3cf359f3df68e7b4a57ddbc2799a03204a985d72945fe3b13a5cb80a20ddbfdf97a4717d7c1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xba555fef68c54d94ed19b564b1791e088d79b5cf"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000001550f7dca7000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3034e49d99ae79e90474dadb428107d90c4b3a720a428ce70709aa88ebf7d0f1f2e399ded8aa55aefc0c8abdfda72c8b9322332f49fd6a918ee25c91aa8673ee11cd673d08ee9a61d8456687942642f96b33d5fd22e521b33a3fbc1f2000b5141f40e7d35663609e3be28b7e7845e7615e9d46be7b8fa1f63d95c75e50d344081ab1c255c558a69ed198d05316791d3061caeb0ec0c48e85dddfe63682e3cf359f3df68e7b4a57ddbc2799a03204a985d72945fe3b13a5cb80a20ddbfdf97a4717d7c1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xba555fef68c54d94ed19b564b1791e088d79b5cf":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xba555fef68c54d94ed19b564b1791e088d79b5cf"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008d9cb3289599328da3c23073b7a9d6c1052a9cca000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xba555fef68c54d94ed19b564b1791e088d79b5cf"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xba555fef68c54d94ed19b564b1791e088d79b5cf"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008d9cb3289599328da3c23073b7a9d6c1052a9cca000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/051de587b0ab9f9f1426e62d636b087b163929cf/safe-cards/whose/group-b1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. Four owners are ECDSA keys, and one is itself a Safe. A quantum attacker who derives three of them can take all it holds, above all 0.01 ETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3e5c63644e683549055b9be8653de26e0b4cd36e#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xba555fef68c54d94ed19b564b1791e088d79b5cf#readProxyContract) needs three of its five owners; four are keys and one is itself a Safe.
- In a simulation, three test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xba555fef68c54d94ed19b564b1791e088d79b5cf) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x3e5c63644e683549055b9be8653de26e0b4cd36e
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xba555fef68c54d94ed19b564b1791e088d79b5cf: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0x3e5c63644e683549055b9be8653de26e0b4cd36e: verified, name GnosisSafeL2
- value at block 26,740,000: 0.01 ETH + 0 priced tokens = $9
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: JAAA $1.64M. `value.usd` counts none of it: our tool has no price for it. That price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xc3e9d7f4 paid in $19k; the owners took out nothing. 0xdb5b6751 paid in $2k, and gave an owner most of its ETH before that owner ran the Safe. Two former owners count as owners. Of what it holds today, under 1% is shown to be the owners'. The rest came from other accounts, the most from 0x8cc2d3f1 ($2.2M), 0x00680ce5 ($1.0M), 0xca5d6e2e ($400k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

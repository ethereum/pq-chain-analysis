---
id: safe-16fed1b7-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 7263630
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"
  fn: "getOwners()(address[])"
  is: ["0x68f09b5061706283045fff9b33fad600726b0223", "0x801e1fc4d752c1b7c5a083892e75ed77b7d9fb53", "0x725f818b93740fc7c814fb314a5861667efd7e6f", "0x50efa44d20b5b21083006e3d99744fee17fbc12b"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x68f09b5061706283045fff9b33fad600726b0223"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x801e1fc4d752c1b7c5a083892e75ed77b7d9fb53"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x725f818b93740fc7c814fb314a5861667efd7e6f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x50efa44d20b5b21083006e3d99744fee17fbc12b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"
  fn: "nonce()(uint256)"
  is: 25
  says: "the Safe has run 25 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x23878914efe38d27c4d67ab83ed1b93a74d4086a"
  fn: "balanceOf(address)(uint256)"
  args: ["0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"]
  is: 4426889488313
  says: "the Safe holds 4,426,889 aEthUSDT"
  for: [what, evidence-3]
- id: taken
  call: "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000406b72ce7b900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008289fac7f0c6d4029876a24df4ed4c7a8fca4af7e73c89b790f8fb507c98364fe63151b658a8fceefec6388e24e681dbe3a2224fa624bea539d97d3f732d9d6a301b95b360808febf7942e01b6ef641d7f042b5c57f1ba0fb03159ad1772bf6974e23a1b2a12def2dd9748c7e797ff8f79ab9d28388cc93d16913c994acaf089ece91b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aEthUSDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000406b72ce7b900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008289fac7f0c6d4029876a24df4ed4c7a8fca4af7e73c89b790f8fb507c98364fe63151b658a8fceefec6388e24e681dbe3a2224fa624bea539d97d3f732d9d6a301b95b360808febf7942e01b6ef641d7f042b5c57f1ba0fb03159ad1772bf6974e23a1b2a12def2dd9748c7e797ff8f79ab9d28388cc93d16913c994acaf089ece91b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"
  data: "0x6a76120200000000000000000000000023878914efe38d27c4d67ab83ed1b93a74d4086a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000406b72ce7b900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008289fac7f0c6d4029876a24df4ed4c7a8fca4af7e73c89b790f8fb507c98364fe63151b658a8fceefec6388e24e681dbe3a2224fa624bea539d97d3f732d9d6a301b95b360808febf7942e01b6ef641d7f042b5c57f1ba0fb03159ad1772bf6974e23a1b2a12def2dd9748c7e797ff8f79ab9d28388cc93d16913c994acaf089ece91b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000068f09b5061706283045fff9b33fad600726b0223000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000068f09b5061706283045fff9b33fad600726b0223000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"]
  is: 2841858835288
  says: "the Safe holds 2,841,859 aEthUSDC"
  for: [what, notes]
- id: taken-2
  call: "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000000000000295abfc83580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824b7ddf33505bcc705c4b0ae877d9ac427cd940c9bcf66f6895dddf7a5389b9fb2075f2207f8fafef8bced2b75bdff0bc43b83774bee0c7d7989e082ff9620ada1bfacb28985ee93f89dc52ce2e723ea7f097007cb981fc256ce7bd0f39e3fe5fd828e56113dcc3272beded0ed7f8b3a9c03931f5fff6a62b1c3705a8c36c161c4a1c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 2,841,859 aEthUSDC to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x3afdc9bca9213a35503b077a6072f3d0d5ab0840"
  fn: "balanceOf(address)(uint256)"
  args: ["0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee"]
  is: 1812255324679
  says: "the Safe holds 1,812,255 cUSDTv3"
  for: [what, notes]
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

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 4,426,889 aEthUSDT, 2,841,859 aEthUSDC and 1,812,255 cUSDTv3.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [aEthUSDT](https://etherscan.io/address/0x23878914efe38d27c4d67ab83ed1b93a74d4086a?a=0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x16fed1b7be7f923d0bd57205ad1670cdd00fc2ee: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $7,263,630, of it $7,263,630 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 4,426,889 aEthUSDT ($4.4M), 2,841,859 aEthUSDC ($2.8M), 1,812,255 cUSDTv3 ($1.8M), 1,207,197 cUSDCv3 ($1.2M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. No owner paid in. Others left $8.2M: 0xc1c87076 $7.2M and 0x05ff6964 $1.0M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or held for others? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: who paid in read; `whose` stays open (#6881).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).

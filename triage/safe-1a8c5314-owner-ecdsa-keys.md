---
id: safe-1a8c5314-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1a8c53147e7b61c015159723408762fc60a34d17#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4116988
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
  call: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  fn: "getOwners()(address[])"
  is: ["0xcc8d98f28eb557a5372510e8494d62f12d30a7e8", "0x9b6b65b9e8302908a13b4036800c258682cf279b", "0x9d50017443edeb838eb38b7a02c71d248bd64fc4"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xcc8d98f28eb557a5372510e8494d62f12d30a7e8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x9b6b65b9e8302908a13b4036800c258682cf279b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x9d50017443edeb838eb38b7a02c71d248bd64fc4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  fn: "nonce()(uint256)"
  is: 322
  says: "the Safe has run 322 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x3e6f23ad3a3c128e77e4826ee147d2ac09bd132c"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, a Zodiac Roles module"
  for: [what, action, notes]
- id: role-members
  call: "0x3e6f23ad3a3c128e77e4826ee147d2ac09bd132c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no account may act through it"
  for: [what, action, notes]
- id: role-owner
  call: "0x3e6f23ad3a3c128e77e4826ee147d2ac09bd132c"
  fn: "owner()(address)"
  is: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  says: "only this Safe can add one"
  for: [action, notes]
- id: module-off
  call: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003e6f23ad3a3c128e77e4826ee147d2ac09bd132c"
  from: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1a8c53147e7b61c015159723408762fc60a34d17"]
  is: 3217941432992
  says: "the Safe holds 3,217,941 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002ed3c418aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082042b046b4ed0e85b4dc4943b972bd26b914a2be6762266afe7537b9a8a7a40a3028c209cbe6c8941185c4c2de6316023170d6c442354c1daed38067d99ee46521cf21b3d4f971b0264477437d1de3ab62266edb025fe1d0072b1fa826c7317114a79b2eefc2b117877426cf86005c537659fb1ad0996f879a3208b1637c8885a421b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1a8c53147e7b61c015159723408762fc60a34d17":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002ed3c418aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082042b046b4ed0e85b4dc4943b972bd26b914a2be6762266afe7537b9a8a7a40a3028c209cbe6c8941185c4c2de6316023170d6c442354c1daed38067d99ee46521cf21b3d4f971b0264477437d1de3ab62266edb025fe1d0072b1fa826c7317114a79b2eefc2b117877426cf86005c537659fb1ad0996f879a3208b1637c8885a421b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000002ed3c418aa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082042b046b4ed0e85b4dc4943b972bd26b914a2be6762266afe7537b9a8a7a40a3028c209cbe6c8941185c4c2de6316023170d6c442354c1daed38067d99ee46521cf21b3d4f971b0264477437d1de3ab62266edb025fe1d0072b1fa826c7317114a79b2eefc2b117877426cf86005c537659fb1ad0996f879a3208b1637c8885a421b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1a8c53147e7b61c015159723408762fc60a34d17":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cc8d98f28eb557a5372510e8494d62f12d30a7e8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x1a8c53147e7b61c015159723408762fc60a34d17"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cc8d98f28eb557a5372510e8494d62f12d30a7e8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/6dcdf95fa37584c5c9f15bb88b3db258e4c12fb9/safe-cards/whose/group-4.md"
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

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 3,217,941 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x1a8c53147e7b61c015159723408762fc60a34d17#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x1a8c53147e7b61c015159723408762fc60a34d17) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 170 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x1a8c53147e7b61c015159723408762fc60a34d17: verified, name Proxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 3 priced tokens = $4,116,988
- A Roles module is enabled, but it has no members, so no other key acts through it. Only the Safe itself can add one. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDC $3.22M, USDT $899k.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Two former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xe11970f2 ($121.7M), 0x5f7a4c11 ($43.8M), 0x72be8c14 ($41.1M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

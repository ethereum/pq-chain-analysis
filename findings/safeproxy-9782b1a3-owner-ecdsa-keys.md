---
id: safeproxy-9782b1a3-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-12 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9782b1a3bdd52f8f7fc024171a4d149ebada390a#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3907811
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"
  fn: "getOwners()(address[])"
  is: ["0x1d3695f766e9a60de123abb61f9ffdc870e8707e", "0xb0e64bb0c3fb270655f22376931a8fa70a80a1bc", "0x0372210b1cb613895ee269bdf956cd06ac7a03ed", "0x5ecc5a14bcdaf045f33b655714f4499d8cdc701a", "0xf79829efff15a02d67deff65d23bbe6a464a3644", "0x1cb83077467c82624bc84f49a1e8d1b0c7e6d91a", "0xa34a6fe7fb83f5688624030a387ceb76613ead3b", "0x6c8634edbdb34bf8d2d97e38e73d52b357440ba8", "0xfa6fc6120293c161a49ef136fa7ad26050e564fe", "0x613b564061d681ef8e1f155ac09a1eaf615368d4", "0x1bb7b4c47a7cedabf91327b89b8c8299bb8914f1", "0xbe10889f4cd93f22d98be8bdb97e93c42c15bec9"]
  says: "the twelve owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x1d3695f766e9a60de123abb61f9ffdc870e8707e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xb0e64bb0c3fb270655f22376931a8fa70a80a1bc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x0372210b1cb613895ee269bdf956cd06ac7a03ed"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x5ecc5a14bcdaf045f33b655714f4499d8cdc701a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xf79829efff15a02d67deff65d23bbe6a464a3644"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x1cb83077467c82624bc84f49a1e8d1b0c7e6d91a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xa34a6fe7fb83f5688624030a387ceb76613ead3b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x6c8634edbdb34bf8d2d97e38e73d52b357440ba8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0xfa6fc6120293c161a49ef136fa7ad26050e564fe"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-10
  code: "0x613b564061d681ef8e1f155ac09a1eaf615368d4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-11
  code: "0x1bb7b4c47a7cedabf91327b89b8c8299bb8914f1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-12
  code: "0xbe10889f4cd93f22d98be8bdb97e93c42c15bec9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"
  fn: "nonce()(uint256)"
  is: 14
  says: "the Safe has run 14 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"]
  is: 3349175403218177806546
  says: "the Safe holds 3,349 aEthwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005ac792a2447f936869000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082386b9c33fa18348281b3f73c6c4349ee5ad045b0cbca52240bb76711f25d74177a5260aed0b9f3a4ff82f5239f3e90dc5b9bfcce42ee9046c58d193b30e79ae21be9c45a82f348e322f924772a033c51b5a0630da3182d56233e826c7aced323a67ccded26249f89e613430317ff7bc64fa00f3b6c7276744c364f4d38082179551b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 1,675 of the aEthwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005ac792a2447f936869000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082386b9c33fa18348281b3f73c6c4349ee5ad045b0cbca52240bb76711f25d74177a5260aed0b9f3a4ff82f5239f3e90dc5b9bfcce42ee9046c58d193b30e79ae21be9c45a82f348e322f924772a033c51b5a0630da3182d56233e826c7aced323a67ccded26249f89e613430317ff7bc64fa00f3b6c7276744c364f4d38082179551b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005ac792a2447f936869000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082386b9c33fa18348281b3f73c6c4349ee5ad045b0cbca52240bb76711f25d74177a5260aed0b9f3a4ff82f5239f3e90dc5b9bfcce42ee9046c58d193b30e79ae21be9c45a82f348e322f924772a033c51b5a0630da3182d56233e826c7aced323a67ccded26249f89e613430317ff7bc64fa00f3b6c7276744c364f4d38082179551b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001d3695f766e9a60de123abb61f9ffdc870e8707e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001d3695f766e9a60de123abb61f9ffdc870e8707e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x9782b1a3bdd52f8f7fc024171a4d149ebada390a"]
  is: [643778596779936, 251106513784318, 257478577671831, 8200, 7900, 2102288950628231832]
  says: "Aave counts $6.4M of this Safe's deposits and $2.5M of its debt"
  for: [what, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run clean: ECDSA owners, a test key set moves the funds, owners can swap in contract signers: class (a), MEDIUM."
  claims: "31e9a69e29e24fbca99ff0028de9ae5adf462a2d2fd6b42640475b79ecad7dd9"
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run clean: ECDSA owners, a test key set moves the funds, owners can swap in contract signers: class (a), MEDIUM."
  claims: "67a2c293e2c41567fd94d5d538a512b629008d0f66142077567ccf5dc023b71d"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $3,907,811 (was $0), equal to the file; only value, its words and a History line changed; selector fits the singleton."
  claims: "4f7101b84d6facd25232ba4fc2bbc0fcb7b2bcf10ed83a7373605cdb1719b40f"
related: []
---

## What happens

This Safe runs any transaction that two of its twelve owners sign. All twelve owners are ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 3,349 aEthwstETH, less the $2.5M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9782b1a3bdd52f8f7fc024171a4d149ebada390a#readProxyContract) needs two of its twelve owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 1,675 [aEthwstETH](https://etherscan.io/address/0x0b925ed163218f6662a35e0f0371ac234f9e9371?a=0x9782b1a3bdd52f8f7fc024171a4d149ebada390a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x9782b1a3bdd52f8f7fc024171a4d149ebada390a: verified, name SafeProxy
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $3,907,811, of it $3,907,811 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $6.4M of deposits against $2.5M of debt, so $3.9M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, not re-run here. It covers every transfer of ETH and of about 280 priced tokens into or out of the Safe, matched by full address and counted once by transaction hash and log index at the block's prices, and what a protocol paid straight to an owner in the Safe's own transactions. The owners' accounts paid in $3.3M and took out nothing. Other accounts left $0.9M, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` figures counted again by full address and with about 280 tokens (#6709); `mixed` holds.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).

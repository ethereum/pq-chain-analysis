---
id: safe-9d982061-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9d9820615298380d2f51b3f8c9abefb676da3263#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 7670394
  whose:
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
  call: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  fn: "getOwners()(address[])"
  is: ["0xa8c85045c91d59b07d87b6bd3667e781c7973091", "0x31dc6d8afd5a379ea168c21da87f376d67c4ebf5", "0x5cdbdb436ed3c1a588aa936ff8ec8ccc943f407a", "0x9de6de21007312eeb6cd90500ffecafec297b70d"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa8c85045c91d59b07d87b6bd3667e781c7973091"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x31dc6d8afd5a379ea168c21da87f376d67c4ebf5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x5cdbdb436ed3c1a588aa936ff8ec8ccc943f407a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x9de6de21007312eeb6cd90500ffecafec297b70d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  fn: "nonce()(uint256)"
  is: 60
  says: "the Safe has run 60 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa3931d71877c0e7a3148cb7eb4463524fec27fbd"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9d9820615298380d2f51b3f8c9abefb676da3263"]
  is: 6840598447038157226783162
  says: "the Safe holds 6,840,598 sUSDS"
  for: [what, evidence-3]
- id: taken
  call: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000005a88d95b9f953292431ba00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008265eae8aba6cbf708c1d29dd438497df665effc124b808087fa45f88d19a505e133d560ada52aa88fc63ee4efa20c7687bfc66cbf63e3aec85b4c7118e728cc261c6dfd4e2f6dbc9c80c2c5a5318cf4fb1817540c9e43513babce951b9bbbd17f7726de26674b034e2aeff7f1d93a41daf4eac7a554ddcdbd7924f88d160f9ccdd11c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9d9820615298380d2f51b3f8c9abefb676da3263":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the sUSDS to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000005a88d95b9f953292431ba00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008265eae8aba6cbf708c1d29dd438497df665effc124b808087fa45f88d19a505e133d560ada52aa88fc63ee4efa20c7687bfc66cbf63e3aec85b4c7118e728cc261c6dfd4e2f6dbc9c80c2c5a5318cf4fb1817540c9e43513babce951b9bbbd17f7726de26674b034e2aeff7f1d93a41daf4eac7a554ddcdbd7924f88d160f9ccdd11c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  data: "0x6a761202000000000000000000000000a3931d71877c0e7a3148cb7eb4463524fec27fbd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000005a88d95b9f953292431ba00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008265eae8aba6cbf708c1d29dd438497df665effc124b808087fa45f88d19a505e133d560ada52aa88fc63ee4efa20c7687bfc66cbf63e3aec85b4c7118e728cc261c6dfd4e2f6dbc9c80c2c5a5318cf4fb1817540c9e43513babce951b9bbbd17f7726de26674b034e2aeff7f1d93a41daf4eac7a554ddcdbd7924f88d160f9ccdd11c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x9d9820615298380d2f51b3f8c9abefb676da3263":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a8c85045c91d59b07d87b6bd3667e781c7973091000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x9d9820615298380d2f51b3f8c9abefb676da3263"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a8c85045c91d59b07d87b6bd3667e781c7973091000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x86f4d92b25bd0838f36ee1168296def9b904e1f9"
  fn: "getOwners()(address[])"
  is: ["0x9de6de21007312eeb6cd90500ffecafec297b70d", "0x5cdbdb436ed3c1a588aa936ff8ec8ccc943f407a", "0x31dc6d8afd5a379ea168c21da87f376d67c4ebf5", "0xa8c85045c91d59b07d87b6bd3667e781c7973091"]
  says: "Safe 0x86f4d92b has four of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x86f4d92b25bd0838f36ee1168296def9b904e1f9"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
- id: shared-2
  call: "0xa8f2cf30556ba5a1be74b1db1d75d0c8104c1ddd"
  fn: "getOwners()(address[])"
  is: ["0x31dc6d8afd5a379ea168c21da87f376d67c4ebf5", "0x9de6de21007312eeb6cd90500ffecafec297b70d", "0x5cdbdb436ed3c1a588aa936ff8ec8ccc943f407a", "0xa8c85045c91d59b07d87b6bd3667e781c7973091"]
  says: "Safe 0xa8f2cf30 has four of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0xa8f2cf30556ba5a1be74b1db1d75d0c8104c1ddd"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
- id: shared-3
  call: "0x57fe3697e87782ec82ef872f0d266cdf479ada66"
  fn: "getOwners()(address[])"
  is: ["0x9de6de21007312eeb6cd90500ffecafec297b70d", "0x5cdbdb436ed3c1a588aa936ff8ec8ccc943f407a", "0x31dc6d8afd5a379ea168c21da87f376d67c4ebf5", "0xa8c85045c91d59b07d87b6bd3667e781c7973091"]
  says: "Safe 0x57fe3697 has four of the same owners"
  for: [what, notes]
- id: shared-3-need
  call: "0x57fe3697e87782ec82ef872f0d266cdf479ada66"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
- id: shared-4
  call: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  fn: "getOwners()(address[])"
  is: ["0x31dc6d8afd5a379ea168c21da87f376d67c4ebf5", "0x9de6de21007312eeb6cd90500ffecafec297b70d", "0x5cdbdb436ed3c1a588aa936ff8ec8ccc943f407a", "0xa8c85045c91d59b07d87b6bd3667e781c7973091"]
  says: "Safe 0x3d833036 has four of the same owners"
  for: [what, notes]
- id: shared-4-need
  call: "0x3d8330369f7efe5feb8062fce54d7b466492f3d3"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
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
related: [gnosissafe-86f4d92b-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 6,840,598 sUSDS. Two of the same keys also open four more Safes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x9d9820615298380d2f51b3f8c9abefb676da3263#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [sUSDS](https://etherscan.io/address/0xa3931d71877c0e7a3148cb7eb4463524fec27fbd?a=0x9d9820615298380d2f51b3f8c9abefb676da3263) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xff51a5898e281db6dfc7855790607438df2ca44b
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x9d9820615298380d2f51b3f8c9abefb676da3263: verified, name GnosisSafeProxy
- Sourcify for 0xff51a5898e281db6dfc7855790607438df2ca44b: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $7,670,394
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: sUSDS $7.67M.
- Shared keys: one forgery of two keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x86f4d92b (gnosissafe-86f4d92b-owner-ecdsa-keys); 0xa8f2cf30, $4.5M; 0x57fe3697, $1.6M; 0x3d833036, $1.5M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x8ee03eea, a wallet contract tied to the owners, paid in $5.2M; where that came from isn't read, so it doesn't count as theirs. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x8ee03eea ($5.2M), 0x57fe3697 ($5.0M), 0x86f4d92b ($4.2M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

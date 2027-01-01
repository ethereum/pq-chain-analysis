---
id: safe-a4d15886-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 5126500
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
  call: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
  fn: "getOwners()(address[])"
  is: ["0xf7104ad39080c53e2c8c74a34c34e622d8abe2c5", "0x5ca3f8eeba12d83408fc097c2dad79212456f20f", "0x5b72e13f78feb8f5b44392f2e32940d4f37fa313", "0x23cec92f92bde95e401f0a2b50b072a6069dfbd5", "0x9850b4f631f1cae37bb1c42c8004ffc2cd31dcbe", "0x00a74411ddbc50c04353543d5d3f4296936da645", "0xa40d7d22873001f0140d76afc0ff0779e4210ed0"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xf7104ad39080c53e2c8c74a34c34e622d8abe2c5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x5ca3f8eeba12d83408fc097c2dad79212456f20f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x5b72e13f78feb8f5b44392f2e32940d4f37fa313"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x23cec92f92bde95e401f0a2b50b072a6069dfbd5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x9850b4f631f1cae37bb1c42c8004ffc2cd31dcbe"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x00a74411ddbc50c04353543d5d3f4296936da645"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xa40d7d22873001f0140d76afc0ff0779e4210ed0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
  fn: "nonce()(uint256)"
  is: 1
  says: "the Safe has run 1 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xa4d15886fccda9b896ffbecde2433ff61f42a895"]
  is: 3330008000000000000000
  says: "the Safe holds 3,330 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000b48524f8dc88fc00000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104bb28b208ca59878080abecb059bf09ba0e38026d57463a412d0ff4f54ebe3fa41177a3d7bddbb9beba0e141fd68a9d3549274a186a1e0b70a1696658454f62c61c57046962a0e937430e222b498ee5e8a3504a67212765bb89ae90159ec3376da7394590d4b39f9dc3aa8de29931e69386e536f38cc5d6892c8c58b672e4cdac341c086791b1cbd7de38062be0b4f0b918409973f4e7ca515adfa4ed7be1bdf9a57f366d50960be0a989db20a81ca8c2cda564767e6abaf4ae14824b3fc9e181964e1b5a2b72d903336344fa6281d19dcef6f8a6961228ed5d55809a30f2f41de0c8732a0bf90cccffc1e23e4787ad47f6f1a5c4271cd1f3b2ce243ae97dadc24e229f1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa4d15886fccda9b896ffbecde2433ff61f42a895":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000b48524f8dc88fc00000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104bb28b208ca59878080abecb059bf09ba0e38026d57463a412d0ff4f54ebe3fa41177a3d7bddbb9beba0e141fd68a9d3549274a186a1e0b70a1696658454f62c61c57046962a0e937430e222b498ee5e8a3504a67212765bb89ae90159ec3376da7394590d4b39f9dc3aa8de29931e69386e536f38cc5d6892c8c58b672e4cdac341c086791b1cbd7de38062be0b4f0b918409973f4e7ca515adfa4ed7be1bdf9a57f366d50960be0a989db20a81ca8c2cda564767e6abaf4ae14824b3fc9e181964e1b5a2b72d903336344fa6281d19dcef6f8a6961228ed5d55809a30f2f41de0c8732a0bf90cccffc1e23e4787ad47f6f1a5c4271cd1f3b2ce243ae97dadc24e229f1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000b48524f8dc88fc00000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104bb28b208ca59878080abecb059bf09ba0e38026d57463a412d0ff4f54ebe3fa41177a3d7bddbb9beba0e141fd68a9d3549274a186a1e0b70a1696658454f62c61c57046962a0e937430e222b498ee5e8a3504a67212765bb89ae90159ec3376da7394590d4b39f9dc3aa8de29931e69386e536f38cc5d6892c8c58b672e4cdac341c086791b1cbd7de38062be0b4f0b918409973f4e7ca515adfa4ed7be1bdf9a57f366d50960be0a989db20a81ca8c2cda564767e6abaf4ae14824b3fc9e181964e1b5a2b72d903336344fa6281d19dcef6f8a6961228ed5d55809a30f2f41de0c8732a0bf90cccffc1e23e4787ad47f6f1a5c4271cd1f3b2ce243ae97dadc24e229f1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa4d15886fccda9b896ffbecde2433ff61f42a895":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f7104ad39080c53e2c8c74a34c34e622d8abe2c5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f7104ad39080c53e2c8c74a34c34e622d8abe2c5000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: code-name
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 37
  has: "contract Safe is"
  says: "the code this proxy runs is the verified contract Safe; the proxy's own source isn't verified"
  for: [name, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8f90216fbad25747c8ac06cb2bb5aaf2bd021521/safe-cards/whose/group-3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0x6c15e4bc44cc5674b1d7956d0e9596d2e509ed24"
  fn: "getOwners()(address[])"
  is: ["0xa40d7d22873001f0140d76afc0ff0779e4210ed0", "0xf7104ad39080c53e2c8c74a34c34e622d8abe2c5", "0x5ca3f8eeba12d83408fc097c2dad79212456f20f", "0x23cec92f92bde95e401f0a2b50b072a6069dfbd5", "0x5b72e13f78feb8f5b44392f2e32940d4f37fa313", "0x9850b4f631f1cae37bb1c42c8004ffc2cd31dcbe", "0x00a74411ddbc50c04353543d5d3f4296936da645"]
  says: "Safe 0x6c15e4bc has seven of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x6c15e4bc44cc5674b1d7956d0e9596d2e509ed24"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs four signatures"
  for: [what, notes]
- id: shared-2
  call: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  fn: "getOwners()(address[])"
  is: ["0xa40d7d22873001f0140d76afc0ff0779e4210ed0", "0x5ca3f8eeba12d83408fc097c2dad79212456f20f", "0x5b72e13f78feb8f5b44392f2e32940d4f37fa313", "0x23cec92f92bde95e401f0a2b50b072a6069dfbd5", "0x9850b4f631f1cae37bb1c42c8004ffc2cd31dcbe", "0x00a74411ddbc50c04353543d5d3f4296936da645", "0xf7104ad39080c53e2c8c74a34c34e622d8abe2c5"]
  says: "Safe 0xf22af478 has seven of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs four signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-6c15e4bc-admin-owner-keys]
---

## What happens

This Safe runs any transaction that four of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 3,330 ETH. Four of the same keys also open two more Safes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa4d15886fccda9b896ffbecde2433ff61f42a895#readProxyContract) needs four of its seven owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xa4d15886fccda9b896ffbecde2433ff61f42a895) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xa4d15886fccda9b896ffbecde2433ff61f42a895: not verified; Etherscan shows only a Similar Match of 0x32d3e531773dfd68823f8f19c6d125faafe7dbdc, a lead
- value at block 26,740,000: 3,330.01 ETH + 0 priced tokens = $5,126,500
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: ETH $5.13M.
- Shared keys: one forgery of four keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x6c15e4bc (safe-6c15e4bc-admin-owner-keys); 0xf22af478, $2.0M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0xf22af478, a wallet contract tied to the owners, paid in $3.8M; where that came from isn't read, so it doesn't count as theirs. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xf22af478 ($3.8M), 0xd48efb80 ($1.3M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

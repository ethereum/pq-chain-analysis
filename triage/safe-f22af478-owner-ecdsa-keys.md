---
id: safe-f22af478-owner-ecdsa-keys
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
  address: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf22af478de03f7c9fea3a02e4d2d658f4228318d#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2015274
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
  call: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  fn: "getOwners()(address[])"
  is: ["0xa40d7d22873001f0140d76afc0ff0779e4210ed0", "0x5ca3f8eeba12d83408fc097c2dad79212456f20f", "0x5b72e13f78feb8f5b44392f2e32940d4f37fa313", "0x23cec92f92bde95e401f0a2b50b072a6069dfbd5", "0x9850b4f631f1cae37bb1c42c8004ffc2cd31dcbe", "0x00a74411ddbc50c04353543d5d3f4296936da645", "0xf7104ad39080c53e2c8c74a34c34e622d8abe2c5"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa40d7d22873001f0140d76afc0ff0779e4210ed0"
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
  code: "0xf7104ad39080c53e2c8c74a34c34e622d8abe2c5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  fn: "nonce()(uint256)"
  is: 14
  says: "the Safe has run 14 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xf22af478de03f7c9fea3a02e4d2d658f4228318d"]
  is: 1309056541831483773947
  says: "the Safe holds 1,309 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000046f6cf151deede53fb0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104c6062c970f2cef32c700d79d816463155df0c56e2cadadfce4c4c93c167c42ce49c22205d01895564d26c7fd628b0f2c745d6fe62b081d2f54e0ea9bb11896671bc3436f4e705e364dcecffdeaa9d048d7d5fc87a267684541719f270aa83c509d24407b3a0f6a3279270593dc2ab7327c2d444e6ed86816ec73c9431e2e1ee58a1bd38e7ca9580f4c5a68aef68b4b025ea1ff895564d1f4bf92dbe28ee26ec731ea7832466a06e07b018a3a065b6de21c85e3202d0b67450fe91869a24be68c8d051b969e294b5efe4e95192129b27eea178db75071e91e1cfe16874abd8dee9a84a2210d983e76fcbe96ecd8201c2ad806cf5116a82cd944ad9e021355c1669323351b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf22af478de03f7c9fea3a02e4d2d658f4228318d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000046f6cf151deede53fb0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104c6062c970f2cef32c700d79d816463155df0c56e2cadadfce4c4c93c167c42ce49c22205d01895564d26c7fd628b0f2c745d6fe62b081d2f54e0ea9bb11896671bc3436f4e705e364dcecffdeaa9d048d7d5fc87a267684541719f270aa83c509d24407b3a0f6a3279270593dc2ab7327c2d444e6ed86816ec73c9431e2e1ee58a1bd38e7ca9580f4c5a68aef68b4b025ea1ff895564d1f4bf92dbe28ee26ec731ea7832466a06e07b018a3a065b6de21c85e3202d0b67450fe91869a24be68c8d051b969e294b5efe4e95192129b27eea178db75071e91e1cfe16874abd8dee9a84a2210d983e76fcbe96ecd8201c2ad806cf5116a82cd944ad9e021355c1669323351b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000046f6cf151deede53fb0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104c6062c970f2cef32c700d79d816463155df0c56e2cadadfce4c4c93c167c42ce49c22205d01895564d26c7fd628b0f2c745d6fe62b081d2f54e0ea9bb11896671bc3436f4e705e364dcecffdeaa9d048d7d5fc87a267684541719f270aa83c509d24407b3a0f6a3279270593dc2ab7327c2d444e6ed86816ec73c9431e2e1ee58a1bd38e7ca9580f4c5a68aef68b4b025ea1ff895564d1f4bf92dbe28ee26ec731ea7832466a06e07b018a3a065b6de21c85e3202d0b67450fe91869a24be68c8d051b969e294b5efe4e95192129b27eea178db75071e91e1cfe16874abd8dee9a84a2210d983e76fcbe96ecd8201c2ad806cf5116a82cd944ad9e021355c1669323351b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf22af478de03f7c9fea3a02e4d2d658f4228318d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a40d7d22873001f0140d76afc0ff0779e4210ed0000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf22af478de03f7c9fea3a02e4d2d658f4228318d"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a40d7d22873001f0140d76afc0ff0779e4210ed0000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/13a508fbf370aab10b09fcafacc07dee84b05687/safe-cards/whose/group-6.md"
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
  call: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
  fn: "getOwners()(address[])"
  is: ["0xf7104ad39080c53e2c8c74a34c34e622d8abe2c5", "0x5ca3f8eeba12d83408fc097c2dad79212456f20f", "0x5b72e13f78feb8f5b44392f2e32940d4f37fa313", "0x23cec92f92bde95e401f0a2b50b072a6069dfbd5", "0x9850b4f631f1cae37bb1c42c8004ffc2cd31dcbe", "0x00a74411ddbc50c04353543d5d3f4296936da645", "0xa40d7d22873001f0140d76afc0ff0779e4210ed0"]
  says: "Safe 0xa4d15886 has seven of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0xa4d15886fccda9b896ffbecde2433ff61f42a895"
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
related: [safe-6c15e4bc-admin-owner-keys, safe-a4d15886-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that four of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 1,309 ETH. Four of the same keys also open two more Safes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf22af478de03f7c9fea3a02e4d2d658f4228318d#readProxyContract) needs four of its seven owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xf22af478de03f7c9fea3a02e4d2d658f4228318d) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xf22af478de03f7c9fea3a02e4d2d658f4228318d: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 1,309.06 ETH + 0 priced tokens = $2,015,274
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: ETH $2.02M.
- Shared keys: one forgery of four keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x6c15e4bc (safe-6c15e4bc-admin-owner-keys); 0xa4d15886 (safe-a4d15886-owner-ecdsa-keys), $5.1M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Two former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xa1ab7a4a ($46k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

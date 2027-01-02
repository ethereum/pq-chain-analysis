---
id: safe-183b1c44-owner-ecdsa-keys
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
  address: "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x183b1c4480fae0a3eb9601451da4d2ac13d0a748#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 127709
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
  call: "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748"
  fn: "getOwners()(address[])"
  is: ["0x4ea330accef37c30e133a0406a66c149165d0768", "0x8027ac78c340d81356a0286e03b7216e9eb40f95", "0x00cc0769664ff0b9ad4a3bcb596a970117f964ee", "0xa275f65257e217c8ccbb6d4e4f90fdb4b8241041", "0x4c669ca9f5e299c4defa31e462e9537bcf9a388a"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x4ea330accef37c30e133a0406a66c149165d0768"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x8027ac78c340d81356a0286e03b7216e9eb40f95"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x00cc0769664ff0b9ad4a3bcb596a970117f964ee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xa275f65257e217c8ccbb6d4e4f90fdb4b8241041"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x4c669ca9f5e299c4defa31e462e9537bcf9a388a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748"
  fn: "nonce()(uint256)"
  is: 109
  says: "the Safe has run 109 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568"
  fn: "balanceOf(address)(uint256)"
  args: ["0x183b1c4480fae0a3eb9601451da4d2ac13d0a748"]
  is: 20261806029
  says: "the Safe holds 203 uniBTC"
  for: [what, evidence-3]
- id: taken
  call: "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748"
  data: "0x6a761202000000000000000000000000004e9c3ef86bc1ca1f0bb5c7662861ee933505680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000004b7b29fcd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c36a071b7dd6648faf3a54d81f68b8a26f49327ea196396fb0137f30fdfa65ed706978d1662e394396d5b767a196796fadf138f14159508d2682030b90995e56e51baa03bec9994c2f3950de27a9f45ad05c08aad7ae7f0e9a6cd8287b0d614aefc40783f0a422a64c1ecbb5ab21161c2a0ba4c81037fd94fc80444e558250d2771a1cc49b0d553f4ce46ff87e7c0f69191bb76e6318001a4e96c99aa1d6757da78f26439443e91c255a7bae108b024adae2264ff3a335810afda08131f80dfe6b30a21b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the uniBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748"
  data: "0x6a761202000000000000000000000000004e9c3ef86bc1ca1f0bb5c7662861ee933505680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000004b7b29fcd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c36a071b7dd6648faf3a54d81f68b8a26f49327ea196396fb0137f30fdfa65ed706978d1662e394396d5b767a196796fadf138f14159508d2682030b90995e56e51baa03bec9994c2f3950de27a9f45ad05c08aad7ae7f0e9a6cd8287b0d614aefc40783f0a422a64c1ecbb5ab21161c2a0ba4c81037fd94fc80444e558250d2771a1cc49b0d553f4ce46ff87e7c0f69191bb76e6318001a4e96c99aa1d6757da78f26439443e91c255a7bae108b024adae2264ff3a335810afda08131f80dfe6b30a21b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748"
  data: "0x6a761202000000000000000000000000004e9c3ef86bc1ca1f0bb5c7662861ee933505680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000004b7b29fcd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c36a071b7dd6648faf3a54d81f68b8a26f49327ea196396fb0137f30fdfa65ed706978d1662e394396d5b767a196796fadf138f14159508d2682030b90995e56e51baa03bec9994c2f3950de27a9f45ad05c08aad7ae7f0e9a6cd8287b0d614aefc40783f0a422a64c1ecbb5ab21161c2a0ba4c81037fd94fc80444e558250d2771a1cc49b0d553f4ce46ff87e7c0f69191bb76e6318001a4e96c99aa1d6757da78f26439443e91c255a7bae108b024adae2264ff3a335810afda08131f80dfe6b30a21b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004ea330accef37c30e133a0406a66c149165d0768000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x183b1c4480fae0a3eb9601451da4d2ac13d0a748"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004ea330accef37c30e133a0406a66c149165d0768000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/940c54087690da44de9ee0ed70a9f2d45b879faf/safe-cards/whose/group-n1.md"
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

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 203 uniBTC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x183b1c4480fae0a3eb9601451da4d2ac13d0a748#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [uniBTC](https://etherscan.io/address/0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568?a=0x183b1c4480fae0a3eb9601451da4d2ac13d0a748) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x183b1c4480fae0a3eb9601451da4d2ac13d0a748: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.01 ETH + 2 priced tokens = $127,709, of it $127,689 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: senRLUSDv2 $128k. `value.usd` doesn't count uniBTC $9.70M. DefiLlama prices the tokens that our list lacks, for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x8027ac78 paid in $220k; the owners took out nothing. Four former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x8445f79a ($6.9M), 0xdfd5293d ($227k), 0x95924e08 ($7k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: amounts outside our price list now use the block's time and name their source (#7395).

---
id: safe-6a872b07-owner-ecdsa-keys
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
  address: "0x6a872b07353d632a5f4e09add7f3cd3ade753aab"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6a872b07353d632a5f4e09add7f3cd3ade753aab#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1517706
  whose: mixed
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
  call: "0x6a872b07353d632a5f4e09add7f3cd3ade753aab"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x6a872b07353d632a5f4e09add7f3cd3ade753aab"
  fn: "getOwners()(address[])"
  is: ["0xee9209363c680be47c68f3e4cd02e1e2d6c0ddd7", "0x92f753f912d9672560ef0d2faed937e7289bce1c", "0xecb5a6e9b637f51c7a38ddf26dc70c5c07be8bc9", "0x557726eb536b930ce2237389bd0819d3c2379214", "0xa65206c1ebf84a4815b16c2704c95ef1b36c131a"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xee9209363c680be47c68f3e4cd02e1e2d6c0ddd7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x92f753f912d9672560ef0d2faed937e7289bce1c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xecb5a6e9b637f51c7a38ddf26dc70c5c07be8bc9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x557726eb536b930ce2237389bd0819d3c2379214"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xa65206c1ebf84a4815b16c2704c95ef1b36c131a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x6a872b07353d632a5f4e09add7f3cd3ade753aab"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x6a872b07353d632a5f4e09add7f3cd3ade753aab"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x6a872b07353d632a5f4e09add7f3cd3ade753aab"
  fn: "nonce()(uint256)"
  is: 40
  says: "the Safe has run 40 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x6a872b07353d632a5f4e09add7f3cd3ade753aab"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x6a872b07353d632a5f4e09add7f3cd3ade753aab"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6a872b07353d632a5f4e09add7f3cd3ade753aab"]
  is: 3142397818
  says: "the Safe holds 31.42 cbBTC"
  for: [what, evidence-3]
- id: taken
  call: "0x6a872b07353d632a5f4e09add7f3cd3ade753aab"
  data: "0x6a761202000000000000000000000000cbb7c0000ab88b473b1f5afd9ef808440eed33bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000bb4d2f7a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c37099aaafff6ca40cdaad7debf2d780b33d80288c307e0bfdcf9dfd8f3db041a123f0aa025078437dbade2ff87204908d6ada921a7e8273104fa65054a4d64eae1c24ef4e9b0d62b0902e99dbf6c47d259b7504db8012ea1d1b06c8283e5472eba576f1fe406e3f777ec85b29c63317f64d710709958c727a3a001614aee7160a841bb19f15fae441397c2c3f52c2b631f9fc556e999bd50aecb2c5b68a9aa110e31226915d56293e768af46ae44a697255faba353aeb03fe47b7e6a05fb4e17843eb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6a872b07353d632a5f4e09add7f3cd3ade753aab":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the cbBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x6a872b07353d632a5f4e09add7f3cd3ade753aab"
  data: "0x6a761202000000000000000000000000cbb7c0000ab88b473b1f5afd9ef808440eed33bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000bb4d2f7a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c37099aaafff6ca40cdaad7debf2d780b33d80288c307e0bfdcf9dfd8f3db041a123f0aa025078437dbade2ff87204908d6ada921a7e8273104fa65054a4d64eae1c24ef4e9b0d62b0902e99dbf6c47d259b7504db8012ea1d1b06c8283e5472eba576f1fe406e3f777ec85b29c63317f64d710709958c727a3a001614aee7160a841bb19f15fae441397c2c3f52c2b631f9fc556e999bd50aecb2c5b68a9aa110e31226915d56293e768af46ae44a697255faba353aeb03fe47b7e6a05fb4e17843eb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x6a872b07353d632a5f4e09add7f3cd3ade753aab"
  data: "0x6a761202000000000000000000000000cbb7c0000ab88b473b1f5afd9ef808440eed33bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000bb4d2f7a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c37099aaafff6ca40cdaad7debf2d780b33d80288c307e0bfdcf9dfd8f3db041a123f0aa025078437dbade2ff87204908d6ada921a7e8273104fa65054a4d64eae1c24ef4e9b0d62b0902e99dbf6c47d259b7504db8012ea1d1b06c8283e5472eba576f1fe406e3f777ec85b29c63317f64d710709958c727a3a001614aee7160a841bb19f15fae441397c2c3f52c2b631f9fc556e999bd50aecb2c5b68a9aa110e31226915d56293e768af46ae44a697255faba353aeb03fe47b7e6a05fb4e17843eb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6a872b07353d632a5f4e09add7f3cd3ade753aab":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x6a872b07353d632a5f4e09add7f3cd3ade753aab"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ee9209363c680be47c68f3e4cd02e1e2d6c0ddd7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x6a872b07353d632a5f4e09add7f3cd3ade753aab"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x6a872b07353d632a5f4e09add7f3cd3ade753aab"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ee9209363c680be47c68f3e4cd02e1e2d6c0ddd7000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/368c9a00388d6734fc673bd23859b54980a4a1e4/safe-cards/whose/group-b2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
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

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 31.42 cbBTC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x6a872b07353d632a5f4e09add7f3cd3ade753aab#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [cbBTC](https://etherscan.io/address/0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf?a=0x6a872b07353d632a5f4e09add7f3cd3ade753aab) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x6a872b07353d632a5f4e09add7f3cd3ade753aab: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 1.95 ETH + 2 priced tokens = $1,517,706
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: cbBTC $1.51M, ETH $3k.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xecb5a6e9 paid in $400k; the owners took out $441k. 0xb0149b94 paid in $1.3M, and gave an owner most of its ETH before that owner ran the Safe. 0x83dd3e2e paid in $938k, and gave an owner most of its ETH before that owner ran the Safe. Two former owners count as owners. Of what it holds today, 40 to 50% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x260b364f ($1.7M), 0xa65cdec3 ($766k), 0xa4b9569b ($241k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

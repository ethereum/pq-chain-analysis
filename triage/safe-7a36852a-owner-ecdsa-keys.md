---
id: safe-7a36852a-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x7a36852a428513221555aec720a09ecd83818310"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7a36852a428513221555aec720a09ecd83818310#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4552495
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
  call: "0x7a36852a428513221555aec720a09ecd83818310"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x7a36852a428513221555aec720a09ecd83818310"
  fn: "getOwners()(address[])"
  is: ["0xe939d14e09ee32e19c4212909aad335cde446c4c", "0x77f1c7f2fcacfc750c285a94e2aeae7d6b643a3a", "0xc8c31213545f32230e0327db76df5538c2836081", "0x50ec05ade8280758e2077fcbc08d878d4aef79c3", "0x0c6b476f84aec67c09042e013ccdd3de77de5177", "0x6d3e7fe543eb2d8510e04116e03d5381be320d70", "0xb072cd603bf84924a573ffb932ac4e0142a6a43e"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xe939d14e09ee32e19c4212909aad335cde446c4c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x77f1c7f2fcacfc750c285a94e2aeae7d6b643a3a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xc8c31213545f32230e0327db76df5538c2836081"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x50ec05ade8280758e2077fcbc08d878d4aef79c3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x0c6b476f84aec67c09042e013ccdd3de77de5177"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x6d3e7fe543eb2d8510e04116e03d5381be320d70"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xb072cd603bf84924a573ffb932ac4e0142a6a43e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x7a36852a428513221555aec720a09ecd83818310"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x7a36852a428513221555aec720a09ecd83818310"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x7a36852a428513221555aec720a09ecd83818310"
  fn: "nonce()(uint256)"
  is: 8
  says: "the Safe has run 8 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x7a36852a428513221555aec720a09ecd83818310"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x7a36852a428513221555aec720a09ecd83818310"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7a36852a428513221555aec720a09ecd83818310"]
  is: 1000001000000000000000000
  says: "the Safe holds 1,000,001 UNI"
  for: [what, evidence-3]
- id: taken
  call: "0x7a36852a428513221555aec720a09ecd83818310"
  data: "0x6a7612020000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f9840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d3c229af83a1486400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31c5a494b2f5884a05d671d97750493734196fcb81aa4786f9f01d947733b96f657102002f4b6d63a2aff15b79dcb168077c8f1f151424388bd5a0a81bb74b9121c01b68e7041cca7999936d573e3f7055411d84c312d6998f01696fa31b93fa3000275d272a78831f4e07df1e30961d010f8750ed9b0390805169f8fb25c19c8381bff980877f817d20071dcdad0deb04d33888f2326bbe763db4e02b13bfd8b0b81496aac8e441948676879e0e4e1d0d6acd996fbf8567dec88a802cfc7f30b16001c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7a36852a428513221555aec720a09ecd83818310":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the UNI to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7a36852a428513221555aec720a09ecd83818310"
  data: "0x6a7612020000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f9840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d3c229af83a1486400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31c5a494b2f5884a05d671d97750493734196fcb81aa4786f9f01d947733b96f657102002f4b6d63a2aff15b79dcb168077c8f1f151424388bd5a0a81bb74b9121c01b68e7041cca7999936d573e3f7055411d84c312d6998f01696fa31b93fa3000275d272a78831f4e07df1e30961d010f8750ed9b0390805169f8fb25c19c8381bff980877f817d20071dcdad0deb04d33888f2326bbe763db4e02b13bfd8b0b81496aac8e441948676879e0e4e1d0d6acd996fbf8567dec88a802cfc7f30b16001c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x7a36852a428513221555aec720a09ecd83818310"
  data: "0x6a7612020000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f9840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000d3c229af83a1486400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c31c5a494b2f5884a05d671d97750493734196fcb81aa4786f9f01d947733b96f657102002f4b6d63a2aff15b79dcb168077c8f1f151424388bd5a0a81bb74b9121c01b68e7041cca7999936d573e3f7055411d84c312d6998f01696fa31b93fa3000275d272a78831f4e07df1e30961d010f8750ed9b0390805169f8fb25c19c8381bff980877f817d20071dcdad0deb04d33888f2326bbe763db4e02b13bfd8b0b81496aac8e441948676879e0e4e1d0d6acd996fbf8567dec88a802cfc7f30b16001c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7a36852a428513221555aec720a09ecd83818310":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x7a36852a428513221555aec720a09ecd83818310"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e939d14e09ee32e19c4212909aad335cde446c4c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7a36852a428513221555aec720a09ecd83818310"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x7a36852a428513221555aec720a09ecd83818310"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e939d14e09ee32e19c4212909aad335cde446c4c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  fn: "getOwners()(address[])"
  is: ["0xe939d14e09ee32e19c4212909aad335cde446c4c", "0xac68d69dc0fe6e00bcdabee391b06d09098804bb", "0xc8c31213545f32230e0327db76df5538c2836081", "0x77f1c7f2fcacfc750c285a94e2aeae7d6b643a3a", "0x0c6b476f84aec67c09042e013ccdd3de77de5177", "0x01bc161f133d37ed8624f77e1dcf1671b9423c92", "0x6d3e7fe543eb2d8510e04116e03d5381be320d70", "0xe14722b5f1aa6ea161e547c5ca598068ec1b3bc0"]
  says: "Safe 0x2ec96c9a has five of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/6dcdf95fa37584c5c9f15bb88b3db258e4c12fb9/safe-cards/whose/group-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: agreement
  ref: "https://github.com/Uniswap/protocol-fees/blob/f8cf4fa47a37d46a2f4747f1de3f471b020d2f94/script/proposal-1/03_CreateAgreementAnchorsMainnet.s.sol#L13-L14"
  says: "Uniswap's script names this Safe as the other signer of the first of three agreements of its DAO"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-2ec96c9a-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,000,001 UNI. Three of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x7a36852a428513221555aec720a09ecd83818310#readProxyContract) needs three of its seven owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [UNI](https://etherscan.io/address/0x1f9840a85d5af5bf1d1762f925bdaddc4201f984?a=0x7a36852a428513221555aec720a09ecd83818310) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x7a36852a428513221555aec720a09ecd83818310: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.10 ETH + 1 priced token = $4,552,495
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: UNI $4.55M.
- Shared keys: one forgery of three keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x2ec96c9a (safe-2ec96c9a-owner-ecdsa-keys).
- The simulation writes test keys into the owner list and changes nothing else.
- Uniswap's own repository names this Safe as the other signer of an agreement with its DAO (check agreement). That doesn't show who the signer is or whose UNI it holds.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Two former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xcd531ae9 ($4.6M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

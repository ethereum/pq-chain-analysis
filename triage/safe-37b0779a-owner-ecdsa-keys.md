---
id: safe-37b0779a-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x37b0779a66edc491df83e59a56d485835323a555"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x37b0779a66edc491df83e59a56d485835323a555#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 19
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
  call: "0x37b0779a66edc491df83e59a56d485835323a555"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x37b0779a66edc491df83e59a56d485835323a555"
  fn: "getOwners()(address[])"
  is: ["0xb51f89dea7df709cebb4809b40c6431361e61d0d", "0xd6bb3f9718d4f30ed2851c713275def7529d1411", "0xcfcf3c9ed3d97db54c99bdd197e59952a0973f6e", "0xb98cd8c868cf00cea934977dbe4ac090e808fb87", "0x5db416bcfc1a8b5b921f55c1e078d1f39194e99f", "0xd66a0fc924fab7476d35afe5941856ef76ba0839"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xb51f89dea7df709cebb4809b40c6431361e61d0d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xd6bb3f9718d4f30ed2851c713275def7529d1411"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xcfcf3c9ed3d97db54c99bdd197e59952a0973f6e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xb98cd8c868cf00cea934977dbe4ac090e808fb87"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x5db416bcfc1a8b5b921f55c1e078d1f39194e99f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xd66a0fc924fab7476d35afe5941856ef76ba0839"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x37b0779a66edc491df83e59a56d485835323a555"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x37b0779a66edc491df83e59a56d485835323a555"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x37b0779a66edc491df83e59a56d485835323a555"
  fn: "nonce()(uint256)"
  is: 126
  says: "the Safe has run 126 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x37b0779a66edc491df83e59a56d485835323a555"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x37b0779a66edc491df83e59a56d485835323a555"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x1aad217b8f78dba5e6693460e8470f8b1a3977f3"
  fn: "balanceOf(address)(uint256)"
  args: ["0x37b0779a66edc491df83e59a56d485835323a555"]
  is: 179362061731996998360468
  says: "the Safe holds 179,362 STRCx"
  for: [what, evidence-3]
- id: taken
  call: "0x37b0779a66edc491df83e59a56d485835323a555"
  data: "0x6a7612020000000000000000000000001aad217b8f78dba5e6693460e8470f8b1a3977f30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000025fb3ca22c51f5a4dd940000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3bc06ee4b0674d1943660615ddae5a896a0867f3354831c069c9c6491de45edd1225625794e46136a2eb08f6cf65a39f4f860413482f8fa8ac965f4497e32a6f41ccdbbf435fa452a245795a9010a7467908af7a19826c182d30cf682417292a13064d5452f5679ab2729cfb186d1829435f359ba4ca5834aff10f18eb49a04e7fe1c6ce1ca5f7314e5119a5076b2e6cbb448cdc119cb50e99c5044be7f52afae85412109ad17afaede18e848d8ecb6be7e7e6ca257c686248202100e3273ed6c82cd1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x37b0779a66edc491df83e59a56d485835323a555":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the STRCx to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x37b0779a66edc491df83e59a56d485835323a555"
  data: "0x6a7612020000000000000000000000001aad217b8f78dba5e6693460e8470f8b1a3977f30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000025fb3ca22c51f5a4dd940000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3bc06ee4b0674d1943660615ddae5a896a0867f3354831c069c9c6491de45edd1225625794e46136a2eb08f6cf65a39f4f860413482f8fa8ac965f4497e32a6f41ccdbbf435fa452a245795a9010a7467908af7a19826c182d30cf682417292a13064d5452f5679ab2729cfb186d1829435f359ba4ca5834aff10f18eb49a04e7fe1c6ce1ca5f7314e5119a5076b2e6cbb448cdc119cb50e99c5044be7f52afae85412109ad17afaede18e848d8ecb6be7e7e6ca257c686248202100e3273ed6c82cd1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x37b0779a66edc491df83e59a56d485835323a555"
  data: "0x6a7612020000000000000000000000001aad217b8f78dba5e6693460e8470f8b1a3977f30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000025fb3ca22c51f5a4dd940000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3bc06ee4b0674d1943660615ddae5a896a0867f3354831c069c9c6491de45edd1225625794e46136a2eb08f6cf65a39f4f860413482f8fa8ac965f4497e32a6f41ccdbbf435fa452a245795a9010a7467908af7a19826c182d30cf682417292a13064d5452f5679ab2729cfb186d1829435f359ba4ca5834aff10f18eb49a04e7fe1c6ce1ca5f7314e5119a5076b2e6cbb448cdc119cb50e99c5044be7f52afae85412109ad17afaede18e848d8ecb6be7e7e6ca257c686248202100e3273ed6c82cd1c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x37b0779a66edc491df83e59a56d485835323a555":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x37b0779a66edc491df83e59a56d485835323a555"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b51f89dea7df709cebb4809b40c6431361e61d0d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x37b0779a66edc491df83e59a56d485835323a555"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x37b0779a66edc491df83e59a56d485835323a555"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b51f89dea7df709cebb4809b40c6431361e61d0d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/940c54087690da44de9ee0ed70a9f2d45b879faf/safe-cards/whose/group-n1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
  fn: "getOwners()(address[])"
  is: ["0x6c927e5b7b895e7f41fbe8b35328ad2d5e324e79", "0xb51f89dea7df709cebb4809b40c6431361e61d0d", "0x5db416bcfc1a8b5b921f55c1e078d1f39194e99f", "0xd6bb3f9718d4f30ed2851c713275def7529d1411", "0xcfcf3c9ed3d97db54c99bdd197e59952a0973f6e", "0xb98cd8c868cf00cea934977dbe4ac090e808fb87", "0xd66a0fc924fab7476d35afe5941856ef76ba0839"]
  says: "Safe 0xf9862efc has six of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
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
related: [safe-f9862efc-admin-owner-keys]
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 179,362 STRCx. Four of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x37b0779a66edc491df83e59a56d485835323a555#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [STRCx](https://etherscan.io/address/0x1aad217b8f78dba5e6693460e8470f8b1a3977f3?a=0x37b0779a66edc491df83e59a56d485835323a555) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x37b0779a66edc491df83e59a56d485835323a555: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.01 ETH + 2 priced tokens = $19
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: 179,362 STRCx ($17.75M). The price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC). `value.usd` counts none of it: our tool has no price for it.
- Shared keys: one forgery of four keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0xf9862efc (safe-f9862efc-admin-owner-keys).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0xd9bfcf94 paid in $2k, and gave an owner most of its ETH before that owner ran the Safe. 0x41507b99, a wallet contract tied to the owners, paid in $56k; where that came from isn't read, so it doesn't count as theirs. One former owner counts as owner. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x5f7a4c11 ($74.3M), 0xa433a1cd ($5.5M), 0xafeb95de ($1.3M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: what it holds outside our price list now has the number of tokens, and DefiLlama's price at the block's time (#7395).

---
id: safe-91d65caf-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x91d65caf4b9562779e39a30ea492bd4b02a9acbb#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2161147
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
  call: "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb"
  fn: "getOwners()(address[])"
  is: ["0x3350a6bc68d84f47789f7bf3d330da4c0d3eda48", "0x1d1b9c469e2e9d96755a0ffedf9035869104356e", "0xa20684be1d0f5ef96f8771a747fe5861d3f0fa07", "0xaa96614e4adc6d12146dc168d85b4588fd599ec8", "0x4e452623763c5856c900e9aec19f1f5f2b3543cb", "0xbd6ba936d36ed49350037b75078f1ad30b88cdb6"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x3350a6bc68d84f47789f7bf3d330da4c0d3eda48"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x1d1b9c469e2e9d96755a0ffedf9035869104356e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xa20684be1d0f5ef96f8771a747fe5861d3f0fa07"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xaa96614e4adc6d12146dc168d85b4588fd599ec8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x4e452623763c5856c900e9aec19f1f5f2b3543cb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xbd6ba936d36ed49350037b75078f1ad30b88cdb6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb"
  fn: "nonce()(uint256)"
  is: 31
  says: "the Safe has run 31 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x91d65caf4b9562779e39a30ea492bd4b02a9acbb"]
  is: 1124067896904775158040
  says: "the Safe holds 1,124 wstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000003cef9364aafd88c9180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38b170a49e441d6dedd45527e77330c83c8e88f9ad86f8bd2f8b174ec9d26d9295b23be60a04a572f9372e43160410512f5887fcf15128a3d7bc71651168c77641c6ce8b58f31040cc16aea00b456b60895375e27564759f6a0547db69002b75f99029bc7158b1c619fb47d43110ef3f480171507c29b271b063f1f0f9e094b706f1bfd464794b2e3602dcbafbf1217da7fc77d2f565d8e6592bf6c0c7b8964f277e86a3e582bef59eb00b4985c8aca96738ad2c82aac827db26cb95db625725f06e11b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the wstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000003cef9364aafd88c9180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38b170a49e441d6dedd45527e77330c83c8e88f9ad86f8bd2f8b174ec9d26d9295b23be60a04a572f9372e43160410512f5887fcf15128a3d7bc71651168c77641c6ce8b58f31040cc16aea00b456b60895375e27564759f6a0547db69002b75f99029bc7158b1c619fb47d43110ef3f480171507c29b271b063f1f0f9e094b706f1bfd464794b2e3602dcbafbf1217da7fc77d2f565d8e6592bf6c0c7b8964f277e86a3e582bef59eb00b4985c8aca96738ad2c82aac827db26cb95db625725f06e11b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000003cef9364aafd88c9180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c38b170a49e441d6dedd45527e77330c83c8e88f9ad86f8bd2f8b174ec9d26d9295b23be60a04a572f9372e43160410512f5887fcf15128a3d7bc71651168c77641c6ce8b58f31040cc16aea00b456b60895375e27564759f6a0547db69002b75f99029bc7158b1c619fb47d43110ef3f480171507c29b271b063f1f0f9e094b706f1bfd464794b2e3602dcbafbf1217da7fc77d2f565d8e6592bf6c0c7b8964f277e86a3e582bef59eb00b4985c8aca96738ad2c82aac827db26cb95db625725f06e11b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003350a6bc68d84f47789f7bf3d330da4c0d3eda48000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x91d65caf4b9562779e39a30ea492bd4b02a9acbb"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000003350a6bc68d84f47789f7bf3d330da4c0d3eda48000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/036c5b53486671f72f3f26f3d39234f403a451bc/safe-cards/whose/group-46d3-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d257-bc8e-7488-9f6a-606c4a491085, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the Safe needs three of six plain ECDSA owners, ecrecover only checks membership, no module or guard is set, swapOwner lets the owners put a contract signer in place, and the simulation sends the wstETH with test keys and is refused with the real owners."
  claims: "700edad8cdd5c08c4920bbfc1d5b64fc05cb0ba7dd72688dc8157af1c6cab002"
related: []
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,124 wstETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x91d65caf4b9562779e39a30ea492bd4b02a9acbb#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [wstETH](https://etherscan.io/address/0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0?a=0x91d65caf4b9562779e39a30ea492bd4b02a9acbb) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify for 0x91d65caf4b9562779e39a30ea492bd4b02a9acbb: verified, name Proxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 1.74 ETH + 3 priced tokens = $2,161,147
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: wstETH $2.2M, ETH $3k; $2.2M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Two owners paid in $1.3M and took out $6k, 0xaa96614e the most. No owner was ever removed. $5k of the $1.3M that the owners' side paid in had reached the payer from other accounts in the week before, the most from 0x13e53220, so it doesn't count as the owners'. Of what it holds today, 61 to 62% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x7639ea01 ($2.1M), 0xeb2629a2 ($296k), 0x5ae18d84 ($250k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.

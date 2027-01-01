---
id: safe-25a84cc1-owner-ecdsa-keys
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
  address: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x25a84cc1014062463a829fbc2b0848798bf5e378#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 6585192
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
  call: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  fn: "getOwners()(address[])"
  is: ["0xdb2a18533309fcbbecc69bb0345d4ad8e8b6d743", "0xd58bb7ae72b5b2fdc980c908bab75013a3628820", "0x0edeea07fb4e700a2a502fdb43414bde3c75f8ee", "0x00de4b13153673bcae2616b67bf822500d325fc3", "0x393bc37ea5493233d2bdc68fd59dd97ee01b18cf", "0x5a5d9ab7b1bd978f80909503ebb828879daca9c3", "0xc2e2b715d9e302947ec7e312fd2384b5a1296099"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xdb2a18533309fcbbecc69bb0345d4ad8e8b6d743"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xd58bb7ae72b5b2fdc980c908bab75013a3628820"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x0edeea07fb4e700a2a502fdb43414bde3c75f8ee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x00de4b13153673bcae2616b67bf822500d325fc3"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x393bc37ea5493233d2bdc68fd59dd97ee01b18cf"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x5a5d9ab7b1bd978f80909503ebb828879daca9c3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xc2e2b715d9e302947ec7e312fd2384b5a1296099"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  fn: "nonce()(uint256)"
  is: 22
  says: "the Safe has run 22 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x25a84cc1014062463a829fbc2b0848798bf5e378"]
  is: 2247281917561609037032
  says: "the Safe holds 2,247 WETH"
  for: [what, evidence-3]
- id: taken
  call: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  data: "0x6a761202000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000079d34d35699262a4e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104ea7de3a2cf7f025b05aad66845d2f52bda21bb0991742fba05778d95ee22faac12c4b3c1368d6c3374897be81600d9908077951a6f20e0ecad7419535b36f2a91bb044c7e71ee2d1d33d54bf585c9faeaf1ed06a3d263ec5f707c1b2054cbc4a0a65418bfeb7d35cf7ba054f9966f06986eb8f9905a62a97965bbaec2184b28ece1b37c7b45ac927e68cbc3e9f9c3270cfe2448531fef999306b97229d5763b10848058c0df4287315164b397b850da8c8a89b00e5b87cacabc85161dc5594e9e6191b1b88ace82c2f172dfc60f8799654a6e636ff2955846723f76e42bd1cec71960945ff7b16e68300de77ce4cf360ba9a200a151f34ba8ebee89af9c360609ff3091c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x25a84cc1014062463a829fbc2b0848798bf5e378":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the WETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  data: "0x6a761202000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000079d34d35699262a4e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104ea7de3a2cf7f025b05aad66845d2f52bda21bb0991742fba05778d95ee22faac12c4b3c1368d6c3374897be81600d9908077951a6f20e0ecad7419535b36f2a91bb044c7e71ee2d1d33d54bf585c9faeaf1ed06a3d263ec5f707c1b2054cbc4a0a65418bfeb7d35cf7ba054f9966f06986eb8f9905a62a97965bbaec2184b28ece1b37c7b45ac927e68cbc3e9f9c3270cfe2448531fef999306b97229d5763b10848058c0df4287315164b397b850da8c8a89b00e5b87cacabc85161dc5594e9e6191b1b88ace82c2f172dfc60f8799654a6e636ff2955846723f76e42bd1cec71960945ff7b16e68300de77ce4cf360ba9a200a151f34ba8ebee89af9c360609ff3091c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  data: "0x6a761202000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000079d34d35699262a4e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104ea7de3a2cf7f025b05aad66845d2f52bda21bb0991742fba05778d95ee22faac12c4b3c1368d6c3374897be81600d9908077951a6f20e0ecad7419535b36f2a91bb044c7e71ee2d1d33d54bf585c9faeaf1ed06a3d263ec5f707c1b2054cbc4a0a65418bfeb7d35cf7ba054f9966f06986eb8f9905a62a97965bbaec2184b28ece1b37c7b45ac927e68cbc3e9f9c3270cfe2448531fef999306b97229d5763b10848058c0df4287315164b397b850da8c8a89b00e5b87cacabc85161dc5594e9e6191b1b88ace82c2f172dfc60f8799654a6e636ff2955846723f76e42bd1cec71960945ff7b16e68300de77ce4cf360ba9a200a151f34ba8ebee89af9c360609ff3091c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x25a84cc1014062463a829fbc2b0848798bf5e378":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000db2a18533309fcbbecc69bb0345d4ad8e8b6d743000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x25a84cc1014062463a829fbc2b0848798bf5e378"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000db2a18533309fcbbecc69bb0345d4ad8e8b6d743000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x25a84cc1014062463a829fbc2b0848798bf5e378"]
  is: 3126343120381
  says: "and 3,126,343 USDC"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/ce106ba4ad818ff059c6b9b5db43e409f350e792/safe-cards/whose/group-46d3-2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that four of its seven owners sign. All seven owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 2,247 WETH and 3,126,343 USDC.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x25a84cc1014062463a829fbc2b0848798bf5e378#readProxyContract) needs four of its seven owners; two of them carry an EIP-7702 delegation.
- In a simulation, four test keys in the owners' places make the Safe send all its [WETH](https://etherscan.io/address/0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2?a=0x25a84cc1014062463a829fbc2b0848798bf5e378) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0x25a84cc1014062463a829fbc2b0848798bf5e378: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $6,585,192
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: WETH $3.5M, USDC $3.1M, AVGUSDCCORE $67k, MORPHO $14k; $6.7M in all. `value.usd` counts only ETH and the tokens our tool prices, so it leaves out AVGUSDCCORE ($67k).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. Five former owners count as owners. 0xde21f729, a Safe under the same owners, paid in $6.5M; where that came from isn't read, so it doesn't count as theirs. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0xde21f729 ($6.5M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 95 Safes without a card.

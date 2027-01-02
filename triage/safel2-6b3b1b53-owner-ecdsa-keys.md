---
id: safel2-6b3b1b53-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-7 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  name: "SafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6b3b1b532b3d41795d8e7b71a454dde263d939c5#code
  proxy_of: "0x29fcb43b46531bca003ddc8fcb67ffe91900c762"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3503630
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the roles module, or give it post-quantum members; then swap each owner for a post-quantum signer contract."
evidence_level: executed
checks:
- id: checked
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x29fcb43b46531bca003ddc8fcb67ffe91900c762'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  fn: "getOwners()(address[])"
  is: ["0xbb584f4b52b7f314abab1f6fe38d467d04fa0a1d", "0x35ed84ea2623e6f0c835995e2191c03136c47c40", "0x5ccb9d3ba0326d0dd8d75f4de2ee76f4d863dbc0", "0xf2e37a76f570d052aa24276cef02a743a8e2dc25", "0x2b17cfa1131054006dadff1dda53efec19de4965", "0xcf8822c1d27f55c3ee505fb4d72cbe59cd13af74", "0xba5de52c2c48b62c51c3a0adeb55832c472b528d"]
  says: "the seven owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xbb584f4b52b7f314abab1f6fe38d467d04fa0a1d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x35ed84ea2623e6f0c835995e2191c03136c47c40"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x5ccb9d3ba0326d0dd8d75f4de2ee76f4d863dbc0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xf2e37a76f570d052aa24276cef02a743a8e2dc25"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x2b17cfa1131054006dadff1dda53efec19de4965"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xcf8822c1d27f55c3ee505fb4d72cbe59cd13af74"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xba5de52c2c48b62c51c3a0adeb55832c472b528d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  slot: "0x0"
  is: "0x00000000000000000000000029fcb43b46531bca003ddc8fcb67ffe91900c762"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  fn: "nonce()(uint256)"
  is: 1
  says: "the Safe has run 1 transaction, so its owners act"
  for: [action, notes]
- id: module
  call: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xd09601139fb0c1fdea8cd07fedf870b974292626"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Roles module"
  for: [what, action, notes]
- id: role-members
  call: "0xd09601139fb0c1fdea8cd07fedf870b974292626"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x8d31d7d861be82074e0c1604ba04dce07ee47f60"], "0x0000000000000000000000000000000000000001"]
  says: "one account may act through it"
  for: [what, action, notes]
- id: role-member-is
  code: "0x8d31d7d861be82074e0c1604ba04dce07ee47f60"
  is: empty
  says: "0x8d31d7d8 has no code: a plain key"
  for: [what, action, notes]
- id: role-limits
  source: "0xd09601139fb0c1fdea8cd07fedf870b974292626"
  file: Roles.sol
  line: 109
  has: "Consumption[] memory consumptions = _authorize("
  says: "the module checks each call against the limits of the role"
  for: [what, action, notes]
- id: role-owner
  call: "0xd09601139fb0c1fdea8cd07fedf870b974292626"
  fn: "owner()(address)"
  is: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  says: "the owner of the module, who sets the limits, is this Safe"
  for: [action, notes]
- id: module-off
  call: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d09601139fb0c1fdea8cd07fedf870b974292626"
  from: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"]
  is: 3507101885640
  says: "the Safe holds 3,507,102 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003308f8fe4c80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c360dcefa7b028922dd83862c3da3b274a976c3d22f2dcd66bb175cf46fd0de80231cd0f21704e2a6b2896d3bf39f0cd11d2158374a1aebfdb662b74cd670139f91b4a73823aa3d0b06ab0620c2eb1a20a100a6c37af202618d4099fa71cd910a5bb5320b69a68594f37d13f2ddeaf0f24b16eae3a911f561cf7daa9c92dcde12b871c7d014118475376d5b4e5dbf9921d0a23e39ed9017531b73dce93553e8d8465693561857443553654c493059abc0ea33bc30f92495aa96c8322e2e925b25c2ca91c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003308f8fe4c80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c360dcefa7b028922dd83862c3da3b274a976c3d22f2dcd66bb175cf46fd0de80231cd0f21704e2a6b2896d3bf39f0cd11d2158374a1aebfdb662b74cd670139f91b4a73823aa3d0b06ab0620c2eb1a20a100a6c37af202618d4099fa71cd910a5bb5320b69a68594f37d13f2ddeaf0f24b16eae3a911f561cf7daa9c92dcde12b871c7d014118475376d5b4e5dbf9921d0a23e39ed9017531b73dce93553e8d8465693561857443553654c493059abc0ea33bc30f92495aa96c8322e2e925b25c2ca91c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000003308f8fe4c80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c360dcefa7b028922dd83862c3da3b274a976c3d22f2dcd66bb175cf46fd0de80231cd0f21704e2a6b2896d3bf39f0cd11d2158374a1aebfdb662b74cd670139f91b4a73823aa3d0b06ab0620c2eb1a20a100a6c37af202618d4099fa71cd910a5bb5320b69a68594f37d13f2ddeaf0f24b16eae3a911f561cf7daa9c92dcde12b871c7d014118475376d5b4e5dbf9921d0a23e39ed9017531b73dce93553e8d8465693561857443553654c493059abc0ea33bc30f92495aa96c8322e2e925b25c2ca91c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bb584f4b52b7f314abab1f6fe38d467d04fa0a1d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x6b3b1b532b3d41795d8e7b71a454dde263d939c5"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bb584f4b52b7f314abab1f6fe38d467d04fa0a1d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/12eb63b50c413315df3859f93c50e025d6c28290/safe-cards/whose/group-5.md"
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

This Safe obeys three of its seven owners, all ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 3,507,102 USDT. One more key can alone act for it through a roles module, within limits its owners set.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x29fcb43b46531bca003ddc8fcb67ffe91900c762#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x6b3b1b532b3d41795d8e7b71a454dde263d939c5#readProxyContract) needs three of its seven owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x6b3b1b532b3d41795d8e7b71a454dde263d939c5) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x29fcb43b46531bca003ddc8fcb67ffe91900c762
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x6b3b1b532b3d41795d8e7b71a454dde263d939c5: verified, name GnosisSafeProxy
- Sourcify for 0x29fcb43b46531bca003ddc8fcb67ffe91900c762: verified, name SafeL2
- value at block 26,740,000: 0.00 ETH + 1 priced token = $3,503,630
- Roles module 0xd0960113: one more key can alone make the calls its roles allow. What they allow was not read, so nothing here says how much can be taken that way.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDT $3.50M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x52d1c38f ($4.0M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

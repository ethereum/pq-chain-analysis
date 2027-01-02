---
id: gnosissafe-91e449c7-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2064081
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9"
  fn: "getOwners()(address[])"
  is: ["0xe1ca83d92317e4cfb506a1d12e82bf52ab597a10", "0x2fefa1ec3aaa1aef5397195acbe87887390afe4e", "0x87925ff2a957d62bab3c34672ea5807cd06b38ab", "0x8f9c82dd023d692cb74bf7d3d9436c9f5c2a3552", "0x36be39605976c87968bca2a325a9d525a30ffa6d"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xe1ca83d92317e4cfb506a1d12e82bf52ab597a10"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x2fefa1ec3aaa1aef5397195acbe87887390afe4e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x87925ff2a957d62bab3c34672ea5807cd06b38ab"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x8f9c82dd023d692cb74bf7d3d9436c9f5c2a3552"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x36be39605976c87968bca2a325a9d525a30ffa6d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9"
  fn: "nonce()(uint256)"
  is: 114
  says: "the Safe has run 114 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9"]
  is: 1255753124737
  says: "the Safe holds 1,255,753 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000012460b80b81000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082097279e1b21d38a3654603ff7bf5aa6a13a54a62718c15009f5eebdc64907aef7e9e3758e1d9a53c9159343379246339e0766e1cebdb57928f8ff6722a249f191c85ea06ca3492e3e8c7725249066ade1d2a71eedc50aed868d2d0dac100aeaf977cb4ceb95a26dce4ad234a06a46494eaa667cacb74db4e85cdb7bf61d440767c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000012460b80b81000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082097279e1b21d38a3654603ff7bf5aa6a13a54a62718c15009f5eebdc64907aef7e9e3758e1d9a53c9159343379246339e0766e1cebdb57928f8ff6722a249f191c85ea06ca3492e3e8c7725249066ade1d2a71eedc50aed868d2d0dac100aeaf977cb4ceb95a26dce4ad234a06a46494eaa667cacb74db4e85cdb7bf61d440767c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000012460b80b81000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082097279e1b21d38a3654603ff7bf5aa6a13a54a62718c15009f5eebdc64907aef7e9e3758e1d9a53c9159343379246339e0766e1cebdb57928f8ff6722a249f191c85ea06ca3492e3e8c7725249066ade1d2a71eedc50aed868d2d0dac100aeaf977cb4ceb95a26dce4ad234a06a46494eaa667cacb74db4e85cdb7bf61d440767c1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e1ca83d92317e4cfb506a1d12e82bf52ab597a10000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e1ca83d92317e4cfb506a1d12e82bf52ab597a10000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/13a508fbf370aab10b09fcafacc07dee84b05687/safe-cards/whose/group-6.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0x436ce138fd61efe297069e312bee28bf41b696b9"
  fn: "getOwners()(address[])"
  is: ["0x199b51f2c5f3d0de5d302e6ff11cd454225075d5", "0xe1ca83d92317e4cfb506a1d12e82bf52ab597a10", "0x8f9c82dd023d692cb74bf7d3d9436c9f5c2a3552"]
  says: "Safe 0x436ce138 has two of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x436ce138fd61efe297069e312bee28bf41b696b9"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
- id: shared-2
  call: "0x32e7ff3a316c2764e00a85336538b92b1baed3c2"
  fn: "getOwners()(address[])"
  is: ["0x199b51f2c5f3d0de5d302e6ff11cd454225075d5", "0xe1ca83d92317e4cfb506a1d12e82bf52ab597a10", "0x8f9c82dd023d692cb74bf7d3d9436c9f5c2a3552", "0x87c8de749df2e8f79e92c91f0042e62f13d33945"]
  says: "Safe 0x32e7ff3a has two of the same owners"
  for: [what, notes]
- id: shared-2-need
  call: "0x32e7ff3a316c2764e00a85336538b92b1baed3c2"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs two signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-436ce138-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that two of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,255,753 USDT. Two of the same keys also open two more Safes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9#readProxyContract) needs two of its five owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x91e449c7e3c6601a6a8ea544fad57ac57c786ae9: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 3 priced tokens = $2,064,081
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDT $1.25M, USDC $810k.
- Shared keys: one forgery of two keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x436ce138 (gnosissafe-436ce138-owner-ecdsa-keys), $5.8M; 0x32e7ff3a, $2.7M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x32e7ff3a, a wallet contract tied to the owners, paid in $7.3M; where that came from isn't read, so it doesn't count as theirs. Six former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x32e7ff3a ($7.3M), 0x3d5dc8d8 ($3.8M), 0xcc413861 ($40k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

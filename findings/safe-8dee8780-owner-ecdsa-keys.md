---
id: safe-8dee8780-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x8dee8780383cc4b426ba398b82df636c4ad55a34"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8dee8780383cc4b426ba398b82df636c4ad55a34#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1306721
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
  call: "0x8dee8780383cc4b426ba398b82df636c4ad55a34"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8dee8780383cc4b426ba398b82df636c4ad55a34"
  fn: "getOwners()(address[])"
  is: ["0x738d14e97b07a0a2be5959360f324ae7ea29c059", "0x240a2149373a417143071124677ab804cd7e97c4", "0x68907104c3a36283b195745e15ce1a74313496b0"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x738d14e97b07a0a2be5959360f324ae7ea29c059"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x240a2149373a417143071124677ab804cd7e97c4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x68907104c3a36283b195745e15ce1a74313496b0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8dee8780383cc4b426ba398b82df636c4ad55a34"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x8dee8780383cc4b426ba398b82df636c4ad55a34"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8dee8780383cc4b426ba398b82df636c4ad55a34"
  fn: "nonce()(uint256)"
  is: 432
  says: "the Safe has run 432 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x8dee8780383cc4b426ba398b82df636c4ad55a34"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x8dee8780383cc4b426ba398b82df636c4ad55a34"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8dee8780383cc4b426ba398b82df636c4ad55a34"]
  is: 981116685373
  says: "the Safe holds 981,117 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x8dee8780383cc4b426ba398b82df636c4ad55a34"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000e46f1c8c3d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bb970b9be4e457f7afd96b1b884389da3132be43fb7bec61828e4d4dee2ed88255e78466a78851343bb9fc3eae495763dd32601a7357b3532e319a3c57ca7dfa1b39a130570d8054d69f40ae2aed39e60c368b79df5cb70bc8815afd5ed07b8d667f9e17b6ce788e0b47f293b7d695b5df64503f71fbe12bcfaa44bab48dbe8ab11b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8dee8780383cc4b426ba398b82df636c4ad55a34":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8dee8780383cc4b426ba398b82df636c4ad55a34"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000e46f1c8c3d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bb970b9be4e457f7afd96b1b884389da3132be43fb7bec61828e4d4dee2ed88255e78466a78851343bb9fc3eae495763dd32601a7357b3532e319a3c57ca7dfa1b39a130570d8054d69f40ae2aed39e60c368b79df5cb70bc8815afd5ed07b8d667f9e17b6ce788e0b47f293b7d695b5df64503f71fbe12bcfaa44bab48dbe8ab11b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x8dee8780383cc4b426ba398b82df636c4ad55a34"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000e46f1c8c3d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082bb970b9be4e457f7afd96b1b884389da3132be43fb7bec61828e4d4dee2ed88255e78466a78851343bb9fc3eae495763dd32601a7357b3532e319a3c57ca7dfa1b39a130570d8054d69f40ae2aed39e60c368b79df5cb70bc8815afd5ed07b8d667f9e17b6ce788e0b47f293b7d695b5df64503f71fbe12bcfaa44bab48dbe8ab11b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8dee8780383cc4b426ba398b82df636c4ad55a34":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x8dee8780383cc4b426ba398b82df636c4ad55a34"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000738d14e97b07a0a2be5959360f324ae7ea29c059000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8dee8780383cc4b426ba398b82df636c4ad55a34"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8dee8780383cc4b426ba398b82df636c4ad55a34"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000738d14e97b07a0a2be5959360f324ae7ea29c059000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: morpho
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "position(bytes32,address)(uint256,uint128,uint128)"
  args: ["0x3db97ef6275e32389d0b6fb5d342e8c1d04b6bd867d99cb8bdcef177a8dc5b3b", "0x8dee8780383cc4b426ba398b82df636c4ad55a34"]
  is: [299555861273536734, 0, 0]
  says: "its shares in one Morpho market, lent USDC, without debt"
  for: [notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b21bd900d57fbedef600192301300089eb5ea849/safe-cards/whose/group-0.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,740,000: the Safe 1.4.1 proxy (singleton 0x41675c09) needs two of its three plain ECDSA owners, 0x738d14e9, 0x240a2149 and 0x68907104, with no module and no guard; it holds 981,117 USDT and one Morpho market position (lent USDC, no debt); two test keys in the owners' places send all the USDT to a stranger while the real owners and one key fewer are refused; swapOwner (0xe318b52b) puts a contract in an owner's place only through a Safe self-call, and the Safe asks a contract owner through isValidSignature(bytes,bytes) with magic 0x20c13b0b (0x1626ba7e is not in the singleton). whose mixed: the who-paid table at b21bd900 shows the owners' share 27.0%, 32.9% and 14.0% under the three accountings, the owners paid in about $2.3M and took out about $2.0M, and the rest came from other accounts (0xa4fc2c65 $474k, 0x092901e2 $410k, 0x28c6c062 $325k); no canceller, guardian or pause is named, and none is set."
  claims: "c5f72981ec92fec12ec66281fbfdb0930da9b924160885ebb5ec54c4d6187444"
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 981,117 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8dee8780383cc4b426ba398b82df636c4ad55a34#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x8dee8780383cc4b426ba398b82df636c4ad55a34) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x8dee8780383cc4b426ba398b82df636c4ad55a34: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.01 ETH + 7 priced tokens = $1,306,721
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: USDT worth $980,145, apyUSD worth $326,530, ETH worth $15.
- It also lends about 300,700 USDC in one Morpho market (check morpho), which `value.usd` doesn't count. The same two keys withdraw it.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Three owners paid in $2.3M and took out $2.0M, 0x738d14e9 the most. No owner was ever removed. Of what it holds today, 14 to 33% is the owners' by three ways of counting. The rest came from other accounts, the most from 0xa4fc2c65 ($474k), 0x092901e2 ($410k), 0x28c6c062 ($325k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

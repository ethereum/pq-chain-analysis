---
id: gnosissafe-a394577e-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-9 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa394577e7293d6f919477f295777ac5547e4b1ff"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa394577e7293d6f919477f295777ac5547e4b1ff#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2054555
  whose: mixed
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
  call: "0xa394577e7293d6f919477f295777ac5547e4b1ff"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa394577e7293d6f919477f295777ac5547e4b1ff"
  fn: "getOwners()(address[])"
  is: ["0x12a95e2f0cba69d20002ab422f3af8d2f028ad3e", "0xbdf48684035a65d05615522c71a10b1e10cadd54", "0x67c2ec1178725bcd749c2cfa162d6e015696bce1", "0xb60dc87521f1b5ced5449bcc53632063a97b5a4d", "0x10c6b040fda2c5101ad84c28ebe001bcc281094c", "0xee95d00d0bb5d4791dd7ec4ea355a4987bbfa7ec", "0x227982fac9e83ee495394ea22ae89019f26a49cf", "0x67cc0809c5fd43a63f6dac0b341b4de2a190b0fd", "0x814e8543ada1bd157299cdf460c67f7d319f4832"]
  says: "the nine owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x12a95e2f0cba69d20002ab422f3af8d2f028ad3e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xbdf48684035a65d05615522c71a10b1e10cadd54"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x67c2ec1178725bcd749c2cfa162d6e015696bce1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xb60dc87521f1b5ced5449bcc53632063a97b5a4d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x10c6b040fda2c5101ad84c28ebe001bcc281094c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xee95d00d0bb5d4791dd7ec4ea355a4987bbfa7ec"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x227982fac9e83ee495394ea22ae89019f26a49cf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x67cc0809c5fd43a63f6dac0b341b4de2a190b0fd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x814e8543ada1bd157299cdf460c67f7d319f4832"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xa394577e7293d6f919477f295777ac5547e4b1ff"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xa394577e7293d6f919477f295777ac5547e4b1ff"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa394577e7293d6f919477f295777ac5547e4b1ff"
  fn: "nonce()(uint256)"
  is: 27
  says: "the Safe has run 27 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xa394577e7293d6f919477f295777ac5547e4b1ff"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xa394577e7293d6f919477f295777ac5547e4b1ff"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa394577e7293d6f919477f295777ac5547e4b1ff"]
  is: 4200643667
  says: "the Safe holds 42.01 WBTC"
  for: [what, evidence-3]
- id: taken
  call: "0xa394577e7293d6f919477f295777ac5547e4b1ff"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000fa60bc53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082fbef156528ffe8f3887736e4e48cd0fe2df44e8edae1c4cdd6bde0f5e51b0ee82b30422f5d0d21a6aa6236d9f684f2a69c6254314598b4d148ec83140f63e9fa1cc2ab8ca1cfa70c57380ba5b66756c2bedfab86f2af8156cf8917e3a054fecff2097225ffd4d34e180c11db91126398fea385915dbff9d5fe6ad727ae1a41d8291b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa394577e7293d6f919477f295777ac5547e4b1ff":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the WBTC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa394577e7293d6f919477f295777ac5547e4b1ff"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000fa60bc53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082fbef156528ffe8f3887736e4e48cd0fe2df44e8edae1c4cdd6bde0f5e51b0ee82b30422f5d0d21a6aa6236d9f684f2a69c6254314598b4d148ec83140f63e9fa1cc2ab8ca1cfa70c57380ba5b66756c2bedfab86f2af8156cf8917e3a054fecff2097225ffd4d34e180c11db91126398fea385915dbff9d5fe6ad727ae1a41d8291b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xa394577e7293d6f919477f295777ac5547e4b1ff"
  data: "0x6a7612020000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c5990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000fa60bc53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082fbef156528ffe8f3887736e4e48cd0fe2df44e8edae1c4cdd6bde0f5e51b0ee82b30422f5d0d21a6aa6236d9f684f2a69c6254314598b4d148ec83140f63e9fa1cc2ab8ca1cfa70c57380ba5b66756c2bedfab86f2af8156cf8917e3a054fecff2097225ffd4d34e180c11db91126398fea385915dbff9d5fe6ad727ae1a41d8291b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa394577e7293d6f919477f295777ac5547e4b1ff":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa394577e7293d6f919477f295777ac5547e4b1ff"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000012a95e2f0cba69d20002ab422f3af8d2f028ad3e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa394577e7293d6f919477f295777ac5547e4b1ff"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa394577e7293d6f919477f295777ac5547e4b1ff"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000012a95e2f0cba69d20002ab422f3af8d2f028ad3e000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/13a508fbf370aab10b09fcafacc07dee84b05687/safe-cards/whose/group-6.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: shared-1
  call: "0x0845f20d91bdce22c4beb8db1364552a07a27aa3"
  fn: "getOwners()(address[])"
  is: ["0x6d067e65bc303d14d028425fb7cf0e0f79ba21a1", "0x10c6b040fda2c5101ad84c28ebe001bcc281094c", "0xb60dc87521f1b5ced5449bcc53632063a97b5a4d", "0xbdf48684035a65d05615522c71a10b1e10cadd54", "0x227982fac9e83ee495394ea22ae89019f26a49cf", "0x814e8543ada1bd157299cdf460c67f7d319f4832", "0x8ba4623f3d1096ed342529cf14d8edfb66eafa25"]
  says: "Safe 0x0845f20d has five of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x0845f20d91bdce22c4beb8db1364552a07a27aa3"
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
reviews:
- who: "skylenet:T-01a2d318-2b7d-7064-924d-028ea628b494, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 2-of-9 Safe with nine plain ECDSA owners, no module or guard, ecrecover checks membership only, and two test keys move the WBTC while the real owners refuse."
  claims: "ae17bfce5745c9c433980b467d10d8187cb00fa92d71dd852671b10b698dc42e"
related: []
---

## What happens

This Safe runs any transaction that two of its nine owners sign. All nine owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 42.01 WBTC. Two of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa394577e7293d6f919477f295777ac5547e4b1ff#readProxyContract) needs two of its nine owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [WBTC](https://etherscan.io/address/0x2260fac5e5542a773aa44fbcfedf7c193bc2c599?a=0xa394577e7293d6f919477f295777ac5547e4b1ff) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xa394577e7293d6f919477f295777ac5547e4b1ff: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 19.52 ETH + 5 priced tokens = $2,054,555
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: WBTC $2.02M, ETH $30k. `value.usd` doesn't count PEPE $47k.
- Shared keys: one forgery of two keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x0845f20d, $1.3M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x67cc0809 paid in $7.6M; the owners took out nothing. 0xc34d1a73 paid in $546k, and gave an owner most of its ETH before that owner ran the Safe. One former owner counts as owner. Of what it holds today, about 84% is the owners' by three ways of counting. The rest came from other accounts, the most from 0xd1939333 ($788k), 0x6cc8dcbc ($7k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

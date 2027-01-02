---
id: safel2-54752f87-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged keys move all it holds; the owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x54752f87a3f8b6c594c9afb110b2c491614de204"
  name: "SafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x54752f87a3f8b6c594c9afb110b2c491614de204#code
  proxy_of: "0xedd160febbd92e350d4d398fb636302fccd67c7e"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1385739
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the module, or give it post-quantum members; then swap every owner key for a post-quantum signer contract."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0x54752f87a3f8b6c594c9afb110b2c491614de204"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x54752f87a3f8b6c594c9afb110b2c491614de204"
  fn: "getOwners()(address[])"
  is: ["0xa8a6fd0bc04e69e1a75a112abcd76407c211cec8", "0x505f36c6b7463052f0466ca8feece68c3016e953", "0x111bc840462206059b0050212648c2359e2cfaee"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa8a6fd0bc04e69e1a75a112abcd76407c211cec8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x505f36c6b7463052f0466ca8feece68c3016e953"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x111bc840462206059b0050212648c2359e2cfaee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x54752f87a3f8b6c594c9afb110b2c491614de204"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x54752f87a3f8b6c594c9afb110b2c491614de204"
  slot: "0x0"
  is: "0x000000000000000000000000edd160febbd92e350d4d398fb636302fccd67c7e"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x54752f87a3f8b6c594c9afb110b2c491614de204"
  fn: "nonce()(uint256)"
  is: 38
  says: "the Safe has run 38 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x54752f87a3f8b6c594c9afb110b2c491614de204"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xdb7b9268620f7521916a30530cfa8bd403f747e2"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Roles module"
  for: [what, action, notes]
- id: role-members
  call: "0xdb7b9268620f7521916a30530cfa8bd403f747e2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xdf42c5cbb22d745c5876ab65f8be513b1b28c338"], "0x0000000000000000000000000000000000000001"]
  says: "one account may act through it"
  for: [what, action, notes]
- id: role-member-is
  code: "0xdf42c5cbb22d745c5876ab65f8be513b1b28c338"
  is: empty
  says: "0xdf42c5cb has no code: a plain key"
  for: [what, action, notes]
- id: role-limits
  source: "0xdb7b9268620f7521916a30530cfa8bd403f747e2"
  file: Roles.sol
  line: 109
  has: "Consumption[] memory consumptions = _authorize("
  says: "the module checks each call against the limits of the role"
  for: [what, action, notes]
- id: role-owner
  call: "0xdb7b9268620f7521916a30530cfa8bd403f747e2"
  fn: "owner()(address)"
  is: "0x54752f87a3f8b6c594c9afb110b2c491614de204"
  says: "the owner of the module, who sets the limits, is this Safe"
  for: [action, notes]
- id: module-off
  call: "0x54752f87a3f8b6c594c9afb110b2c491614de204"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000db7b9268620f7521916a30530cfa8bd403f747e2"
  from: "0x54752f87a3f8b6c594c9afb110b2c491614de204"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x54752f87a3f8b6c594c9afb110b2c491614de204"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x54752f87a3f8b6c594c9afb110b2c491614de204"]
  is: 1386091447288
  says: "the Safe holds 1,386,091 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000054752f87a3f8b6c594c9afb110b2c491614de2040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002846a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000142b97d03f80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822c3150b08edd22483d73c3d599f0a9cba3b4f4de2dd26c5b6600b1d50a9390957a982ad9b92368b452e4955230e394255c6da7f3a99f3800cd760fc569edb8db1b49d3a652a9c04ff7c86990cd6de3cb83a23fef07ca878a44247a3ec244e8ee6767d28a1a7ffa8fb0bd9ff0699b8f5340e5ef4b5903ef03d7140a460cd0febdcb1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x54752f87a3f8b6c594c9afb110b2c491614de204":
      stateDiff:
        "0xb304a229460c22eeff29d7affcab6823b512e4f8eed8111fbd8722d56014aa7d": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xc11d02123206275a4b1fe6294aa6a2bdf9ffe64287ccbcb63ba16e37f19cedc7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, they approve and the USDC goes to a stranger, in one call"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000054752f87a3f8b6c594c9afb110b2c491614de2040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002846a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000142b97d03f80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822c3150b08edd22483d73c3d599f0a9cba3b4f4de2dd26c5b6600b1d50a9390957a982ad9b92368b452e4955230e394255c6da7f3a99f3800cd760fc569edb8db1b49d3a652a9c04ff7c86990cd6de3cb83a23fef07ca878a44247a3ec244e8ee6767d28a1a7ffa8fb0bd9ff0699b8f5340e5ef4b5903ef03d7140a460cd0febdcb1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000054752f87a3f8b6c594c9afb110b2c491614de2040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002846a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000142b97d03f80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000822c3150b08edd22483d73c3d599f0a9cba3b4f4de2dd26c5b6600b1d50a9390957a982ad9b92368b452e4955230e394255c6da7f3a99f3800cd760fc569edb8db1b49d3a652a9c04ff7c86990cd6de3cb83a23fef07ca878a44247a3ec244e8ee6767d28a1a7ffa8fb0bd9ff0699b8f5340e5ef4b5903ef03d7140a460cd0febdcb1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x54752f87a3f8b6c594c9afb110b2c491614de204":
      stateDiff:
        "0xb304a229460c22eeff29d7affcab6823b512e4f8eed8111fbd8722d56014aa7d": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [evidence-3, notes]
- id: swap-run-1
  call: "0x54752f87a3f8b6c594c9afb110b2c491614de204"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a8a6fd0bc04e69e1a75a112abcd76407c211cec8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x54752f87a3f8b6c594c9afb110b2c491614de204"
  is: "0x"
  says: "this Safe, on its owners' approval, can put a contract in a key's place"
  for: [justification, action, notes]
- id: swap-stranger-1
  call: "0x54752f87a3f8b6c594c9afb110b2c491614de204"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a8a6fd0bc04e69e1a75a112abcd76407c211cec8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/368c9a00388d6734fc673bd23859b54980a4a1e4/safe-cards/whose/group-b2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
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

This Safe obeys two of its three owners. All are plain keys. A quantum attacker who derives two of them can take all it holds, above all 1,386,091 USDC. One more key can alone act for it through a roles module, within limits its owners set.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xedd160febbd92e350d4d398fb636302fccd67c7e#code) recovers each key's signature with ECDSA. It then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x54752f87a3f8b6c594c9afb110b2c491614de204#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places approve, and all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x54752f87a3f8b6c594c9afb110b2c491614de204) goes to a stranger; with one key fewer it fails.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce and has checkNSignatures count 2 valid owner approvals. A key's signature is recovered with ecrecover. An owner can also approve the hash with approveHash, in a transaction of its own.

Rating: the owners can fix it in place, by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xedd160febbd92e350d4d398fb636302fccd67c7e
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x54752f87a3f8b6c594c9afb110b2c491614de204: verified, name GnosisSafeProxy
- Sourcify for 0xedd160febbd92e350d4d398fb636302fccd67c7e: verified, name SafeL2
- value at block 26,740,000: 0.00 ETH + 1 priced token = $1,385,739
- Roles module 0xdb7b9268: one more key can alone make the calls its roles allow. What they allow was not read, so nothing here says how much can be taken that way.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: USDC $1.39M.
- The simulation writes test keys into the owner lists and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0xcca23722, a wallet contract tied to the owners, paid in $1.4M; where that came from isn't read, so it doesn't count as theirs. Three former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xe5db7985 ($5.0M), 0xcca23722 ($1.4M), 0x55fe002a ($102k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

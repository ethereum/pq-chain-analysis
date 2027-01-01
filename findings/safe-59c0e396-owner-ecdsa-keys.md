---
id: safe-59c0e396-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-2 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x59c0e3962cca19ee24132565a21e4be1adf96ee6"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x59c0e3962cca19ee24132565a21e4be1adf96ee6#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 7472214
  whose: operator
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
  call: "0x59c0e3962cca19ee24132565a21e4be1adf96ee6"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x59c0e3962cca19ee24132565a21e4be1adf96ee6"
  fn: "getOwners()(address[])"
  is: ["0xec29d28ea16e52bf8c282413def90f0ed7575f0d", "0x81fefc1e44680085de547c0c7b210d05a6f69856"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xec29d28ea16e52bf8c282413def90f0ed7575f0d"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x81fefc1e44680085de547c0c7b210d05a6f69856"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x59c0e3962cca19ee24132565a21e4be1adf96ee6"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x59c0e3962cca19ee24132565a21e4be1adf96ee6"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x59c0e3962cca19ee24132565a21e4be1adf96ee6"
  fn: "nonce()(uint256)"
  is: 36
  says: "the Safe has run 36 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x59c0e3962cca19ee24132565a21e4be1adf96ee6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x59c0e3962cca19ee24132565a21e4be1adf96ee6"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x9d39a5de30e57443bff2a8307a4256c8797a3497"
  fn: "balanceOf(address)(uint256)"
  args: ["0x59c0e3962cca19ee24132565a21e4be1adf96ee6"]
  is: 3135622940175487940954687
  says: "the Safe holds 3,135,623 sUSDe"
  for: [what, evidence-3]
- id: taken
  call: "0x59c0e3962cca19ee24132565a21e4be1adf96ee6"
  data: "0x6a7612020000000000000000000000009d39a5de30e57443bff2a8307a4256c8797a34970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000297fe75cf1f41ff980a3f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c89ee794c3df8716019ea29d48d1c201c7ea8bc0f89636bf0ac9e84b6309a94708e5c3e710a17188288b248b2f6eefac71309c6e3bd86a2307c40a673398747a1be8e9cdec04b88faf107d4991df9d2c259fc5ceeddd871a67f79d9444fde7df6022a751fdf425ed1207fb34a1cbd09b2d775dcf71b4f748a6d19fe04062cd6b481c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x59c0e3962cca19ee24132565a21e4be1adf96ee6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the sUSDe to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x59c0e3962cca19ee24132565a21e4be1adf96ee6"
  data: "0x6a7612020000000000000000000000009d39a5de30e57443bff2a8307a4256c8797a34970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000297fe75cf1f41ff980a3f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c89ee794c3df8716019ea29d48d1c201c7ea8bc0f89636bf0ac9e84b6309a94708e5c3e710a17188288b248b2f6eefac71309c6e3bd86a2307c40a673398747a1be8e9cdec04b88faf107d4991df9d2c259fc5ceeddd871a67f79d9444fde7df6022a751fdf425ed1207fb34a1cbd09b2d775dcf71b4f748a6d19fe04062cd6b481c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x59c0e3962cca19ee24132565a21e4be1adf96ee6"
  data: "0x6a7612020000000000000000000000009d39a5de30e57443bff2a8307a4256c8797a34970000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000297fe75cf1f41ff980a3f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082c89ee794c3df8716019ea29d48d1c201c7ea8bc0f89636bf0ac9e84b6309a94708e5c3e710a17188288b248b2f6eefac71309c6e3bd86a2307c40a673398747a1be8e9cdec04b88faf107d4991df9d2c259fc5ceeddd871a67f79d9444fde7df6022a751fdf425ed1207fb34a1cbd09b2d775dcf71b4f748a6d19fe04062cd6b481c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x59c0e3962cca19ee24132565a21e4be1adf96ee6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x59c0e3962cca19ee24132565a21e4be1adf96ee6"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ec29d28ea16e52bf8c282413def90f0ed7575f0d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x59c0e3962cca19ee24132565a21e4be1adf96ee6"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x59c0e3962cca19ee24132565a21e4be1adf96ee6"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ec29d28ea16e52bf8c282413def90f0ed7575f0d000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,740,000: the Safe 1.4.1 proxy (singleton 0x41675c09) needs two of its two owners, 0xec29d28e (an EIP-7702 delegation whose ECDSA key still signs here) and 0x81fefc1e (a plain ECDSA key), with no module and no guard; it holds 3,135,623 sUSDe; two test keys in the owners' places send all the sUSDe to a stranger while the real owners and one key fewer are refused; swapOwner (0xe318b52b) puts a contract in an owner's place only through a Safe self-call, and the Safe asks a contract owner through isValidSignature(bytes,bytes) with magic 0x20c13b0b (the final 0x1626ba7e is not in the singleton). whose operator: the who-paid table at b21bd900 shows the owners' share 100% under all three accountings, owner 0xec29d28e paid in $9.6M and the owners took out $2.0M, no former owners, and no other account left money; no canceller, guardian or pause is named, and none is set (no module, no guard)."
  claims: "fd6e0806a943221be6cced86072b0929a6693bcc8e7316503a26f969ab7533c3"
related: []
---

## What happens

This Safe runs any transaction that two of its two owners sign. All two owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 3,135,623 sUSDe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x59c0e3962cca19ee24132565a21e4be1adf96ee6#readProxyContract) needs two of its two owners; one of them carries an EIP-7702 delegation.
- In a simulation, two test keys in the owners' places make the Safe send all its [sUSDe](https://etherscan.io/address/0x9d39a5de30e57443bff2a8307a4256c8797a3497?a=0x59c0e3962cca19ee24132565a21e4be1adf96ee6) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x59c0e3962cca19ee24132565a21e4be1adf96ee6: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.48 ETH + 4 priced tokens = $7,472,214, of it $386,751 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: sUSDe worth $3,969,139, sUSDS worth $3,075,597, stUSDS worth $387,729, USDC worth $39,990, ETH worth $737.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xec29d28e paid in $9.6M; the owners took out $2.0M. No owner was ever removed. No other account left money here. So the money is read as the owners' own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

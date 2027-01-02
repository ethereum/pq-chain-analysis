---
id: gnosissafe-90a95326-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x90a95326c62bbd13ebd0f8e0a96e6557b027e219#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3362553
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
  call: "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"
  fn: "getOwners()(address[])"
  is: ["0xa10b854fd9ca51f614f63e0755c5b644b5445eaa", "0x4dcbc83d87d3acfdb2e709566b777f52ea2f13e9", "0x9ffdc3569c2a5a8c3a78577060ed9bb7e5f3d989"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa10b854fd9ca51f614f63e0755c5b644b5445eaa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x4dcbc83d87d3acfdb2e709566b777f52ea2f13e9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x9ffdc3569c2a5a8c3a78577060ed9bb7e5f3d989"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"
  fn: "nonce()(uint256)"
  is: 51
  says: "the Safe has run 51 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xe1753f2e00940cc31213dd92013cf019dfe4ca1d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"]
  is: 1894842393295913602185079
  says: "the Safe holds 1,894,842 sGho"
  for: [what, evidence-3]
- id: taken
  call: "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"
  data: "0x6a761202000000000000000000000000e1753f2e00940cc31213dd92013cf019dfe4ca1d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001913f9ca9d55e5886f77700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008248ff468293b5711f58d84f3dbdd35f3e7d92ff9da62035524d6fc8e82cad487f6e9cbaad349c249ff5d2b07b4969b2d135a02e3d3745c0f2a2e67f20dac9a9ff1ba9f8553430621a726308788793ed5cb4a0afb95ce8310d954352bde54f3683cd1e2c72d4ddf3d1f3f788456a44300342f34369da72c17431335d08d16fb53c8e1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the sGho to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"
  data: "0x6a761202000000000000000000000000e1753f2e00940cc31213dd92013cf019dfe4ca1d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001913f9ca9d55e5886f77700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008248ff468293b5711f58d84f3dbdd35f3e7d92ff9da62035524d6fc8e82cad487f6e9cbaad349c249ff5d2b07b4969b2d135a02e3d3745c0f2a2e67f20dac9a9ff1ba9f8553430621a726308788793ed5cb4a0afb95ce8310d954352bde54f3683cd1e2c72d4ddf3d1f3f788456a44300342f34369da72c17431335d08d16fb53c8e1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"
  data: "0x6a761202000000000000000000000000e1753f2e00940cc31213dd92013cf019dfe4ca1d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001913f9ca9d55e5886f77700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008248ff468293b5711f58d84f3dbdd35f3e7d92ff9da62035524d6fc8e82cad487f6e9cbaad349c249ff5d2b07b4969b2d135a02e3d3745c0f2a2e67f20dac9a9ff1ba9f8553430621a726308788793ed5cb4a0afb95ce8310d954352bde54f3683cd1e2c72d4ddf3d1f3f788456a44300342f34369da72c17431335d08d16fb53c8e1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a10b854fd9ca51f614f63e0755c5b644b5445eaa000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a10b854fd9ca51f614f63e0755c5b644b5445eaa000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x8c106eedad96553e64287a5a6839c3cc78afa3d0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"]
  is: 792234112210877719731149
  says: "the Safe holds 792,234 gtusdcp"
  for: [what, notes]
- id: taken-2
  call: "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"
  data: "0x6a7612020000000000000000000000008c106eedad96553e64287a5a6839c3cc78afa3d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000a7c318e74392a2d35bcd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008291baca59428b0fa03e2bf09f161e83087982b65f9b22116716eba08dfb0d95ef7867faab7bac29980eb1eace7ea919f0bc4575cf909f6631de8d5f77518835c91c98ec4a8066f281d7707d2fd119724cbebc54fcc89261922115a01c3da07168375e1bd84be636f9329e281f24a6f139d050829323ee0da36641d5f0d3b4a46b581b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x90a95326c62bbd13ebd0f8e0a96e6557b027e219":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 792,234 gtusdcp to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x90a95326c62bbd13ebd0f8e0a96e6557b027e219"]
  is: 306198668150442377844
  says: "the Safe holds 306 wstETH"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that two of its three owners sign. All three owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,894,842 sGho, 792,234 gtusdcp and 306 wstETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x90a95326c62bbd13ebd0f8e0a96e6557b027e219#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [sGho](https://etherscan.io/address/0xe1753f2e00940cc31213dd92013cf019dfe4ca1d?a=0x90a95326c62bbd13ebd0f8e0a96e6557b027e219) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x90a95326c62bbd13ebd0f8e0a96e6557b027e219: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $3,362,553, of it $2,775,707 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 1,894,842 sGho ($1.9M), 792,234 gtusdcp ($0.8M), 306 wstETH ($0.6M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).

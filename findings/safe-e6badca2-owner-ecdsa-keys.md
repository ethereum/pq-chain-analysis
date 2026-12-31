---
id: safe-e6badca2-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 30067510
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
  says: owner changes need a Safe transaction, so its owners approve them
  for: [action, justification]
- id: threshold
  call: "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee"
  fn: "getOwners()(address[])"
  is: ["0x5e90387025235d07576f80c76b3e57ec96547ec4", "0x0c301bfa211e5995e3dea05c2e2457c379826e13", "0xb249f8d6781b1a3b2ad6bcaa6af0660c7e22877e"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x5e90387025235d07576f80c76b3e57ec96547ec4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x0c301bfa211e5995e3dea05c2e2457c379826e13"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb249f8d6781b1a3b2ad6bcaa6af0660c7e22877e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee"
  fn: "nonce()(uint256)"
  is: 1
  says: "the Safe has run one transaction, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee"]
  is: 19662084621924017766098
  says: "the Safe holds 19,662 stETH"
  for: [what, evidence-3]
- id: taken
  call: "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000429e23cfd736bc1fed20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c353d991ddc19902f551bbe8e97e125cbb4eca44b5ca782c9ad2037af0a98a0b2a4c48ff1b19c973ff307bd420eb8bb9276cfd66710216e795634f6b6c9a97c84f1b39b6d6379f93273115ce13563c741ca7f07c37d803fc19694c98eacfea9319d551c03147a7ac5cea72b3f487c2153a793f67b722c0d2bd953cd78a3425cfc9da1c829e360e316a0cb076f5461f16c30f243185d79fb86b38b3945042dfe2ccdafd59c942d1164de7799c3fee3df7f5e8fb1839ba5824afd4191bef785d8db22d831b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the stETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000429e23cfd736bc1fed20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c353d991ddc19902f551bbe8e97e125cbb4eca44b5ca782c9ad2037af0a98a0b2a4c48ff1b19c973ff307bd420eb8bb9276cfd66710216e795634f6b6c9a97c84f1b39b6d6379f93273115ce13563c741ca7f07c37d803fc19694c98eacfea9319d551c03147a7ac5cea72b3f487c2153a793f67b722c0d2bd953cd78a3425cfc9da1c829e360e316a0cb076f5461f16c30f243185d79fb86b38b3945042dfe2ccdafd59c942d1164de7799c3fee3df7f5e8fb1839ba5824afd4191bef785d8db22d831b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee"
  data: "0x6a761202000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000429e23cfd736bc1fed20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c353d991ddc19902f551bbe8e97e125cbb4eca44b5ca782c9ad2037af0a98a0b2a4c48ff1b19c973ff307bd420eb8bb9276cfd66710216e795634f6b6c9a97c84f1b39b6d6379f93273115ce13563c741ca7f07c37d803fc19694c98eacfea9319d551c03147a7ac5cea72b3f487c2153a793f67b722c0d2bd953cd78a3425cfc9da1c829e360e316a0cb076f5461f16c30f243185d79fb86b38b3945042dfe2ccdafd59c942d1164de7799c3fee3df7f5e8fb1839ba5824afd4191bef785d8db22d831b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005e90387025235d07576f80c76b3e57ec96547ec4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005e90387025235d07576f80c76b3e57ec96547ec4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Three test owner keys send all 19,662 stETH at the block; two are refused, and so are the real owners. No module or guard is set."
  claims: "78fe9e00af8125c3787370ba07a98f718e067edd5fdfb09203e50b7ace8f775b"
related: []
---

## What happens

This Safe runs any transaction that all three of its owners sign. All are ECDSA keys. A quantum attacker who derives all three can take all it holds, above all 19,662 stETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee#readProxyContract) needs all three of its owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [stETH](https://etherscan.io/address/0xae7ab96520de3a18e5e111b5eaab095312d7fe84?a=0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xe6badca2d7d5bcf08f2daeba1be725d0e03ea8ee: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $30,067,510
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: stETH worth $30,067,510.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. The owners' accounts paid in $32.8M and took out $3.2M. No other account paid in. So the money is read as the owners' own.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2026-12-31: read for #6855: whose money it is read again from every payment; a check's wording corrected.

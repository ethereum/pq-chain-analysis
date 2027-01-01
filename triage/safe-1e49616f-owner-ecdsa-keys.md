---
id: safe-1e49616f-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e49616fd3471cb9b961b54e355a93853dc976c9#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2183514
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
  call: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  fn: "getOwners()(address[])"
  is: ["0x1d19dbe1e218f9eefc3953371347b33daa71fb7c", "0xea6b72e21b699eafd337bd9287b5a4fecacc1e85", "0xb387a889a149dbe12f56c9ca0f064e06bb68f764", "0xdee0b1324655cc69a7b0b13c2357abffce281156", "0x397b820ec5c593208605b3cf63b70f45a7aaa7a2", "0x1278ae449135feae16ba9d94f4eb02732ee43133"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x1d19dbe1e218f9eefc3953371347b33daa71fb7c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xea6b72e21b699eafd337bd9287b5a4fecacc1e85"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb387a889a149dbe12f56c9ca0f064e06bb68f764"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xdee0b1324655cc69a7b0b13c2357abffce281156"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x397b820ec5c593208605b3cf63b70f45a7aaa7a2"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x1278ae449135feae16ba9d94f4eb02732ee43133"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  fn: "nonce()(uint256)"
  is: 1276
  says: "the Safe has run 1,276 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1e49616fd3471cb9b961b54e355a93853dc976c9"]
  is: 1899798933971
  says: "the Safe holds 1,899,799 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001ba54d731d30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3539ae472be7ea05671541df1e3fbaaaf8df7ef2dbb9e1132fd9d31b363fd11a522199dcbffbd61f8e25fd123242ce03270663b16bbc9e3a35024b8c4e01dec071bf2c35341dbc00a3902593a2329d0818c7d34284c6b07c2bea5c24445a59216e3380b0db0cb17f0bad7ac276e508b11b87c63d0c1daf044151413355385751d731c0ac368b27bd9925b933a169d427a0995f3556c40874175c3eba2884a790e0bbf2f84f29f7407028fe3c92002cdbbb345814970e14cb7d7311aeec59bbd2d76cc1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1e49616fd3471cb9b961b54e355a93853dc976c9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001ba54d731d30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3539ae472be7ea05671541df1e3fbaaaf8df7ef2dbb9e1132fd9d31b363fd11a522199dcbffbd61f8e25fd123242ce03270663b16bbc9e3a35024b8c4e01dec071bf2c35341dbc00a3902593a2329d0818c7d34284c6b07c2bea5c24445a59216e3380b0db0cb17f0bad7ac276e508b11b87c63d0c1daf044151413355385751d731c0ac368b27bd9925b933a169d427a0995f3556c40874175c3eba2884a790e0bbf2f84f29f7407028fe3c92002cdbbb345814970e14cb7d7311aeec59bbd2d76cc1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  data: "0x6a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000001ba54d731d30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3539ae472be7ea05671541df1e3fbaaaf8df7ef2dbb9e1132fd9d31b363fd11a522199dcbffbd61f8e25fd123242ce03270663b16bbc9e3a35024b8c4e01dec071bf2c35341dbc00a3902593a2329d0818c7d34284c6b07c2bea5c24445a59216e3380b0db0cb17f0bad7ac276e508b11b87c63d0c1daf044151413355385751d731c0ac368b27bd9925b933a169d427a0995f3556c40874175c3eba2884a790e0bbf2f84f29f7407028fe3c92002cdbbb345814970e14cb7d7311aeec59bbd2d76cc1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1e49616fd3471cb9b961b54e355a93853dc976c9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001d19dbe1e218f9eefc3953371347b33daa71fb7c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x1e49616fd3471cb9b961b54e355a93853dc976c9"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001d19dbe1e218f9eefc3953371347b33daa71fb7c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  fn: "getOwners()(address[])"
  is: ["0xb387a889a149dbe12f56c9ca0f064e06bb68f764", "0x1278ae449135feae16ba9d94f4eb02732ee43133", "0x397b820ec5c593208605b3cf63b70f45a7aaa7a2", "0xdee0b1324655cc69a7b0b13c2357abffce281156"]
  says: "Safe 0x25c173a4 has 4 of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x25c173a491c445fec7380346db8f3dc54d73192b"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "and needs 2 of them"
  for: [what, notes]
- id: shared-1-holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x25c173a491c445fec7380346db8f3dc54d73192b"]
  is: 1473781794452
  says: "what 0x25c173a4 holds in USDC, the group's largest holding"
  for: [what, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/036c5b53486671f72f3f26f3d39234f403a451bc/safe-cards/whose/group-46d3-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [safe-25c173a4-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,899,799 USDC. Three of the same keys also open one more Safe; the two hold about $5 million.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x1e49616fd3471cb9b961b54e355a93853dc976c9#readProxyContract) needs three of its six owners; one of them carries an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x1e49616fd3471cb9b961b54e355a93853dc976c9) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- Sourcify and Etherscan (a Similar Match only) for 0x1e49616fd3471cb9b961b54e355a93853dc976c9: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 56.42 ETH + 2 priced tokens = $2,183,514
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDC $1.9M, USDT $197k, ETH $87k; $2.2M in all. `value.usd` counts only ETH and the tokens our tool prices.
- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: 0x25c173a4 $2.8M. With this one's $2.2M, $5.0M in all.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. 0x84953c53, a Safe under the same owners, paid in $1.7M; where that came from isn't read, so it doesn't count as theirs. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0xf70da978 ($2.0M), 0x84953c53 ($1.7M), 0xa9d1e08c ($1.2M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 243 Safes of $2M to $5M without a card.

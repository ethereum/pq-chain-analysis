---
id: safe-10ce7e33-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-2 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x10ce7e338713b6fedf082b541c06c43648c9e46f"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x10ce7e338713b6fedf082b541c06c43648c9e46f#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 24676755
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x10ce7e338713b6fedf082b541c06c43648c9e46f"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x10ce7e338713b6fedf082b541c06c43648c9e46f"
  fn: "getOwners()(address[])"
  is: ["0xdf7abd358e4a7ca76db78c3e61f28d2644ccb516", "0xfa3b068b287e7d6b95a75cca21cdc2f31653c962"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xdf7abd358e4a7ca76db78c3e61f28d2644ccb516"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xfa3b068b287e7d6b95a75cca21cdc2f31653c962"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x10ce7e338713b6fedf082b541c06c43648c9e46f"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x10ce7e338713b6fedf082b541c06c43648c9e46f"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x10ce7e338713b6fedf082b541c06c43648c9e46f"
  fn: "nonce()(uint256)"
  is: 19
  says: "the Safe has run 19 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x10ce7e338713b6fedf082b541c06c43648c9e46f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x10ce7e338713b6fedf082b541c06c43648c9e46f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xb576765fb15505433af24fee2c0325895c559fb2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x10ce7e338713b6fedf082b541c06c43648c9e46f"]
  is: 5906315032113278395143659
  says: "the Safe holds 5,906,315 senPYUSDmain"
  for: [what, evidence-3]
- id: taken
  call: "0x10ce7e338713b6fedf082b541c06c43648c9e46f"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000004e2b5fabde4d4469cd5eb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008236ab44b83d1765915c619c1ae1c1ff87f5ed9b914919bfa12dd23a36082ca8f963b59dda474deeba19680158f9483dbcd907e7d3fb425071d00f6afff24fb6111b4ebee81773ea5a529a1d514f81b1ce8ba69ea3c61c8081cb185190876d23b126167a98373062aa23618e8c378f93933ab31ce563b6fca993bfdae8757e6d7b731b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x10ce7e338713b6fedf082b541c06c43648c9e46f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the senPYUSDmain to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x10ce7e338713b6fedf082b541c06c43648c9e46f"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000004e2b5fabde4d4469cd5eb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008236ab44b83d1765915c619c1ae1c1ff87f5ed9b914919bfa12dd23a36082ca8f963b59dda474deeba19680158f9483dbcd907e7d3fb425071d00f6afff24fb6111b4ebee81773ea5a529a1d514f81b1ce8ba69ea3c61c8081cb185190876d23b126167a98373062aa23618e8c378f93933ab31ce563b6fca993bfdae8757e6d7b731b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x10ce7e338713b6fedf082b541c06c43648c9e46f"
  data: "0x6a761202000000000000000000000000b576765fb15505433af24fee2c0325895c559fb20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000004e2b5fabde4d4469cd5eb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008236ab44b83d1765915c619c1ae1c1ff87f5ed9b914919bfa12dd23a36082ca8f963b59dda474deeba19680158f9483dbcd907e7d3fb425071d00f6afff24fb6111b4ebee81773ea5a529a1d514f81b1ce8ba69ea3c61c8081cb185190876d23b126167a98373062aa23618e8c378f93933ab31ce563b6fca993bfdae8757e6d7b731b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x10ce7e338713b6fedf082b541c06c43648c9e46f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x10ce7e338713b6fedf082b541c06c43648c9e46f"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000df7abd358e4a7ca76db78c3e61f28d2644ccb516000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x10ce7e338713b6fedf082b541c06c43648c9e46f"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x10ce7e338713b6fedf082b541c06c43648c9e46f"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000df7abd358e4a7ca76db78c3e61f28d2644ccb516000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x6dc58a0fdfc8d694e571dc59b9a52eeea780e6bf"
  fn: "balanceOf(address)(uint256)"
  args: ["0x10ce7e338713b6fedf082b541c06c43648c9e46f"]
  is: 9914464014560386152257181
  says: "the Safe holds 9,914,464 senRLUSDv2"
  for: [what, notes]
- id: taken-2
  call: "0x10ce7e338713b6fedf082b541c06c43648c9e46f"
  data: "0x6a7612020000000000000000000000006dc58a0fdfc8d694e571dc59b9a52eeea780e6bf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000833782bd28106f9e5d69d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000824b400cfe3f830ac1dbb9bf49b507d5d8af39589796a9cccc564c8c1afdbd30ad670b56e5f8965ed455dfd16e2f8d1f0ce8d614a2512fbd88e1cd844a448b8c1e1c5e661094338ca08d0a088ffb792083634980801d8f4b7d0f390b277e22ba126e1aaddf8ab89c16a6d4dd7bdb49d33dc5240f7241f0345c306d0fbfadc85971971b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x10ce7e338713b6fedf082b541c06c43648c9e46f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 9,914,464 senRLUSDv2 to a stranger"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the Safe's owners and threshold, each owner a plain key, no module and no guard, the forged-owner run, all re-read; whose: operator, read from the recount on #6709: the owners paid in and no other account did, and nothing on the card or on chain contradicts it; MEDIUM: the owners can swap in post-quantum contract owners"
  claims: "d9ccb76709a2b4134c0f97436546c6a7d56ee9761c85cbb6d657289606c7061b"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at block 26,738,500: Safe 1.4.1 proxy, 2-of-2 plain ECDSA owners, no modules or guard, 5,906,315 senPYUSDmain and 9,914,464 senRLUSDv2 held; test keys move them."
  claims: "d338da5ca90b171ab061f5f12517f4b88fded1d9456e7aaa5fd312433bf8ea7b"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $24,676,755 equals the tool's figure (deposits net of debt); senPYUSDmain $12.0M and senRLUSDv2 $10.1M are $22.1M on deposit, plus wstETH $2.6M; changed text matches; nothing else changed."
  claims: "044f4b866dd5143cb1d4338004cdf4d41c7db035d87eff9ae743688a7ec0fe94"
related: []
---

## What happens

This Safe runs any transaction that both its owners sign. Both are ECDSA keys. A quantum attacker who derives both can take all it holds, above all 5,906,315 senPYUSDmain and 9,914,464 senRLUSDv2.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x10ce7e338713b6fedf082b541c06c43648c9e46f#readProxyContract) needs both its owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [senPYUSDmain](https://etherscan.io/address/0xb576765fb15505433af24fee2c0325895c559fb2?a=0x10ce7e338713b6fedf082b541c06c43648c9e46f) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x10ce7e338713b6fedf082b541c06c43648c9e46f: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $24,676,755, of it $22,116,873 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 5,906,315 senPYUSDmain ($12.0M), 9,914,464 senRLUSDv2 ($10.1M), 1,336 wstETH ($2.6M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. The owners' accounts paid in $61.5M and took out $37.1M. No other account paid in. So the money is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` changed from open to operator: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: #6656: confirmed by a second reader (not the finder): owners, threshold, modules and the forged-owner run re-read; whose read from the recount on #6709, nothing against it; MEDIUM stands.
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).

---
id: safe-67959227-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x67959227cd09d25fa4e43baff0dca9e36e028cfc#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 12379293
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  fn: "getOwners()(address[])"
  is: ["0x11c34d9c67162dd21273e8844c831f7b182026a6", "0x159a3685cd7fb5a0ab98667bf147c723bd55108e", "0x6ab18af4c6b1b6ea7273d79d81f70814c1a72089", "0x55fcf10dcf5098496f156512498e5c27378a61e1"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x11c34d9c67162dd21273e8844c831f7b182026a6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x159a3685cd7fb5a0ab98667bf147c723bd55108e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x6ab18af4c6b1b6ea7273d79d81f70814c1a72089"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x55fcf10dcf5098496f156512498e5c27378a61e1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  fn: "nonce()(uint256)"
  is: 172
  says: "the Safe has run 172 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xc035a7cf15375ce2706766804551791ad035e0c2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x67959227cd09d25fa4e43baff0dca9e36e028cfc"]
  is: 1402898949201977344452
  says: "the Safe holds 1,403 aEthLidowstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  data: "0x6a761202000000000000000000000000c035a7cf15375ce2706766804551791ad035e0c20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000004c0d22496c08a301c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b15165f1d8eb466a9a967b5cd75e997a956ac7bad7aca717de63755b4e534bdc44eac38ae3af5b6fb73858f8143553662cd9f34f840811f78905c98e752b6b3e1b2e493276695b20cf57ec34ba89a88f206fb3a3a87ceaf11d99247ee085ba93267cdd27b814800a1b60c5c941c1d36f5258c528c39726d97d50fdc0d7e0a059331c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x67959227cd09d25fa4e43baff0dca9e36e028cfc":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aEthLidowstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  data: "0x6a761202000000000000000000000000c035a7cf15375ce2706766804551791ad035e0c20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000004c0d22496c08a301c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b15165f1d8eb466a9a967b5cd75e997a956ac7bad7aca717de63755b4e534bdc44eac38ae3af5b6fb73858f8143553662cd9f34f840811f78905c98e752b6b3e1b2e493276695b20cf57ec34ba89a88f206fb3a3a87ceaf11d99247ee085ba93267cdd27b814800a1b60c5c941c1d36f5258c528c39726d97d50fdc0d7e0a059331c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  data: "0x6a761202000000000000000000000000c035a7cf15375ce2706766804551791ad035e0c20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000004c0d22496c08a301c4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082b15165f1d8eb466a9a967b5cd75e997a956ac7bad7aca717de63755b4e534bdc44eac38ae3af5b6fb73858f8143553662cd9f34f840811f78905c98e752b6b3e1b2e493276695b20cf57ec34ba89a88f206fb3a3a87ceaf11d99247ee085ba93267cdd27b814800a1b60c5c941c1d36f5258c528c39726d97d50fdc0d7e0a059331c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x67959227cd09d25fa4e43baff0dca9e36e028cfc":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011c34d9c67162dd21273e8844c831f7b182026a6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011c34d9c67162dd21273e8844c831f7b182026a6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x67959227cd09d25fa4e43baff0dca9e36e028cfc"]
  is: 1290880804796501248408
  says: "the Safe holds 1,291 wstETH"
  for: [what, notes]
- id: taken-2
  call: "0x67959227cd09d25fa4e43baff0dca9e36e028cfc"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c000000000000000000000000000000000000000000000045fa91e49531d2c9980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827971ebdf09b3f38bdf81f314cea9d13db830ea37c69e37890bec57f49a7b645b5a82da977eb2fbf3d9d9a4dc1c6d36aaad2e93d8b51e3970f0fc3063507d87a81c67120f5504e1e32f03e9b86cd15887354c9f36cf19b4622dd5b9f518461bd3f5278524e2e72837bb7a0e18375bb1a8990bb9337fadac0cdcbcde6dfb6b1a8cc41c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x67959227cd09d25fa4e43baff0dca9e36e028cfc":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 1,291 wstETH to a stranger"
  for: [what, notes]
- id: holds-3
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: "balanceOf(address)(uint256)"
  args: ["0x67959227cd09d25fa4e43baff0dca9e36e028cfc"]
  is: 1537726328675657681937
  says: "the Safe holds 1,538 stETH"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run clean: ECDSA owners, a test key set moves the funds, owners can swap in contract signers: class (a), MEDIUM."
  claims: "e3f11466d64dd064b002fa004bed5d49e2d944ea21f07e896005ccc966a5cf00"
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run clean: ECDSA owners, a test key set moves the funds, owners can swap in contract signers: class (a), MEDIUM."
  claims: "4a3396c532c03b698d93e190f86398875f27d3288be2f21fab0038f05a7ad1d7"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at block 26,738,500: Safe 1.4.1 proxy, 2-of-4 plain ECDSA owners, no modules or guard, 1,403 aEthLidowstETH, 1,291 wstETH and 1,538 stETH held; test keys move them."
  claims: "d35221641f1a7a089602cab920753a67e530cc6d30f24e37557e946dbc2c7a20"
related: []
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 1,403 aEthLidowstETH, 1,291 wstETH and 1,538 stETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x67959227cd09d25fa4e43baff0dca9e36e028cfc#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [aEthLidowstETH](https://etherscan.io/address/0xc035a7cf15375ce2706766804551791ad035e0c2?a=0x67959227cd09d25fa4e43baff0dca9e36e028cfc) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x67959227cd09d25fa4e43baff0dca9e36e028cfc: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 10 priced tokens = $12,379,293, of it $6,400,403 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 1,403 aEthLidowstETH ($2.7M), 1,291 wstETH ($2.5M), 1,538 stETH ($2.4M), 705 aEthwstETH ($1.4M), 742 aEthWETH ($1.1M), 1,123,098 USDC ($1.1M). `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and every token with a DefiLlama price at the block. The owners' accounts paid in $10.4M and took out $12.1M, $3.7M of it in OETH. So the owners' side has nothing left. Other accounts left $4.5M, and nothing shows whose that is. The rest of what the Safe holds is what the pooled money earned.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` figures counted again by full address and with about 280 tokens (#6709); `mixed` holds.
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2026-12-31: `whose` left open and the card back to a candidate: the first count had missed tokens the Safe paid back (OETH), and the owners' side has nothing left (#6921).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).

---
id: safe-188034c3-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-4 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x188034c342712bed86ad6ec97b72ecb7171bfbb9"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x188034c342712bed86ad6ec97b72ecb7171bfbb9#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 128924227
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
  says: owner changes need a Safe transaction, so three owners approve them
  for: [action, justification]
- id: threshold
  call: "0x188034c342712bed86ad6ec97b72ecb7171bfbb9"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x188034c342712bed86ad6ec97b72ecb7171bfbb9"
  fn: "getOwners()(address[])"
  is: ["0x4d12e1f3d97393f020b0467d3c70028f2d68c6df", "0x822e9e48e71bc752f50e207379ad96419710b43a", "0x1c1bad23ac3a30a5c32fb4de8d0f20d2bea676cd", "0x0e8430b90403a9b4559aee75573454b91f1db0a0"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x4d12e1f3d97393f020b0467d3c70028f2d68c6df"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x822e9e48e71bc752f50e207379ad96419710b43a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x1c1bad23ac3a30a5c32fb4de8d0f20d2bea676cd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x0e8430b90403a9b4559aee75573454b91f1db0a0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x188034c342712bed86ad6ec97b72ecb7171bfbb9"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x188034c342712bed86ad6ec97b72ecb7171bfbb9"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x188034c342712bed86ad6ec97b72ecb7171bfbb9"
  fn: "nonce()(uint256)"
  is: 35
  says: "the Safe has run 35 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x188034c342712bed86ad6ec97b72ecb7171bfbb9"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x188034c342712bed86ad6ec97b72ecb7171bfbb9"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x188034c342712bed86ad6ec97b72ecb7171bfbb9"]
  is: 93617540466735
  says: "the Safe holds 93,617,540 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x188034c342712bed86ad6ec97b72ecb7171bfbb9"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000005525083e882f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3977bed682689214f4c5c986935c046373b26847bf518054d1e4bf292b5b833fa02041861ec71ae1182e06e0a17faa93635790e68faa7577ca707e58cd79862331c1467e7ada465c24b58f7b6cd9a3e40451c1415422c7b475df014f6428a3d9cb95347e4d4db027852d4bd8f51841348d0619c8ec6b0135a91cf1e113030d547f61b4ccd5b3c71aaf03d7ff58820f7179f8634551561959932f8827623e4e4f52a38622e420439885a02e3f4eca899ee1cff31aa4f8b34c7d7941c62ad5e518c54901b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x188034c342712bed86ad6ec97b72ecb7171bfbb9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x188034c342712bed86ad6ec97b72ecb7171bfbb9"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000005525083e882f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3977bed682689214f4c5c986935c046373b26847bf518054d1e4bf292b5b833fa02041861ec71ae1182e06e0a17faa93635790e68faa7577ca707e58cd79862331c1467e7ada465c24b58f7b6cd9a3e40451c1415422c7b475df014f6428a3d9cb95347e4d4db027852d4bd8f51841348d0619c8ec6b0135a91cf1e113030d547f61b4ccd5b3c71aaf03d7ff58820f7179f8634551561959932f8827623e4e4f52a38622e420439885a02e3f4eca899ee1cff31aa4f8b34c7d7941c62ad5e518c54901b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x188034c342712bed86ad6ec97b72ecb7171bfbb9"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000005525083e882f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3977bed682689214f4c5c986935c046373b26847bf518054d1e4bf292b5b833fa02041861ec71ae1182e06e0a17faa93635790e68faa7577ca707e58cd79862331c1467e7ada465c24b58f7b6cd9a3e40451c1415422c7b475df014f6428a3d9cb95347e4d4db027852d4bd8f51841348d0619c8ec6b0135a91cf1e113030d547f61b4ccd5b3c71aaf03d7ff58820f7179f8634551561959932f8827623e4e4f52a38622e420439885a02e3f4eca899ee1cff31aa4f8b34c7d7941c62ad5e518c54901b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x188034c342712bed86ad6ec97b72ecb7171bfbb9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x188034c342712bed86ad6ec97b72ecb7171bfbb9"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004d12e1f3d97393f020b0467d3c70028f2d68c6df000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x188034c342712bed86ad6ec97b72ecb7171bfbb9"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x188034c342712bed86ad6ec97b72ecb7171bfbb9"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004d12e1f3d97393f020b0467d3c70028f2d68c6df000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 93,617,540 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x188034c342712bed86ad6ec97b72ecb7171bfbb9#readProxyContract) needs three of its four owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x188034c342712bed86ad6ec97b72ecb7171bfbb9) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x188034c342712bed86ad6ec97b72ecb7171bfbb9: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.01 ETH + 6 priced tokens = $128,924,227
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: USDT worth $93,524,859, USDtb worth $24,992,374, XAUt worth $10,305,063, USDC worth $101,917, ETH worth $14.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. None of today's owners paid in. 0xc4491296, an owner until block 26,567,311, sold the Safe's money and brought it back: it got $137.3M, mostly aEthUSDT and WBTC, and paid in $136.1M, mostly WBTC and then USDT. So that isn't money of its own. What came from outside is $100.1M from 0x348f52c8, $25.0M from 0x2d4d2a02 and $9.5M from two busy accounts. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-01: who owned the wallet at each payment read; the sentence on owners corrected (#209).

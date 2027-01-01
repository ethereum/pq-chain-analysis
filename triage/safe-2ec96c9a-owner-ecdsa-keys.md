---
id: safe-2ec96c9a-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 14785094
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
  call: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  fn: "getOwners()(address[])"
  is: ["0xe939d14e09ee32e19c4212909aad335cde446c4c", "0xac68d69dc0fe6e00bcdabee391b06d09098804bb", "0xc8c31213545f32230e0327db76df5538c2836081", "0x77f1c7f2fcacfc750c285a94e2aeae7d6b643a3a", "0x0c6b476f84aec67c09042e013ccdd3de77de5177", "0x01bc161f133d37ed8624f77e1dcf1671b9423c92", "0x6d3e7fe543eb2d8510e04116e03d5381be320d70", "0xe14722b5f1aa6ea161e547c5ca598068ec1b3bc0"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xe939d14e09ee32e19c4212909aad335cde446c4c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xac68d69dc0fe6e00bcdabee391b06d09098804bb"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xc8c31213545f32230e0327db76df5538c2836081"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x77f1c7f2fcacfc750c285a94e2aeae7d6b643a3a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x0c6b476f84aec67c09042e013ccdd3de77de5177"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x01bc161f133d37ed8624f77e1dcf1671b9423c92"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x6d3e7fe543eb2d8510e04116e03d5381be320d70"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xe14722b5f1aa6ea161e547c5ca598068ec1b3bc0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  fn: "nonce()(uint256)"
  is: 40
  says: "the Safe has run 40 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x1f9840a85d5af5bf1d1762f925bdaddc4201f984"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"]
  is: 3249995923881620000000000
  says: "the Safe holds 3,249,996 UNI"
  for: [what, evidence-3]
- id: taken
  call: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  data: "0x6a7612020000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f9840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000002b036a1ced1f244e8c8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e1bebc7ad7b3b263efa7c808cbb54a4527c86cb5e9b930cdd58b8988c8e0df4f6ea7acf14a108db84a34e58705155a2d1a8fe1ba68e3f783c372c0a46c4a0c0c1c7ef84a7c1fd393f5a3acc91bbf3b4a22dab215a3abecd581af779c9deb79533f6f91b1a9a329165829f3a3c63ffd27231afa312150c790d0d5402dcea866aef21cfc291303f9dce893ba3daf3aad56478ac35ae6514c64122e2bf6abf289dce7c031e266f85500242b84cf11254daef371d515dc8dc88d376ea089ae22f505baa31c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the UNI to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  data: "0x6a7612020000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f9840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000002b036a1ced1f244e8c8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e1bebc7ad7b3b263efa7c808cbb54a4527c86cb5e9b930cdd58b8988c8e0df4f6ea7acf14a108db84a34e58705155a2d1a8fe1ba68e3f783c372c0a46c4a0c0c1c7ef84a7c1fd393f5a3acc91bbf3b4a22dab215a3abecd581af779c9deb79533f6f91b1a9a329165829f3a3c63ffd27231afa312150c790d0d5402dcea866aef21cfc291303f9dce893ba3daf3aad56478ac35ae6514c64122e2bf6abf289dce7c031e266f85500242b84cf11254daef371d515dc8dc88d376ea089ae22f505baa31c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  data: "0x6a7612020000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f9840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000002b036a1ced1f244e8c8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e1bebc7ad7b3b263efa7c808cbb54a4527c86cb5e9b930cdd58b8988c8e0df4f6ea7acf14a108db84a34e58705155a2d1a8fe1ba68e3f783c372c0a46c4a0c0c1c7ef84a7c1fd393f5a3acc91bbf3b4a22dab215a3abecd581af779c9deb79533f6f91b1a9a329165829f3a3c63ffd27231afa312150c790d0d5402dcea866aef21cfc291303f9dce893ba3daf3aad56478ac35ae6514c64122e2bf6abf289dce7c031e266f85500242b84cf11254daef371d515dc8dc88d376ea089ae22f505baa31c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e939d14e09ee32e19c4212909aad335cde446c4c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e939d14e09ee32e19c4212909aad335cde446c4c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: holds-2
  call: "0x43415eb6ff9db7e26a15b704e7a3edce97d31c4e"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"]
  is: 695174023857
  says: "the Safe holds 695,174 USTB"
  for: [what, notes]
- id: holds-3
  call: "0x14d60e7fdc0d71d8611742720e4c50e7a974020c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"]
  is: 495684570132
  says: "the Safe holds 495,685 USCC"
  for: [what, notes]
- id: ustb-transfer
  call: "0x43415eb6ff9db7e26a15b704e7a3edce97d31c4e"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  reverts: true
  says: "USTB refuses a transfer from the Safe to an account the issuer does not allow"
  for: [what]
- id: uscc-transfer
  call: "0x14d60e7fdc0d71d8611742720e4c50e7a974020c"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10"
  reverts: true
  says: "USCC refuses a transfer from the Safe to an account the issuer does not allow"
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2cad3-e7c1-7475-b41c-3c6a5ea25a39, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the 3-of-8 Safe has eight plain ECDSA owners, no module or guard, and runs Safe 1.4.1 whose code holds the legacy selector 0x20c13b0b and not 0x1626ba7e, so the action's isValidSignature(bytes,bytes) fits; the run takes all 3,249,996 UNI. It also holds 695,174 USTB and 495,685 USCC, and both tokens refuse transfers from the Safe to an account the issuer does not allow. Whose mixed: owners paid in $456k of about $27M; owners can swap in place."
  claims: "f97d64f5308ba90631adfb844938e5c21349319ac67adc106491e32a25990302"
related: []
---

## What happens

This Safe runs any transaction that three of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 3,249,996 UNI. It also holds 695,174 USTB and 495,685 USCC, which move only to accounts the issuer allows.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10#readProxyContract) needs three of its eight owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [UNI](https://etherscan.io/address/0x1f9840a85d5af5bf1d1762f925bdaddc4201f984?a=0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 170 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x2ec96c9af82ddd650c0776cb0da93beaa7ce2a10: verified, name Proxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 22.53 ETH + 4 priced tokens = $14,785,094
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 3,249,996 UNI ($14.7M), 695,174 USTB ($7.9M), 495,685 USCC ($5.9M), 26,670 ENS ($73k), 50,389 USDC ($50k), 0.91 WBTC ($44k). `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: Etherscan's full lists up to block 26,738,500, replayed in order at that block's prices, not re-run here. The owners' accounts paid in $456k. Other accounts left $26.5M, the largest 0x1be02172 with all the UNI ($14.7M) and 0x50382897 with $10.0M in USDC, and neither gave an owner the ETH for a run. Of what the Safe holds now, 0.6 to 0.8% is the owners', by three accountings: in proportion, newest money first, and owners' withdrawals from their own part. Under 1% shows no owners' share.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
- 2026-12-31: the front names the largest holdings, from the scan for #6709.
- 2027-01-01: `whose` left open and the card back to a candidate: the owners' share of what it holds now is under 1% (#6921).

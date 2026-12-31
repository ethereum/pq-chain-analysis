---
id: safe-149b41b1-owner-ecdsa-keys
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
  address: "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 9990835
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
  call: "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5"
  fn: "getOwners()(address[])"
  is: ["0xcfc1fcbe15f24930945bc78c5fe5f2c1dc67b133", "0x251c2715a6885e173647ce06bf4670c9c6ed5ebf", "0x9d5b895e3a0a8b9f9db2aef2586976a68a14b9e1", "0x1e3ff50025143cb0bd9d5d3694cb2dec2b8e270f", "0xa06624e91a7c55ded241a47d9ad59d350a895fa8", "0xaba93e255116ebb3f9dee03b61423aa2af0d75c9", "0xcfcfa057ccf4081c237a1acb0a3dbc039482af00", "0x51abf2dee4eade50265b00f17fab22007bdaa3a5"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xcfc1fcbe15f24930945bc78c5fe5f2c1dc67b133"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x251c2715a6885e173647ce06bf4670c9c6ed5ebf"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x9d5b895e3a0a8b9f9db2aef2586976a68a14b9e1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x1e3ff50025143cb0bd9d5d3694cb2dec2b8e270f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xa06624e91a7c55ded241a47d9ad59d350a895fa8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xaba93e255116ebb3f9dee03b61423aa2af0d75c9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xcfcfa057ccf4081c237a1acb0a3dbc039482af00"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x51abf2dee4eade50265b00f17fab22007bdaa3a5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5"
  fn: "nonce()(uint256)"
  is: 112
  says: "the Safe has run 112 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5"]
  is: 6516692413441609707207
  says: "the Safe holds 6,517 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000001614546471be62a2ec700000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c36e87f800941471689f8055c5ac2cced4737404a0f89fdbc07c4cde700fecbcab118582b053a4926996ff0192cd8f13940d007c7d7b68997b0defae2548a509f71b5e462794eb820ec5510ef34004266eca568cc40311636e9393caae8fa1904dc26e20d56196c53b703e173a0068f43066d1c164fe260182f5e023966d41958d0c1cb4842c6bf1d9b4e6c8c9b2c633e36627b76e3c0b1233b07eee540c4aa2df57796bd30072fae721190bd53b90bbe67eefe0398d7dcadaa144a16f5e4444d5be641c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000001614546471be62a2ec700000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c36e87f800941471689f8055c5ac2cced4737404a0f89fdbc07c4cde700fecbcab118582b053a4926996ff0192cd8f13940d007c7d7b68997b0defae2548a509f71b5e462794eb820ec5510ef34004266eca568cc40311636e9393caae8fa1904dc26e20d56196c53b703e173a0068f43066d1c164fe260182f5e023966d41958d0c1cb4842c6bf1d9b4e6c8c9b2c633e36627b76e3c0b1233b07eee540c4aa2df57796bd30072fae721190bd53b90bbe67eefe0398d7dcadaa144a16f5e4444d5be641c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000001614546471be62a2ec700000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c36e87f800941471689f8055c5ac2cced4737404a0f89fdbc07c4cde700fecbcab118582b053a4926996ff0192cd8f13940d007c7d7b68997b0defae2548a509f71b5e462794eb820ec5510ef34004266eca568cc40311636e9393caae8fa1904dc26e20d56196c53b703e173a0068f43066d1c164fe260182f5e023966d41958d0c1cb4842c6bf1d9b4e6c8c9b2c633e36627b76e3c0b1233b07eee540c4aa2df57796bd30072fae721190bd53b90bbe67eefe0398d7dcadaa144a16f5e4444d5be641c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfc1fcbe15f24930945bc78c5fe5f2c1dc67b133000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfc1fcbe15f24930945bc78c5fe5f2c1dc67b133000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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

This Safe runs any transaction that three of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 6,517 ETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5#readProxyContract) needs three of its eight owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x149b41b1e4c00b5f9aa34b14fd9f84cfd2f014e5: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 6,516.69 ETH + 1 priced token = $9,990,835
- No module and no guard at the block, so no other key set moves the money.
- What it holds, by our price list: ETH worth $9,990,835.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. No owner paid in. Other accounts left $27.4M, the largest 0xdadb0d80 with $9.9M. Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).

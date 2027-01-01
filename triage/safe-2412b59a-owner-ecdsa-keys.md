---
id: safe-2412b59a-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-8 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x2412b59a797091b6d2d79542425d2ad27152f0c2"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2412b59a797091b6d2d79542425d2ad27152f0c2#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4525797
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
  call: "0x2412b59a797091b6d2d79542425d2ad27152f0c2"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x2412b59a797091b6d2d79542425d2ad27152f0c2"
  fn: "getOwners()(address[])"
  is: ["0x79eae939d0edfa1207923870a888200e89bf49ee", "0x41ee98074b2ab287fdcbdd200df240908b12eec1", "0x825f461436e8baaaeffa577b39346a6fc5f17410", "0x5b4d9b643309d3cb155184d373d9a46f3b7d9999", "0x90a4517ccf230ebd388098751cefa4b011889dcc", "0xc607ac24fc7c0392bd12556e41b3001b2bd1d7fa", "0xc99e4df14938408cf20245eba97f9e47dd6f21ee", "0x948fded68771df5afced8bb87ccd56db77738b74"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x79eae939d0edfa1207923870a888200e89bf49ee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x41ee98074b2ab287fdcbdd200df240908b12eec1"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x825f461436e8baaaeffa577b39346a6fc5f17410"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x5b4d9b643309d3cb155184d373d9a46f3b7d9999"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x90a4517ccf230ebd388098751cefa4b011889dcc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xc607ac24fc7c0392bd12556e41b3001b2bd1d7fa"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xc99e4df14938408cf20245eba97f9e47dd6f21ee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x948fded68771df5afced8bb87ccd56db77738b74"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x2412b59a797091b6d2d79542425d2ad27152f0c2"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x2412b59a797091b6d2d79542425d2ad27152f0c2"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x2412b59a797091b6d2d79542425d2ad27152f0c2"
  fn: "nonce()(uint256)"
  is: 39
  says: "the Safe has run 39 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x2412b59a797091b6d2d79542425d2ad27152f0c2"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x2412b59a797091b6d2d79542425d2ad27152f0c2"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2412b59a797091b6d2d79542425d2ad27152f0c2"]
  is: 3807385899197200000000000
  says: "the Safe holds 3,807,386 DAI"
  for: [what, evidence-3]
- id: taken
  call: "0x2412b59a797091b6d2d79542425d2ad27152f0c2"
  data: "0x6a7612020000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000003263ecd9c8ccf43caa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001047c249670c2f0e8da508a623ed12c904a362ab1e6bcb9d8cb04c805cf7acaa1710fc383d0fe1f5a5243ae697143536240d4ef22431f6cba3a70f6a04162b7c0d91cdaf1dc90ae5699969ff449122adf8b8f20a392632ef6bd11080106ad94f684ac04ebc22fc36be2f3aac56b47c4a2178b3a7e41914faf474cf59f1168fd1ef60a1c66af30df20a20a7fbbfd98cbeddd20394773fa0fee9e379abbfc21df46a6e6ae2c5f2259de2bd95f90b760bbd6abf679e1ae093becc5c256fc8eac5c3229e4231c286ab4097a6d3fecb46b440ee6244dd2e8ea28eb8d6a6f276ea01e745527ff6f5d44cf53c7b02ed4deeaacb5f5f178ec21a58a157b468a162a299ebe336e1fa11c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2412b59a797091b6d2d79542425d2ad27152f0c2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the DAI to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x2412b59a797091b6d2d79542425d2ad27152f0c2"
  data: "0x6a7612020000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000003263ecd9c8ccf43caa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001047c249670c2f0e8da508a623ed12c904a362ab1e6bcb9d8cb04c805cf7acaa1710fc383d0fe1f5a5243ae697143536240d4ef22431f6cba3a70f6a04162b7c0d91cdaf1dc90ae5699969ff449122adf8b8f20a392632ef6bd11080106ad94f684ac04ebc22fc36be2f3aac56b47c4a2178b3a7e41914faf474cf59f1168fd1ef60a1c66af30df20a20a7fbbfd98cbeddd20394773fa0fee9e379abbfc21df46a6e6ae2c5f2259de2bd95f90b760bbd6abf679e1ae093becc5c256fc8eac5c3229e4231c286ab4097a6d3fecb46b440ee6244dd2e8ea28eb8d6a6f276ea01e745527ff6f5d44cf53c7b02ed4deeaacb5f5f178ec21a58a157b468a162a299ebe336e1fa11c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x2412b59a797091b6d2d79542425d2ad27152f0c2"
  data: "0x6a7612020000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000003263ecd9c8ccf43caa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001047c249670c2f0e8da508a623ed12c904a362ab1e6bcb9d8cb04c805cf7acaa1710fc383d0fe1f5a5243ae697143536240d4ef22431f6cba3a70f6a04162b7c0d91cdaf1dc90ae5699969ff449122adf8b8f20a392632ef6bd11080106ad94f684ac04ebc22fc36be2f3aac56b47c4a2178b3a7e41914faf474cf59f1168fd1ef60a1c66af30df20a20a7fbbfd98cbeddd20394773fa0fee9e379abbfc21df46a6e6ae2c5f2259de2bd95f90b760bbd6abf679e1ae093becc5c256fc8eac5c3229e4231c286ab4097a6d3fecb46b440ee6244dd2e8ea28eb8d6a6f276ea01e745527ff6f5d44cf53c7b02ed4deeaacb5f5f178ec21a58a157b468a162a299ebe336e1fa11c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2412b59a797091b6d2d79542425d2ad27152f0c2":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x2412b59a797091b6d2d79542425d2ad27152f0c2"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000079eae939d0edfa1207923870a888200e89bf49ee000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x2412b59a797091b6d2d79542425d2ad27152f0c2"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x2412b59a797091b6d2d79542425d2ad27152f0c2"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000079eae939d0edfa1207923870a888200e89bf49ee000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/6dcdf95fa37584c5c9f15bb88b3db258e4c12fb9/safe-cards/whose/group-4.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that four of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 3,807,386 DAI.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x2412b59a797091b6d2d79542425d2ad27152f0c2#readProxyContract) needs four of its eight owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [DAI](https://etherscan.io/address/0x6b175474e89094c44da98b954eedeac495271d0f?a=0x2412b59a797091b6d2d79542425d2ad27152f0c2) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x2412b59a797091b6d2d79542425d2ad27152f0c2: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 4 priced tokens = $4,525,797, of it $683,438 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: DAI $3.81M, spDAI $683k, stETH $34k.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x05ff6964 ($5.2M), 0xeaeaa6d1 ($3.4M), 0xf30ba13e ($33k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

---
id: safe-a1be0fd4-owner-ecdsa-keys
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
  address: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa1be0fd45f8d9dc4a097738792efc49aa951910b#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2740807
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
  call: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  fn: "getOwners()(address[])"
  is: ["0x419781ffebc83ab57f9bb766d6e8b71291563c27", "0xc12062aaa3b41553d5dd62c9a9760d3952d7038d", "0xed035cce3315f65a0c08fdb67b9f8ea9a326c3f5", "0xae4d41df51d47c359177fc25d06f55c5cd7b94ae", "0xf0e3862f6d3bb7b7ccd1f3e6bdead3fcfffb1879", "0x7b17479e5a570930ec67b42c9d7601b3abb871b6", "0x1196a2f8913b97b2db4e71920e405bc56c343061", "0xd0df46f262771509fcfbfe70f90817e3a7d6e809"]
  says: "the eight owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x419781ffebc83ab57f9bb766d6e8b71291563c27"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xc12062aaa3b41553d5dd62c9a9760d3952d7038d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xed035cce3315f65a0c08fdb67b9f8ea9a326c3f5"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xae4d41df51d47c359177fc25d06f55c5cd7b94ae"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xf0e3862f6d3bb7b7ccd1f3e6bdead3fcfffb1879"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x7b17479e5a570930ec67b42c9d7601b3abb871b6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0x1196a2f8913b97b2db4e71920e405bc56c343061"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xd0df46f262771509fcfbfe70f90817e3a7d6e809"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  fn: "nonce()(uint256)"
  is: 22
  says: "the Safe has run 22 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa1be0fd45f8d9dc4a097738792efc49aa951910b"]
  is: 2366308032381
  says: "the Safe holds 2,366,308 syrupUSDT"
  for: [what, evidence-3]
- id: taken
  call: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  data: "0x6a761202000000000000000000000000356b8d89c1e1239cbbb9de4815c39a1474d5ba7d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000226f2f31f7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010497edf1e184d3c851102885e68cac7c8a38ca90348bd3294b595bc75c2911c58b61aba456730295d23cf4e15393e6c9286949fb3c5fe403719f6e67fd0147b5581b6d182842577a1d25ec582d0078df896f96521a60ab5d90685f8c97785705aee8795f1fa0e1be1cb6027e3975ea7e8eb77437ba38aa284737f2f9ddeef7d1bbf21b9ccb52a0c6753b071503be4b8130eec2ca1ae73e61962b16fb2259f3ee60614e5de776204e4a5a3103615d2516d0b588fba4ace2bba114a40964559aa5a33b9c1c6afd5f1020c19d4d2125da27bb02b08366dafab305491977e4ceebba341313ed2ba5dae52c8175e112e25949eb70733327a7b3d50765b186c2ce5211fc6c50671c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa1be0fd45f8d9dc4a097738792efc49aa951910b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the syrupUSDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  data: "0x6a761202000000000000000000000000356b8d89c1e1239cbbb9de4815c39a1474d5ba7d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000226f2f31f7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010497edf1e184d3c851102885e68cac7c8a38ca90348bd3294b595bc75c2911c58b61aba456730295d23cf4e15393e6c9286949fb3c5fe403719f6e67fd0147b5581b6d182842577a1d25ec582d0078df896f96521a60ab5d90685f8c97785705aee8795f1fa0e1be1cb6027e3975ea7e8eb77437ba38aa284737f2f9ddeef7d1bbf21b9ccb52a0c6753b071503be4b8130eec2ca1ae73e61962b16fb2259f3ee60614e5de776204e4a5a3103615d2516d0b588fba4ace2bba114a40964559aa5a33b9c1c6afd5f1020c19d4d2125da27bb02b08366dafab305491977e4ceebba341313ed2ba5dae52c8175e112e25949eb70733327a7b3d50765b186c2ce5211fc6c50671c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  data: "0x6a761202000000000000000000000000356b8d89c1e1239cbbb9de4815c39a1474d5ba7d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000226f2f31f7d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010497edf1e184d3c851102885e68cac7c8a38ca90348bd3294b595bc75c2911c58b61aba456730295d23cf4e15393e6c9286949fb3c5fe403719f6e67fd0147b5581b6d182842577a1d25ec582d0078df896f96521a60ab5d90685f8c97785705aee8795f1fa0e1be1cb6027e3975ea7e8eb77437ba38aa284737f2f9ddeef7d1bbf21b9ccb52a0c6753b071503be4b8130eec2ca1ae73e61962b16fb2259f3ee60614e5de776204e4a5a3103615d2516d0b588fba4ace2bba114a40964559aa5a33b9c1c6afd5f1020c19d4d2125da27bb02b08366dafab305491977e4ceebba341313ed2ba5dae52c8175e112e25949eb70733327a7b3d50765b186c2ce5211fc6c50671c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa1be0fd45f8d9dc4a097738792efc49aa951910b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000419781ffebc83ab57f9bb766d6e8b71291563c27000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa1be0fd45f8d9dc4a097738792efc49aa951910b"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000419781ffebc83ab57f9bb766d6e8b71291563c27000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/3fc0226291193118c1c37c43da4e5b25d6fa5b66/safe-cards/whose/group-n2.md"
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

This Safe runs any transaction that four of its eight owners sign. All eight owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 2,366,308 syrupUSDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xa1be0fd45f8d9dc4a097738792efc49aa951910b#readProxyContract) needs four of its eight owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [syrupUSDT](https://etherscan.io/address/0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d?a=0xa1be0fd45f8d9dc4a097738792efc49aa951910b) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xa1be0fd45f8d9dc4a097738792efc49aa951910b: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $2,740,807
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: syrupUSDT $2.74M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0xcbb9ed4a, a wallet contract tied to the owners, paid in $2.5M; where that came from isn't read, so it doesn't count as theirs. One former owner counts as owner. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xaa8ba7d4 ($3.5M), 0xcbb9ed4a ($2k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

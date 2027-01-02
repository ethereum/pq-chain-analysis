---
id: safe-1b24eea1-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can mint PIEVERSE without limit"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys give any order, minting too; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  name: "Safe"
  project: pieverse
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1b24eea1585375ab78efa5baaf4111b83bdcae2c#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Replace each ECDSA owner with a post-quantum signer contract (swapOwner), and put a delay before minting."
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
  call: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  fn: "getOwners()(address[])"
  is: ["0x7a37945bf6c4a3a9454c4c808080ba6063304590", "0x48b87b0da8d15b28169728c9b888ae2641c2f1e9", "0x07720cf13045b1def2ab68f5cc2f8534bf433f61"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x7a37945bf6c4a3a9454c4c808080ba6063304590"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x48b87b0da8d15b28169728c9b888ae2641c2f1e9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x07720cf13045b1def2ab68f5cc2f8534bf433f61"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-1-sent
  nonce: "0x7a37945bf6c4a3a9454c4c808080ba6063304590"
  is: 89
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-2-sent
  nonce: "0x48b87b0da8d15b28169728c9b888ae2641c2f1e9"
  is: 6
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: owner-3-sent
  nonce: "0x07720cf13045b1def2ab68f5cc2f8534bf433f61"
  is: 6
  says: "this owner has sent transactions, so its public key is known"
  for: [notes]
- id: version
  call: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  fn: "nonce()(uint256)"
  is: 4
  says: "the Safe has run 4 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"]
  is: 0
  says: "the Safe holds 0.00 ETH"
  for: [notes]
- id: taken
  call: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827fa1598dfbf1ebdb520d0c3295f960178d30b12ed62da8233f2e43eb5bd2b48e6601d518a0d638dc15a2b83d4a575be0c199d000062d666fafd4b0e90c90b36d1b661f5ffd01eefed8da8d2c8cc1f2f94acce8bfc26645ea3122275d37840466db40a639d318aac109141d96ac6ce978414f7c2a340e15e3b6899934ac11c6bb8b1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [notes]
- id: refused
  call: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827fa1598dfbf1ebdb520d0c3295f960178d30b12ed62da8233f2e43eb5bd2b48e6601d518a0d638dc15a2b83d4a575be0c199d000062d666fafd4b0e90c90b36d1b661f5ffd01eefed8da8d2c8cc1f2f94acce8bfc26645ea3122275d37840466db40a639d318aac109141d96ac6ce978414f7c2a340e15e3b6899934ac11c6bb8b1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [notes]
- id: one-short
  call: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000827fa1598dfbf1ebdb520d0c3295f960178d30b12ed62da8233f2e43eb5bd2b48e6601d518a0d638dc15a2b83d4a575be0c199d000062d666fafd4b0e90c90b36d1b661f5ffd01eefed8da8d2c8cc1f2f94acce8bfc26645ea3122275d37840466db40a639d318aac109141d96ac6ce978414f7c2a340e15e3b6899934ac11c6bb8b1b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [notes]
- id: swap-run
  call: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007a37945bf6c4a3a9454c4c808080ba6063304590000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007a37945bf6c4a3a9454c4c808080ba6063304590000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: token-owner
  call: "0x0e63b9c287e32a05e6b9ab8ee8df88a2760225a9"
  fn: "owner()(address)"
  is: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  says: "the Safe owns PIEVERSE"
  for: [what, evidence-2, project, justification, notes]
- id: token-name
  call: "0x0e63b9c287e32a05e6b9ab8ee8df88a2760225a9"
  fn: "name()(string)"
  is: "Pieverse Token"
  says: "the token is Pieverse's"
  for: [what, project]
- id: minter
  call: "0x0e63b9c287e32a05e6b9ab8ee8df88a2760225a9"
  data: "0xfca3b5aa0000000000000000000000009999999999999999999999999999999999999999"
  from: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  is: "0x"
  says: "the Safe can name a new minter"
  for: [what, evidence-3, justification, notes]
- id: minter-stranger
  call: "0x0e63b9c287e32a05e6b9ab8ee8df88a2760225a9"
  data: "0xfca3b5aa0000000000000000000000009999999999999999999999999999999999999999"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: reset
  call: "0x0e63b9c287e32a05e6b9ab8ee8df88a2760225a9"
  data: "0x76e82b780000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1b24eea1585375ab78efa5baaf4111b83bdcae2c"
  is: "0x"
  says: "the Safe can set the counter behind the cap to 0"
  for: [what, evidence-3, notes]
- id: reset-stranger
  call: "0x0e63b9c287e32a05e6b9ab8ee8df88a2760225a9"
  data: "0x76e82b780000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: cap
  source: "0x0e63b9c287e32a05e6b9ab8ee8df88a2760225a9"
  file: "src/PieverseOFT.sol"
  line: 138
  has: "require(_amount <= MAX_SUPPLY - supplyAllChains"
  says: "a mint is checked against the cap minus that counter"
  for: [what, notes]
- id: cap-size
  call: "0x0e63b9c287e32a05e6b9ab8ee8df88a2760225a9"
  fn: "MAX_SUPPLY()(uint256)"
  is: 1000000000000000000000000000
  says: "the cap is one billion"
  for: [what, notes]
- id: supply
  call: "0x0e63b9c287e32a05e6b9ab8ee8df88a2760225a9"
  fn: "totalSupply()(uint256)"
  is: 909238907562179000000000000
  says: "there are 909,238,908 PIEVERSE"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/run.txt"
  says: "the run on a fork: what the forged keys mint, and that one key fewer does nothing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/Ctrl.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: read
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/README.md"
  says: "the supply, its price or why there is none, and the path step by step"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [pieverseoft-0e63b9c2-dvn-mint]
---

## What happens

This Safe owns the token PIEVERSE and obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two can at once name himself a minter. The token caps its supply at one billion, but the same keys can reset the counter behind that cap, and he mints as much as he likes.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x1b24eea1585375ab78efa5baaf4111b83bdcae2c#readProxyContract) needs two of its three owners, none with code. [PIEVERSE](https://etherscan.io/address/0x0e63b9c287e32a05e6b9ab8ee8df88a2760225a9#readContract) names it as its owner.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/0edc5d8519df4f0545be6c000c0485d469494a6f/token-controllers/five/run.txt), two test keys in the owners' places name a minter, reset the counter twice and mint the whole cap each time. With the real owners, or one key fewer, the Safe refuses.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- `value.usd` is $0: the Safe itself holds nothing our tool prices. **The tokens it can mint are not held and not counted.** Holders could lose up to the token's supply, 909,238,908 PIEVERSE. No price is given: the one DefiLlama lists would make that $4.4 billion, and nobody checked how much can be sold at it.
- Only the owner can reset the counter; a stranger is refused (reset-stranger). So the cap protects against a stolen minter's key, but not against the owner's keys.
- No timelock and no second account on the path, and the Safe has no module and no guard.
- PIEVERSE can also be minted by forging LayerZero's verifiers, four keys: pieverseoft-0e63b9c2-dvn-mint. This Safe's two keys are the shorter way.
- All three owners have sent transactions, so their public keys are known. The run sets test keys in their places and changes nothing else.

### History

- 2027-01-02: written from the run on the token it controls (#7194).

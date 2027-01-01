---
id: gnosissafe-ce1ce7c7-pool-admin-keys
format: 2
title: "Three forged keys can lend the cash of Maple's Syrup pools to a thief"
status: confirmed
severity: MEDIUM
justification: "Three forged keys take the pools' cash at once; the owners can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 228735896
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  fn: "getOwners()(address[])"
  is: ["0x48d5db41f6fb04d2ff5fd28a07fa9e4578db3e65", "0x8be3eb3c4f748f0ec660b996ef7e1d44f5d89736", "0x4024b08d3ffef9f7bced48c820e53edbc983307b", "0xf5703815842e06ce68940fa64eaa5bf36817d827", "0x83bf7dfe279902aa28f9d31114c58faa40b5d365"]
  says: "the five owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x48d5db41f6fb04d2ff5fd28a07fa9e4578db3e65"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x8be3eb3c4f748f0ec660b996ef7e1d44f5d89736"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x4024b08d3ffef9f7bced48c820e53edbc983307b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xf5703815842e06ce68940fa64eaa5bf36817d827"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x83bf7dfe279902aa28f9d31114c58faa40b5d365"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2-live
  nonce: "0x8be3eb3c4f748f0ec660b996ef7e1d44f5d89736"
  min: 15
  says: "this key has sent 15 transactions, so it is live"
  for: [action, notes]
- id: owner-3-live
  nonce: "0x4024b08d3ffef9f7bced48c820e53edbc983307b"
  min: 49
  says: "this key has sent 49 transactions, so it is live"
  for: [action, notes]
- id: owner-4-live
  nonce: "0xf5703815842e06ce68940fa64eaa5bf36817d827"
  min: 47
  says: "this key has sent 47 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  fn: "nonce()(uint256)"
  is: 212
  says: "the Safe has run 212 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: admin
  call: "0x804a6f5f667170f545bf14e5ddb48c70b788390c"
  fn: "operationalAdmin()(address)"
  is: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  says: "Maple's settings name this Safe as operational admin"
  for: [what, evidence-2, justification]
- id: may-borrow
  source: "0xafaaa45bc170384f07188d04c6412fa3716826a8"
  file: "modules/globals/contracts/MapleGlobals.sol"
  line: 250
  has: "function setValidBorrower(address borrower_, bool isValid_) external override onlyGovernorOrOperationalAdmin {"
  says: "the operational admin names who may borrow"
  for: [what, evidence-2, notes]
- id: may-delegate
  source: "0xafaaa45bc170384f07188d04c6412fa3716826a8"
  file: "modules/globals/contracts/MapleGlobals.sol"
  line: 274
  has: "function setValidPoolDelegate(address account_, bool isValid_) external override onlyGovernorOrOperationalAdmin {"
  says: "and who may run a pool"
  for: [what, evidence-2, notes]
- id: globals-code
  storage: "0x804a6f5f667170f545bf14e5ddb48c70b788390c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000afaaa45bc170384f07188d04c6412fa3716826a8"
  says: "the settings run this code"
  for: [evidence-2, notes]
- id: pool-1
  call: "0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b"
  fn: "name()(string)"
  is: "Syrup USDC"
  says: "the pool's own name"
  for: [what]
- id: counts-1
  call: "0x80ac24aa929eaf5013f6436cda2a7ba190f5cc0b"
  fn: "totalAssets()(uint256)"
  is: 641234111475762
  says: "the pool counts 641,234,111 USDC of its depositors' money"
  for: [what, whose, notes]
- id: delegate-1
  call: "0x7ad5ffa5fdf509e30186f4609c2f6269f4b6158f"
  data: "0xd7c0ca48000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  is: "0x"
  says: "the Safe can put another account in charge of the pool, at once"
  for: [what, evidence-2, notes]
- id: delegate-stranger-1
  call: "0x7ad5ffa5fdf509e30186f4609c2f6269f4b6158f"
  data: "0xd7c0ca48000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: pool-2
  call: "0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d"
  fn: "name()(string)"
  is: "Syrup USDT"
  says: "the pool's own name"
  for: [what]
- id: counts-2
  call: "0x356b8d89c1e1239cbbb9de4815c39a1474d5ba7d"
  fn: "totalAssets()(uint256)"
  is: 222989748948336
  says: "the pool counts 222,989,749 USDT of its depositors' money"
  for: [what, whose, notes]
- id: delegate-2
  call: "0x0cda32e08b48bfddbc7ee96b44b09cf286f9e21a"
  data: "0xd7c0ca48000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  is: "0x"
  says: "the Safe can put another account in charge of the pool, at once"
  for: [what, evidence-2, notes]
- id: delegate-stranger-2
  call: "0x0cda32e08b48bfddbc7ee96b44b09cf286f9e21a"
  data: "0xd7c0ca48000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: pool-3
  call: "0x87b65c4aaffa76881f9e96f3e7ed945ddfc3cd7a"
  fn: "name()(string)"
  is: "syrupUSDG"
  says: "the pool's own name"
  for: [what]
- id: counts-3
  call: "0x87b65c4aaffa76881f9e96f3e7ed945ddfc3cd7a"
  fn: "totalAssets()(uint256)"
  is: 348986992641874
  says: "the pool counts 348,986,993 USDG of its depositors' money"
  for: [what, whose, notes]
- id: delegate-3
  call: "0x6c48cd22086f3db3f23e7ceedd5c429d93ff3327"
  data: "0xd7c0ca48000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  is: "0x"
  says: "the Safe can put another account in charge of the pool, at once"
  for: [what, evidence-2, notes]
- id: delegate-stranger-3
  call: "0x6c48cd22086f3db3f23e7ceedd5c429d93ff3327"
  data: "0xd7c0ca48000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: taken-over
  call: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  data: "0x6a761202000000000000000000000000804a6f5f667170f545bf14e5ddb48c70b788390c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004427b43763000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c380277267203826e3ae698eb8ea3dee66ce6eab90869506ee310713388a7d6975415697b4ab62b1b3995c101772b11a37415560a813b773d522c17f84cff46b871c25c82755c8fd4477061a69398c9cdaeedfbac7f84d879459fd58a9100de397932f4e06835ac522aff82f0938880a8b6edd0c90d1f66ec4ee5e074faf6df7636e1cd5d585a867c3763088c86677aae881e94df8aaab1ae9a9b186bb81f67d6429470297dfb4ca8422eff634d69ea458599230327b4af0e074217eafac27aadc4b6c1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys as owners, it names a stranger a valid borrower"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  data: "0x6a761202000000000000000000000000804a6f5f667170f545bf14e5ddb48c70b788390c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004427b43763000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c380277267203826e3ae698eb8ea3dee66ce6eab90869506ee310713388a7d6975415697b4ab62b1b3995c101772b11a37415560a813b773d522c17f84cff46b871c25c82755c8fd4477061a69398c9cdaeedfbac7f84d879459fd58a9100de397932f4e06835ac522aff82f0938880a8b6edd0c90d1f66ec4ee5e074faf6df7636e1cd5d585a867c3763088c86677aae881e94df8aaab1ae9a9b186bb81f67d6429470297dfb4ca8422eff634d69ea458599230327b4af0e074217eafac27aadc4b6c1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  data: "0x6a761202000000000000000000000000804a6f5f667170f545bf14e5ddb48c70b788390c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004427b43763000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c380277267203826e3ae698eb8ea3dee66ce6eab90869506ee310713388a7d6975415697b4ab62b1b3995c101772b11a37415560a813b773d522c17f84cff46b871c25c82755c8fd4477061a69398c9cdaeedfbac7f84d879459fd58a9100de397932f4e06835ac522aff82f0938880a8b6edd0c90d1f66ec4ee5e074faf6df7636e1cd5d585a867c3763088c86677aae881e94df8aaab1ae9a9b186bb81f67d6429470297dfb4ca8422eff634d69ea458599230327b4af0e074217eafac27aadc4b6c1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/188e4798b42a0511a9a26137e4d0af38ecfc4867/vault-owners/run-maple.txt"
  says: "the run on a fork: three test keys, and what leaves the vaults"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/188e4798b42a0511a9a26137e4d0af38ecfc4867/vault-owners/Maple.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000048d5db41f6fb04d2ff5fd28a07fa9e4578db3e65000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000048d5db41f6fb04d2ff5fd28a07fa9e4578db3e65000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: owner-1-live
  nonce: "0x48d5db41f6fb04d2ff5fd28a07fa9e4578db3e65"
  is: 0
  says: "this key has sent 0 transactions: its public key shows only in signatures it gave"
  for: [notes]
- id: owner-5-live
  nonce: "0x83bf7dfe279902aa28f9d31114c58faa40b5d365"
  is: 0
  says: "this key has sent 0 transactions: its public key shows only in signatures it gave"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-5 plain-key Safe, no module or guard, is Maple's operational admin (setPoolDelegate runs at once, strangers refused); taken run and swap-run ok; MEDIUM fits; $229M rests on the run."
  claims: "4d633b1a4014e6279843bfde9958156c04709b76e354fdc17ab09519151275be"
- who: "skylenet:T-01a2caaa-7b99-7105-8783-3714cd41a767, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran: the 3-of-5 plain-key Safe is operational admin, can set borrowers and pool delegates at once, and the run shows three test keys take 71.0M USDC, 63.6M USDT and 94.2M USDG."
  claims: "89e4ef6ec3431dead5e3fbbf13fba6eaf95b5163315a3d039850529e39262f7c"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Diff vs main is one narrowed notes sentence and a History line; 'those three are enough' rests on threshold 3 and three live-key checks; action selector matches the d9db270c checks; MEDIUM stands."
  claims: "d2ab6432c9089b3b95275124717b59b8d2f191d43121a6c4d7ca1ae349dc9839"
related: []
---

## What happens

This Safe decides who may borrow from Maple's pools Syrup USDC, Syrup USDT and syrupUSDG, and who runs them. It obeys three of its five ECDSA keys. A quantum attacker who derives them lends itself the pools' free cash without collateral, about $229 million, with no wait.

## Evidence

- [This Safe](https://etherscan.io/address/0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8#readProxyContract) needs three of its five owners, all ECDSA keys.
- [Maple's settings](https://etherscan.io/address/0x804a6f5f667170f545bf14e5ddb48c70b788390c#readProxyContract) name this Safe as operational admin, which can name new borrowers and pool delegates.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/188e4798b42a0511a9a26137e4d0af38ecfc4867/vault-owners/run-maple.txt), three test keys take 71.0 million USDC, 63.6 million USDT and 94.2 million USDG at once.

## Reviewer notes

### Mechanism

The forged owners name their own accounts a valid borrower and the delegate of each pool. As delegate they ask the pool's Aave strategy for its money back, and the Safe itself pays that out. The borrower account opens a loan without collateral for all the cash in the pool, and the delegate funds it.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the run took, each token at $1. The three pools count $1.21 billion. The rest is lent out, or sits with strategies that had almost nothing to pay out at the block. As loans are repaid, that cash could be taken too; the run doesn't try.
- No wait: every step ran in the same block. The upgrade path through Maple's governor waits three days and isn't used.
- The pool delegates in office are plain keys. Alone, a forged delegate can lend only to a borrower Maple already accepts.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. Three of the five owner keys have sent transactions of their own. Those three are enough. No signature of owners 1 and 5 was found in the Safe's last 1,000 transactions.

### History

- 2026-12-30: found by reading who owns the vaults of other systems (#209).
- 2026-12-31: the transaction counts of the two other owners checked (#6803).
- 2026-12-31: the sentence on two unseen keys narrowed (#6815)

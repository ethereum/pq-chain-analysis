---
id: safe-345023d9-morpho-vault-owner-keys
format: 2
title: "Two forged keys can lend away the deposits of two Morpho vaults"
status: confirmed
severity: MEDIUM
justification: "Two forged keys take over the vaults and, days later, the cash in them; the owners can swap to post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x345023d92f3051bb2b68df79dff760eccfee80ed"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x345023d92f3051bb2b68df79dff760eccfee80ed#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: 
  admin:
value:
  usd: 14076406
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0x345023d92f3051bb2b68df79dff760eccfee80ed"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x345023d92f3051bb2b68df79dff760eccfee80ed"
  fn: "getOwners()(address[])"
  is: ["0x182f395622eb1c9152faa76085d8e7f2392b579f", "0x742e6d7c9014f8d9b10db378d78212be4b8cf7c6", "0x1b19d2ee4dd83f5bca745d466cea9897226e3d87"]
  says: "the three owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x182f395622eb1c9152faa76085d8e7f2392b579f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x742e6d7c9014f8d9b10db378d78212be4b8cf7c6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x1b19d2ee4dd83f5bca745d466cea9897226e3d87"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-1-live
  nonce: "0x182f395622eb1c9152faa76085d8e7f2392b579f"
  min: 230
  says: "this key has sent 230 transactions, so it is live"
  for: [action, notes]
- id: nonce
  call: "0x345023d92f3051bb2b68df79dff760eccfee80ed"
  fn: "nonce()(uint256)"
  is: 29
  says: "the Safe has run 29 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x345023d92f3051bb2b68df79dff760eccfee80ed"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: no-modules
  call: "0x345023d92f3051bb2b68df79dff760eccfee80ed"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled on the Safe"
  for: [notes]
- id: no-guard
  storage: "0x345023d92f3051bb2b68df79dff760eccfee80ed"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: vault-1
  call: "0x974c8fbf4fd795f66b85b73ebc988a51f1a040a9"
  fn: "owner()(address)"
  is: "0x345023d92f3051bb2b68df79dff760eccfee80ed"
  says: "this Safe owns the vault 'Hakutora USDC'"
  for: [what, evidence-2, justification]
- id: vault-1-holds
  call: "0x974c8fbf4fd795f66b85b73ebc988a51f1a040a9"
  fn: "totalAssets()(uint256)"
  is: 9197107010146
  says: "0x974c8fbf counts deposits of 9,197,107 USDC"
  for: [what, notes]
- id: vault-1-wait
  call: "0x974c8fbf4fd795f66b85b73ebc988a51f1a040a9"
  fn: "timelock()(uint256)"
  is: 259200
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-1-guardian
  call: "0x974c8fbf4fd795f66b85b73ebc988a51f1a040a9"
  fn: "guardian()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the vault has no guardian"
  for: [notes]
- id: vault-2
  call: "0xa71d08a159258553a5ac190d60fa919425ff02ea"
  fn: "owner()(address)"
  is: "0x345023d92f3051bb2b68df79dff760eccfee80ed"
  says: "this Safe owns the vault 'Hakutora USDT'"
  for: [what, evidence-2, justification]
- id: vault-2-holds
  call: "0xa71d08a159258553a5ac190d60fa919425ff02ea"
  fn: "totalAssets()(uint256)"
  is: 4875366593260
  says: "0xa71d08a1 counts deposits of 4,875,366 USDT"
  for: [what, notes]
- id: vault-2-wait
  call: "0xa71d08a159258553a5ac190d60fa919425ff02ea"
  fn: "timelock()(uint256)"
  is: 259200
  says: "the seconds a new cap for a market waits there"
  for: [what, notes]
- id: vault-2-guardian
  call: "0xa71d08a159258553a5ac190d60fa919425ff02ea"
  fn: "guardian()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the vault has no guardian"
  for: [notes]
- id: set-curator
  source: "0x974c8fbf4fd795f66b85b73ebc988a51f1a040a9"
  file: src/MetaMorphoV1_1.sol
  lines: [216, 216]
  has: "function setCurator(address newCurator) external onlyOwner {"
  says: "the owner alone names the curator, at once"
  for: [what, evidence-2, notes]
- id: set-allocator
  source: "0x974c8fbf4fd795f66b85b73ebc988a51f1a040a9"
  file: src/MetaMorphoV1_1.sol
  lines: [225, 225]
  has: "function setIsAllocator(address newAllocator, bool newIsAllocator) external onlyOwner {"
  says: "the owner alone names who moves the money between markets, at once"
  for: [what, evidence-2, notes]
- id: submit-cap
  source: "0x974c8fbf4fd795f66b85b73ebc988a51f1a040a9"
  file: src/MetaMorphoV1_1.sol
  lines: [303, 303]
  has: "uint256 newSupplyCap) external onlyCuratorRole {"
  says: "the curator orders a cap for any market of the same token"
  for: [what, notes]
- id: accept-cap
  source: "0x974c8fbf4fd795f66b85b73ebc988a51f1a040a9"
  file: src/MetaMorphoV1_1.sol
  lines: [497, 499]
  has: "afterTimelock("
  says: "the cap counts once the wait is over"
  for: [what, notes]
- id: cancel-rule
  source: "0x974c8fbf4fd795f66b85b73ebc988a51f1a040a9"
  file: src/MetaMorphoV1_1.sol
  lines: [461, 461]
  has: "external onlyCuratorOrGuardianRole {"
  says: "the guardian, the curator and the owner can cancel a waiting cap"
  for: [notes]
- id: move
  source: "0x974c8fbf4fd795f66b85b73ebc988a51f1a040a9"
  file: src/MetaMorphoV1_1.sol
  lines: [396, 396]
  has: "external onlyAllocatorRole {"
  says: "who the owner named allocator moves the deposits between markets"
  for: [what, notes]
- id: deposits
  source: "0x974c8fbf4fd795f66b85b73ebc988a51f1a040a9"
  file: src/MetaMorphoV1_1.sol
  lines: [564, 564]
  has: "function deposit(uint256 assets, address receiver) public override returns (uint256 shares) {"
  says: "anyone may deposit and gets shares for it, so the money is the depositors'"
  for: [whose, what]
- id: taken-over
  call: "0x345023d92f3051bb2b68df79dff760eccfee80ed"
  data: "0x6a761202000000000000000000000000974c8fbf4fd795f66b85b73ebc988a51f1a040a90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000024e90956cf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082816e153f372de021d4acb7b7760e6e5f28ed866e21f13303dddce7f13071a0e3721c91b0d133d2846ab8a1785c1defc6162218b0fce3432986a6ca52e1b206d21be1ba9ec327cbba1807bf538a7efd23b705b57b2589b6eaf6702d0f88d3987bfa21ce2c7220e892dcc3713319b707bc287a218a8b66ce1d0a15b9a87d7a0ae4d11c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x345023d92f3051bb2b68df79dff760eccfee80ed":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys as owners, their signatures make a stranger the curator of 0x974c8fbf"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x345023d92f3051bb2b68df79dff760eccfee80ed"
  data: "0x6a761202000000000000000000000000974c8fbf4fd795f66b85b73ebc988a51f1a040a90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000024e90956cf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082816e153f372de021d4acb7b7760e6e5f28ed866e21f13303dddce7f13071a0e3721c91b0d133d2846ab8a1785c1defc6162218b0fce3432986a6ca52e1b206d21be1ba9ec327cbba1807bf538a7efd23b705b57b2589b6eaf6702d0f88d3987bfa21ce2c7220e892dcc3713319b707bc287a218a8b66ce1d0a15b9a87d7a0ae4d11c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same order is refused"
  for: [notes]
- id: one-short
  call: "0x345023d92f3051bb2b68df79dff760eccfee80ed"
  data: "0x6a761202000000000000000000000000974c8fbf4fd795f66b85b73ebc988a51f1a040a90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000024e90956cf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082816e153f372de021d4acb7b7760e6e5f28ed866e21f13303dddce7f13071a0e3721c91b0d133d2846ab8a1785c1defc6162218b0fce3432986a6ca52e1b206d21be1ba9ec327cbba1807bf538a7efd23b705b57b2589b6eaf6702d0f88d3987bfa21ce2c7220e892dcc3713319b707bc287a218a8b66ce1d0a15b9a87d7a0ae4d11c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x345023d92f3051bb2b68df79dff760eccfee80ed":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/883faad4f915c08b971582ab29ea7be8fd615b24/morpho-vault-owners/run-v1-345023d9.txt"
  says: "the run on a fork: two test keys, the wait, and what the fake market lends out"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/883faad4f915c08b971582ab29ea7be8fd615b24/morpho-vault-owners/OwnersV1.t.sol"
  says: "the test that made it"
  for: [notes]
- id: swap-run
  call: "0x345023d92f3051bb2b68df79dff760eccfee80ed"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000182f395622eb1c9152faa76085d8e7f2392b579f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x345023d92f3051bb2b68df79dff760eccfee80ed"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x345023d92f3051bb2b68df79dff760eccfee80ed"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000182f395622eb1c9152faa76085d8e7f2392b579f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c8e7-1289-74e3-bb66-55157c0c84dd, DeepSeek"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 Safe, plain ECDSA owners; two test keys make a stranger curator, refused with real owners; two vaults, 3-day waits and no guardian read; run totals $14.1M; users/escrow fit."
  claims: "75b718d999b45b2bc396c6aa35a5a035458f7896ffe83bd81f5750ff26b9ba79"
related: []
---

## What happens

This Safe owns two Morpho vaults such as 'Hakutora USDC', with $14.1 million of deposits. It obeys two of its three ECDSA keys. A quantum attacker who derives them names itself curator, waits three days and lends their money to a market of its own.

## Evidence

- [This Safe](https://etherscan.io/address/0x345023d92f3051bb2b68df79dff760eccfee80ed#readProxyContract) needs two of its three owners, all ECDSA keys.
- [The vault's code](https://etherscan.io/address/0x974c8fbf4fd795f66b85b73ebc988a51f1a040a9#code) lets the owner alone name its curator and who moves the money, at once.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/883faad4f915c08b971582ab29ea7be8fd615b24/morpho-vault-owners/run-v1-345023d9.txt), two test keys take $14.1 million from the two vaults after three days.

## Reviewer notes

### Mechanism

The forged owners name their own account curator and allocator. It opens a Morpho market with a worthless token as collateral and its own price, and orders a cap for it. After the wait it moves there what the vault's real markets can pay back, and borrows it all.

Rating: the owners can swap to post-quantum signer contracts in place. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x345023d92f3051bb2b68df79dff760eccfee80ed: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the run took, with stablecoins at $1. The vaults' deposits were $14.1 million.
- Two amounts: $14.1 million is deposited, $14.1 million is what the run took. The difference is out on loan in real markets; only what those markets hold unborrowed can move at once.
- Nobody reacts in the run. Depositors can withdraw during the wait, which takes the same cash first. A forger who keeps the vaults could take the rest as loans are paid back, which was not run.
- Who could stop a change during the wait: nobody but the curator and the owner: the vaults have no guardian. The forged owners replace the curator in their first step. So only depositors can still react, by leaving.
- Nothing stands between the owners and the fix: no module, no guard, no owner that is a contract, and swap-run shows the swap. One of the owners' keys has sent transactions of its own; the others are presumed live.
- Today's curators were not read; they are a separate way in.

### History

- 2026-12-30: found by reading who owns the largest Morpho vaults (#209).

---
id: safe-52e5f675-owner-ecdsa-keys
format: 2
title: "Four forged owner keys can empty this 4-of-9 Safe"
status: candidate
severity: MEDIUM
justification: "Four forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x52e5f67596bcc95fc4d7fc4282575b9b7585541a#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3971733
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
  call: "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a"
  fn: "getOwners()(address[])"
  is: ["0x8081dd415bcc4adcc93198fb3521801b5e7bb941", "0xd8a9194f5a0db194aada5304d4bda37fdaecb49d", "0xe1b9c13173051005ae437d8687e8ce7d0f680598", "0x54cb72a3865d20e5b37ae2413a3ba3d9060ba322", "0x4937e6707827f225df2271917840a1d75c1a6fe2", "0x70a7637cadb66df750c28b6476883f01abf8d443", "0xd3206e0ec96af6def8827c453ad0a68490566f21", "0x5e5753ced928b55f56bd1155bfb44f8537a8e0f4", "0x2d45e55cf10f8264be966973bb038bbff1602f05"]
  says: "the nine owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x8081dd415bcc4adcc93198fb3521801b5e7bb941"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xd8a9194f5a0db194aada5304d4bda37fdaecb49d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xe1b9c13173051005ae437d8687e8ce7d0f680598"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x54cb72a3865d20e5b37ae2413a3ba3d9060ba322"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x4937e6707827f225df2271917840a1d75c1a6fe2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x70a7637cadb66df750c28b6476883f01abf8d443"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xd3206e0ec96af6def8827c453ad0a68490566f21"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0x5e5753ced928b55f56bd1155bfb44f8537a8e0f4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x2d45e55cf10f8264be966973bb038bbff1602f05"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a"
  fn: "nonce()(uint256)"
  is: 26
  says: "the Safe has run 26 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x52e5f67596bcc95fc4d7fc4282575b9b7585541a"]
  is: 3975668723495
  says: "the Safe holds 3,975,669 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000039da8526f2700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010478667015e94c970ef666d5bbd4fcdf19ca3445b6383027fc2f090ee6ea5e0b764370cfd2311558ca95e138431f87287fac62164eedb2528cdfbc97be84a60e8a1cc1fa741d8ec022f25986e703bfc8fe21e0917a4736e40d358ae8f327334f8acf309ea297c5c59aa836e79c51b9e2ec204192d12e8bbee583b588f784087b314a1b65bd529b3c0a066150cea0f75c700358c14b51b586c7b57db4cc3a1bb2108db778993c8fdd77ec549fc9f5336060af132c61f66bc138f2002a2c44b953dc62ca1c65f959e0fab0d136bc137a4e7eba07882258638b9a8b6af587f9235336c9a54e709d87339d87abdff6968e086fda0e1a78ec3c177cc9b3a6bb66d5cedf5e68591c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000039da8526f2700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010478667015e94c970ef666d5bbd4fcdf19ca3445b6383027fc2f090ee6ea5e0b764370cfd2311558ca95e138431f87287fac62164eedb2528cdfbc97be84a60e8a1cc1fa741d8ec022f25986e703bfc8fe21e0917a4736e40d358ae8f327334f8acf309ea297c5c59aa836e79c51b9e2ec204192d12e8bbee583b588f784087b314a1b65bd529b3c0a066150cea0f75c700358c14b51b586c7b57db4cc3a1bb2108db778993c8fdd77ec549fc9f5336060af132c61f66bc138f2002a2c44b953dc62ca1c65f959e0fab0d136bc137a4e7eba07882258638b9a8b6af587f9235336c9a54e709d87339d87abdff6968e086fda0e1a78ec3c177cc9b3a6bb66d5cedf5e68591c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000039da8526f2700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010478667015e94c970ef666d5bbd4fcdf19ca3445b6383027fc2f090ee6ea5e0b764370cfd2311558ca95e138431f87287fac62164eedb2528cdfbc97be84a60e8a1cc1fa741d8ec022f25986e703bfc8fe21e0917a4736e40d358ae8f327334f8acf309ea297c5c59aa836e79c51b9e2ec204192d12e8bbee583b588f784087b314a1b65bd529b3c0a066150cea0f75c700358c14b51b586c7b57db4cc3a1bb2108db778993c8fdd77ec549fc9f5336060af132c61f66bc138f2002a2c44b953dc62ca1c65f959e0fab0d136bc137a4e7eba07882258638b9a8b6af587f9235336c9a54e709d87339d87abdff6968e086fda0e1a78ec3c177cc9b3a6bb66d5cedf5e68591c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008081dd415bcc4adcc93198fb3521801b5e7bb941000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x52e5f67596bcc95fc4d7fc4282575b9b7585541a"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008081dd415bcc4adcc93198fb3521801b5e7bb941000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: shared-1
  call: "0x78893f31a23999a4b3cc9d1cc2bea088fca63653"
  fn: "getOwners()(address[])"
  is: ["0x8081dd415bcc4adcc93198fb3521801b5e7bb941", "0xd8a9194f5a0db194aada5304d4bda37fdaecb49d", "0xe1b9c13173051005ae437d8687e8ce7d0f680598", "0x54cb72a3865d20e5b37ae2413a3ba3d9060ba322", "0x4937e6707827f225df2271917840a1d75c1a6fe2", "0x70a7637cadb66df750c28b6476883f01abf8d443", "0xd3206e0ec96af6def8827c453ad0a68490566f21", "0x5e5753ced928b55f56bd1155bfb44f8537a8e0f4", "0x2d45e55cf10f8264be966973bb038bbff1602f05"]
  says: "Safe 0x78893f31 has nine of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x78893f31a23999a4b3cc9d1cc2bea088fca63653"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "and needs four signatures"
  for: [what, notes]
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

This Safe runs any transaction that four of its nine owners sign. All nine owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 3,975,669 USDT. Four of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x52e5f67596bcc95fc4d7fc4282575b9b7585541a#readProxyContract) needs four of its nine owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x52e5f67596bcc95fc4d7fc4282575b9b7585541a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x52e5f67596bcc95fc4d7fc4282575b9b7585541a: verified, name SafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 1 priced token = $3,971,733
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDT $3.97M.
- Shared keys: one forgery of four keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x78893f31, $3.1M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x78893f31, a wallet contract tied to the owners, paid in $2.8M; where that came from isn't read, so it doesn't count as theirs. Nine former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x0010ca20 ($23.4M), 0x78893f31 ($2.8M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

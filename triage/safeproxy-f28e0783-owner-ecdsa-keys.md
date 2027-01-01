---
id: safeproxy-f28e0783-owner-ecdsa-keys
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
  address: "0xf28e0783457aa341fe5b5d704e32050450908367"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf28e0783457aa341fe5b5d704e32050450908367#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 8841401
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes32,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 147
  has: checkSignatures(msg.sender, txHash, signatures);
  says: execTransaction checks the owners' signatures over the transaction hash
  for: [what, justification]
- id: exec-call
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 180
  has: success = execute(to, value, data, operation,
  says: then it executes whatever call or delegatecall the owners signed
  for: [what, justification]
- id: ecdsa
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 336
  has: currentOwner = ecrecover(dataHash, uint8(v), r, s);
  says: an owner's signature is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: ethsign
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 332
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: an eth_sign signature is recovered with ECDSA too
  for: [evidence-1, notes]
- id: isowner
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 338
  has: owners[currentOwner] == address(0)
  says: each recovered or named address must be an owner
  for: [what, evidence-1, justification]
- id: approve
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 328
  has: if (executor != currentOwner && approvedHashes[currentOwner][dataHash] == 0)
  says: an owner also counts if it sends the transaction or approved the hash on-chain
  for: [notes]
- id: erc1271
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/Safe.sol
  line: 270
  has: ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes32,bytes) with the full signature
  for: [action, justification, notes]
- id: magic
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 7
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x1626ba7e;
  says: the answer it wants is the final ERC-1271 magic value
  for: [action, notes]
- id: magic-code
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 631626ba7e
  says: the singleton's code holds the final ERC-1271 selector
  for: [action, notes]
- id: legacy-absent
  bytecode: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  has: 20c13b0b
  absent: true
  says: the singleton's code does not hold the legacy isValidSignature(bytes,bytes) value
  for: [action, notes]
- id: swap
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  lines:
  - 90
  - 102
  has: owners[newOwner] = owners[oldOwner]; owners[prevOwner] = newOwner; owners[oldOwner] = address(0);
  says: swapOwner puts a new owner in place of an old one
  for: [action, justification]
- id: swap-auth
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/base/OwnerManager.sol
  line: 90
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public override authorized
  says: swapOwner is authorized only
  for: [action]
- id: self
  source: '0xff51a5898e281db6dfc7855790607438df2ca44b'
  file: contracts/common/SelfAuthorized.sol
  line: 12
  has: if (msg.sender != address(this)) revertWithError("GS031");
  says: authorized functions run only when the Safe calls itself, that is through an owner-approved transaction
  for: [action, justification]
- id: threshold
  call: "0xf28e0783457aa341fe5b5d704e32050450908367"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf28e0783457aa341fe5b5d704e32050450908367"
  fn: "getOwners()(address[])"
  is: ["0xc21192c255b2e893fa9fcc1af552036e0feb2831", "0xabea7f963f92dd7744819959710edbfc6e3b323c", "0x06cd021c7d614baf542e52dc8b9728100cba92c7", "0xfab7b3b69556b07e7e0fa9eb1e35af02e6143394", "0xcc23dc9793f4cd5cd841ebd0ee94eef8b93648e3", "0x1ddf7dd60bb719e36ed6acb58cea4068f4b81fff", "0xa943a1a0bd1715e34c1e4d8f9caea50d8cb54678", "0xa724f8ed9a14d56edba1fc7864866ffa875b171e", "0x387feb8eb58d737be2651314df7a005ff7b26428"]
  says: "the nine owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xc21192c255b2e893fa9fcc1af552036e0feb2831"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xabea7f963f92dd7744819959710edbfc6e3b323c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x06cd021c7d614baf542e52dc8b9728100cba92c7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xfab7b3b69556b07e7e0fa9eb1e35af02e6143394"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xcc23dc9793f4cd5cd841ebd0ee94eef8b93648e3"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x1ddf7dd60bb719e36ed6acb58cea4068f4b81fff"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-7
  code: "0xa943a1a0bd1715e34c1e4d8f9caea50d8cb54678"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-8
  code: "0xa724f8ed9a14d56edba1fc7864866ffa875b171e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-9
  code: "0x387feb8eb58d737be2651314df7a005ff7b26428"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf28e0783457aa341fe5b5d704e32050450908367"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0xf28e0783457aa341fe5b5d704e32050450908367"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf28e0783457aa341fe5b5d704e32050450908367"
  fn: "nonce()(uint256)"
  is: 4
  says: "the Safe has run 4 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf28e0783457aa341fe5b5d704e32050450908367"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf28e0783457aa341fe5b5d704e32050450908367"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf28e0783457aa341fe5b5d704e32050450908367"]
  is: 8850163000149
  says: "the Safe holds 8,850,163 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0xf28e0783457aa341fe5b5d704e32050450908367"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000080c96d26355000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104fef121015cbc0cda49785b56e74f7be2965205cd3833a244ae64ebf81fe797bc2e585910c407d2a5406d7188b8c14b6cf4fd4200f355d84808f4614dadd0a3951b6ba3487c5274231fb929aae6cf352e79be56218c5abc2860c4f4ff6c39046d46451151ce53f153ef140bb7e9818502d2d32b46c55d25f5d91f1de51b0ebe5fba1c6193f30f092870e3b8500b62ed81bd829c1869703ef03b82f5ed6efe2d78afa0388ead4daf2f36af82fa12fc0321498e923ccdb416e5d469fe608de2128d97131c8b901033260ca3dfe84b0cde3776d55f53b93f0993ca561fe310ad62089c6ff46f74c6ef905a24169e00b37b330f1b007aec53ae3fdaaccd15e10560c040faa41b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf28e0783457aa341fe5b5d704e32050450908367":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3dcd3d8d235c2798021d4b970a213f5ca99bb58d6f6db310de2f6515454131c7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf28e0783457aa341fe5b5d704e32050450908367"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000080c96d26355000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104fef121015cbc0cda49785b56e74f7be2965205cd3833a244ae64ebf81fe797bc2e585910c407d2a5406d7188b8c14b6cf4fd4200f355d84808f4614dadd0a3951b6ba3487c5274231fb929aae6cf352e79be56218c5abc2860c4f4ff6c39046d46451151ce53f153ef140bb7e9818502d2d32b46c55d25f5d91f1de51b0ebe5fba1c6193f30f092870e3b8500b62ed81bd829c1869703ef03b82f5ed6efe2d78afa0388ead4daf2f36af82fa12fc0321498e923ccdb416e5d469fe608de2128d97131c8b901033260ca3dfe84b0cde3776d55f53b93f0993ca561fe310ad62089c6ff46f74c6ef905a24169e00b37b330f1b007aec53ae3fdaaccd15e10560c040faa41b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xf28e0783457aa341fe5b5d704e32050450908367"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000080c96d26355000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104fef121015cbc0cda49785b56e74f7be2965205cd3833a244ae64ebf81fe797bc2e585910c407d2a5406d7188b8c14b6cf4fd4200f355d84808f4614dadd0a3951b6ba3487c5274231fb929aae6cf352e79be56218c5abc2860c4f4ff6c39046d46451151ce53f153ef140bb7e9818502d2d32b46c55d25f5d91f1de51b0ebe5fba1c6193f30f092870e3b8500b62ed81bd829c1869703ef03b82f5ed6efe2d78afa0388ead4daf2f36af82fa12fc0321498e923ccdb416e5d469fe608de2128d97131c8b901033260ca3dfe84b0cde3776d55f53b93f0993ca561fe310ad62089c6ff46f74c6ef905a24169e00b37b330f1b007aec53ae3fdaaccd15e10560c040faa41b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf28e0783457aa341fe5b5d704e32050450908367":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf28e0783457aa341fe5b5d704e32050450908367"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c21192c255b2e893fa9fcc1af552036e0feb2831000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf28e0783457aa341fe5b5d704e32050450908367"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf28e0783457aa341fe5b5d704e32050450908367"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c21192c255b2e893fa9fcc1af552036e0feb2831000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8fa2a5e2b071744ff2afc1822dc5569e0a049d57/safe-cards/whose/group-46d3-1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that four of its nine owners sign. All nine owners are ECDSA keys. A quantum attacker who derives four of them can take all it holds, above all 8,850,163 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf28e0783457aa341fe5b5d704e32050450908367#readProxyContract) needs four of its nine owners, none with code.
- In a simulation, four test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0xf28e0783457aa341fe5b5d704e32050450908367) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 4 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- Sourcify for 0xf28e0783457aa341fe5b5d704e32050450908367: verified, name SafeProxy
- value at block 26,740,000: 0.00 ETH + 1 priced token = $8,841,401
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: USDT $8.8M; $8.8M in all. `value.usd` counts only ETH and the tokens our tool prices.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. No owner was ever removed. None of what it holds today is the owners' by three ways of counting. It came from other accounts, the most from 0x75648a2f ($10.3M). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the list of 95 Safes without a card.

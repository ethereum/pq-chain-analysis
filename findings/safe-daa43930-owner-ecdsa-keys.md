---
id: safe-daa43930-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xdaa4393013f359fd63a133a3b893d311aba4e471"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdaa4393013f359fd63a133a3b893d311aba4e471#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 6309029
  whose: mixed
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
  call: "0xdaa4393013f359fd63a133a3b893d311aba4e471"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xdaa4393013f359fd63a133a3b893d311aba4e471"
  fn: "getOwners()(address[])"
  is: ["0x02177e3cf0592c6fdde8a6e1e429db3cda4bf7ca", "0x53ce11837e3e4830baa205e43e2aac68ff7764b0", "0x18709e89bd403f470088abdacebe86cc60dda12e", "0x406ea8f3c6464171f3deccf6ba99748d9487cd52", "0xd0388ddedf55c5a0f962ca9405fb088d5303614a", "0x1452cc00d05498d937de975591709855f4c5627c"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x02177e3cf0592c6fdde8a6e1e429db3cda4bf7ca"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x53ce11837e3e4830baa205e43e2aac68ff7764b0"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x18709e89bd403f470088abdacebe86cc60dda12e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x406ea8f3c6464171f3deccf6ba99748d9487cd52"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xd0388ddedf55c5a0f962ca9405fb088d5303614a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0x1452cc00d05498d937de975591709855f4c5627c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xdaa4393013f359fd63a133a3b893d311aba4e471"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xdaa4393013f359fd63a133a3b893d311aba4e471"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xdaa4393013f359fd63a133a3b893d311aba4e471"
  fn: "nonce()(uint256)"
  is: 88
  says: "the Safe has run 88 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xdaa4393013f359fd63a133a3b893d311aba4e471"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xdaa4393013f359fd63a133a3b893d311aba4e471"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdaa4393013f359fd63a133a3b893d311aba4e471"]
  is: 672848700000000000000000000000
  says: "the Safe holds 672,848,700,000 SHIB"
  for: [what, evidence-3]
- id: taken
  call: "0xdaa4393013f359fd63a133a3b893d311aba4e471"
  data: "0x6a76120200000000000000000000000095ad61b0a150d79219dcf64e1e6cc01f0b64c4ce0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000087e17665ab3ce9c130d8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e2fa59de9c950dac62f6525f2ac909a935d3967159a6b967d3db85939cc0de4e26c0f84bc5d0c751cad3c501f3bac3194211aac072081f3d0d65d7fcaf1568731ba2b381a862d5cbdef5527e77baa73460dbbb142c6e1b87fa16b4c7def0747ee46a97be857b4bde7696226ab41d9e38d5efbf1c88fdd01237676b59eb466e91e81b35f2f9f6d1fa2be22f03d1cb09de2f6b3ac81b4973ec48a37413bb9465172cb6440ee9a8d3483a50e7d955fdcaa5cb1ee4be29effd31e4d0c0abdc352c4266991c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdaa4393013f359fd63a133a3b893d311aba4e471":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the SHIB to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xdaa4393013f359fd63a133a3b893d311aba4e471"
  data: "0x6a76120200000000000000000000000095ad61b0a150d79219dcf64e1e6cc01f0b64c4ce0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000087e17665ab3ce9c130d8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e2fa59de9c950dac62f6525f2ac909a935d3967159a6b967d3db85939cc0de4e26c0f84bc5d0c751cad3c501f3bac3194211aac072081f3d0d65d7fcaf1568731ba2b381a862d5cbdef5527e77baa73460dbbb142c6e1b87fa16b4c7def0747ee46a97be857b4bde7696226ab41d9e38d5efbf1c88fdd01237676b59eb466e91e81b35f2f9f6d1fa2be22f03d1cb09de2f6b3ac81b4973ec48a37413bb9465172cb6440ee9a8d3483a50e7d955fdcaa5cb1ee4be29effd31e4d0c0abdc352c4266991c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xdaa4393013f359fd63a133a3b893d311aba4e471"
  data: "0x6a76120200000000000000000000000095ad61b0a150d79219dcf64e1e6cc01f0b64c4ce0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000087e17665ab3ce9c130d8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e2fa59de9c950dac62f6525f2ac909a935d3967159a6b967d3db85939cc0de4e26c0f84bc5d0c751cad3c501f3bac3194211aac072081f3d0d65d7fcaf1568731ba2b381a862d5cbdef5527e77baa73460dbbb142c6e1b87fa16b4c7def0747ee46a97be857b4bde7696226ab41d9e38d5efbf1c88fdd01237676b59eb466e91e81b35f2f9f6d1fa2be22f03d1cb09de2f6b3ac81b4973ec48a37413bb9465172cb6440ee9a8d3483a50e7d955fdcaa5cb1ee4be29effd31e4d0c0abdc352c4266991c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xdaa4393013f359fd63a133a3b893d311aba4e471":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xdaa4393013f359fd63a133a3b893d311aba4e471"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000002177e3cf0592c6fdde8a6e1e429db3cda4bf7ca000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xdaa4393013f359fd63a133a3b893d311aba4e471"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xdaa4393013f359fd63a133a3b893d311aba4e471"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000002177e3cf0592c6fdde8a6e1e429db3cda4bf7ca000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b23a76a41860fed2f4b68c839094b66b62626d36/safe-cards/whose/group-2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
- id: shared-1
  call: "0x4fb312915b779b1339388e14b6d079741ca83128"
  fn: "getOwners()(address[])"
  is: ["0x02177e3cf0592c6fdde8a6e1e429db3cda4bf7ca", "0x53ce11837e3e4830baa205e43e2aac68ff7764b0", "0x18709e89bd403f470088abdacebe86cc60dda12e", "0x406ea8f3c6464171f3deccf6ba99748d9487cd52", "0xd0388ddedf55c5a0f962ca9405fb088d5303614a", "0x1452cc00d05498d937de975591709855f4c5627c"]
  says: "Safe 0x4fb31291 has six of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0x4fb312915b779b1339388e14b6d079741ca83128"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d152-261f-70ac-8eac-9fc1f317e407, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A 3-of-6 Safe of six plain ECDSA owners on 1.4.1; swapOwner works and the singleton asks isValidSignature(bytes,bytes) (0x20c13b0b, not 0x1626ba7e); three test keys empty its 672.85B SHIB; whose mixed 4-6%."
  claims: "ea12fb583f276b268d8b9f7193c9b0f741d5322c23236e0a374d08f604bdb8fe"
related: [gnosissafe-4fb31291-owner-ecdsa-keys]
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 672,848,700,000 SHIB. Three of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xdaa4393013f359fd63a133a3b893d311aba4e471#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [SHIB](https://etherscan.io/address/0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce?a=0xdaa4393013f359fd63a133a3b893d311aba4e471) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xdaa4393013f359fd63a133a3b893d311aba4e471: verified, name GnosisSafeProxy
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 0.00 ETH + 12 priced tokens = $6,309,029
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: SHIB $2.05M, UNI $1.21M, USDe $655k, LINK $630k, USDS $480k, AAVE $480k. `value.usd` doesn't count USDD $752k, MX $635k, ENA $529k, ONDO $359k, CA $343k, AXS $309k, GT $285k.
- Shared keys: one forgery of three keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0x4fb31291 (gnosissafe-4fb31291-owner-ecdsa-keys).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x18709e89 paid in $2.6M; the owners took out nothing. No owner was ever removed. Of what it holds today, 4 to 6% is the owners' by three ways of counting. The rest came from other accounts, the most from 0x4e955265 ($55.8M), 0x9be5b8a7 ($18.5M), 0x176f3dab ($957k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

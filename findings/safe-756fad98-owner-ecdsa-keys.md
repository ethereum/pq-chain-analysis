---
id: safe-756fad98-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can take the money of this 2-of-4 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x756fad980ae390fad34661643c3709b40dc0d342"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x756fad980ae390fad34661643c3709b40dc0d342#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1583893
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
  says: owner changes need a Safe transaction, so two owners approve them
  for: [action, justification]
- id: threshold
  call: "0x756fad980ae390fad34661643c3709b40dc0d342"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x756fad980ae390fad34661643c3709b40dc0d342"
  fn: "getOwners()(address[])"
  is: ["0x26917bfc7c50e26d22e6b6469b1b3fb1944ec164", "0x62729b2830bc02cdc868fbec9992a065f2551104", "0xf57a5c6c586775941dd44dce8817183094107aee", "0xb08e1cd7f4b5d4692becc366076823421ad300b7"]
  says: "the four owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x26917bfc7c50e26d22e6b6469b1b3fb1944ec164"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x62729b2830bc02cdc868fbec9992a065f2551104"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xf57a5c6c586775941dd44dce8817183094107aee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xb08e1cd7f4b5d4692becc366076823421ad300b7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x756fad980ae390fad34661643c3709b40dc0d342"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0x756fad980ae390fad34661643c3709b40dc0d342"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x756fad980ae390fad34661643c3709b40dc0d342"
  fn: "nonce()(uint256)"
  is: 32
  says: "the Safe has run 32 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x756fad980ae390fad34661643c3709b40dc0d342"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x756fad980ae390fad34661643c3709b40dc0d342"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x756fad980ae390fad34661643c3709b40dc0d342"]
  is: 843885507893687839515
  says: "the Safe holds 844 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0x756fad980ae390fad34661643c3709b40dc0d342"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000292c233a7fc10746cb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f51d1f3c7a56e60598a9b2cc7c3d1a5100dea1f1b573afd1e07d7dd9634f216c420213befb84073df2735ce55b527cbe0b5cda3d6e4737f7a6d6e474d11dab041b2afd39a9410732b8a0b31d77bd009181a60568cbecebb8eb349af880633477aa1dbc3cba6056129239ff1533bba15ff83b523f695f1d41b6795003e2cd988fb21c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x756fad980ae390fad34661643c3709b40dc0d342":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send 759 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x756fad980ae390fad34661643c3709b40dc0d342"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000292c233a7fc10746cb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f51d1f3c7a56e60598a9b2cc7c3d1a5100dea1f1b573afd1e07d7dd9634f216c420213befb84073df2735ce55b527cbe0b5cda3d6e4737f7a6d6e474d11dab041b2afd39a9410732b8a0b31d77bd009181a60568cbecebb8eb349af880633477aa1dbc3cba6056129239ff1533bba15ff83b523f695f1d41b6795003e2cd988fb21c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x756fad980ae390fad34661643c3709b40dc0d342"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000292c233a7fc10746cb000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082f51d1f3c7a56e60598a9b2cc7c3d1a5100dea1f1b573afd1e07d7dd9634f216c420213befb84073df2735ce55b527cbe0b5cda3d6e4737f7a6d6e474d11dab041b2afd39a9410732b8a0b31d77bd009181a60568cbecebb8eb349af880633477aa1dbc3cba6056129239ff1533bba15ff83b523f695f1d41b6795003e2cd988fb21c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x756fad980ae390fad34661643c3709b40dc0d342":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x756fad980ae390fad34661643c3709b40dc0d342"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000026917bfc7c50e26d22e6b6469b1b3fb1944ec164000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x756fad980ae390fad34661643c3709b40dc0d342"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x756fad980ae390fad34661643c3709b40dc0d342"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000026917bfc7c50e26d22e6b6469b1b3fb1944ec164000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x756fad980ae390fad34661643c3709b40dc0d342"]
  is: [224682329930541, 88496326665799, 91586560773529, 8315, 8015, 2111139318924444079]
  says: "Aave counts $2.2M of this Safe's deposits and $0.9M of its debt"
  for: [what, justification, notes]
- id: holds-2
  call: "0x0b925ed163218f6662a35e0f0371ac234f9e9371"
  fn: "balanceOf(address)(uint256)"
  args: ["0x756fad980ae390fad34661643c3709b40dc0d342"]
  is: 495547299681088535189
  says: "the Safe holds 496 aEthwstETH"
  for: [what, notes]
- id: taken-2
  call: "0x756fad980ae390fad34661643c3709b40dc0d342"
  data: "0x6a7612020000000000000000000000000b925ed163218f6662a35e0f0371ac234f9e93710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c00000000000000000000000000000000000000000000001add19ab89af537a9500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008298496533d18d164065557064a129c2fa28315369df3a97d893af989ff7eda68a6537312e4aad8090b80a73273b498bae5e8419369cbc3f346dd236c4a5c202011bed4c725218c9d6b23e237e95649ddbab51ca3d4c00a26638e0ed8205d492134927c01af64ecdc8119f7d9209fd738bea0a7abb49d595ec9e9ee5fa8ae947be241b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x756fad980ae390fad34661643c3709b40dc0d342":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send all 496 aEthwstETH to a stranger"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: 2-of-4 plain-key Safe, no module or guard; taken (759 aEthWETH), refused, one-short, swap-run and debt-aave ok; text states the $0.9M Aave debt; whose=mixed fits; MEDIUM holds."
  claims: "765e352de3044184108325bc68c3a6fd22fecfee542efeee148d39ab5450dcdd"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: New holds-2 and taken-2 (496 aEthwstETH) pass; debt-aave $0.9M matches 'less the $0.9M'; aEthWETH $1.3M and aEthwstETH $1.0M are the largest; mixed and MEDIUM unchanged."
  claims: "d5bfc8fe4ba5a137b0a26ce59febe40af5cb1eba05b1df5530d6567c1837076d"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $1,583,893 equals the tool's figure (verify --value, deposits net of debt); aEthWETH and aEthwstETH less Aave's $0.9M is $1.36M on deposit; changed text matches; nothing else changed."
  claims: "51189df9da398875a25b2d2e521a4641c308af4125e2ac64688b31ff5f3e4558"
related: []
---

## What happens

This Safe runs any transaction that two of its four owners sign. All four owners are ECDSA keys. A quantum attacker who derives two of them can take what it holds, above all 844 aEthWETH and 496 aEthwstETH, less the $0.9M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x756fad980ae390fad34661643c3709b40dc0d342#readProxyContract) needs two of its four owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send 759 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0x756fad980ae390fad34661643c3709b40dc0d342) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x756fad980ae390fad34661643c3709b40dc0d342: not verified; Etherscan shows only a Similar Match of 0xbe6e7581935360ae1a562d4702c318e0978c932f, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,738,500: 146.67 ETH + 1 priced token = $1,583,893, of it $1,358,553 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 844 aEthWETH ($1.3M), 496 aEthwstETH ($1.0M), 147 ETH ($0.2M). It owes $0.9M to Aave. `value.usd` counts ETH, the tokens our tool prices, and deposits in Aave, Spark and large vaults, net of debt. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $2.2M of deposits against $0.9M of debt, so $1.4M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens at the block's prices, what a protocol paid straight to an owner, and what others supplied for the Safe. 0x4d8aa87b left $531k, and it had sent ETH to an owner who then ran the Safe. Other accounts left $1.3M, the largest 0xf30ba13e with $883k, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).

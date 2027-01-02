---
id: gnosissafe-ab5a28b6-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-1 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owner can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab5a28b6ca2d1e12fe5acc7341352d5032b74438#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1758463
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace the ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"
  fn: "getOwners()(address[])"
  is: ["0x9a571056f8ecd67d153b25bd3108923160aaeef6"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x9a571056f8ecd67d153b25bd3108923160aaeef6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"
  fn: "nonce()(uint256)"
  is: 264
  says: "the Safe has run 264 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"]
  is: 3099472861873030435232
  says: "the Safe holds 3,099 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000010cd61f69dc28901c300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004165b3cbe21b90d46b82bf44099eb8ffe1c045b66dadfbf42a3e52e776b0f018611b8c8ef839c7f11c29471e23d9e06b43a15a32ab61a389722a7d6b44a4c90a4b1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 310 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000010cd61f69dc28901c300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004165b3cbe21b90d46b82bf44099eb8ffe1c045b66dadfbf42a3e52e776b0f018611b8c8ef839c7f11c29471e23d9e06b43a15a32ab61a389722a7d6b44a4c90a4b1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009a571056f8ecd67d153b25bd3108923160aaeef6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009a571056f8ecd67d153b25bd3108923160aaeef6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"]
  is: [504089858208660, 328099030404707, 80213754744307, 8405, 8100, 1291447471211926253]
  says: "Aave counts $5.0M of this Safe's deposits and $3.3M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner
  tx: "0xc99fac969015ca8e90d09c410f02c61be3f940bce60287eaf54b34013839f69d"
  to: "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"
  ok: true
  says: "owner 0x9a571056 paid 2,715 ETH into the Safe with this transaction"
  for: [notes]
- id: paid-by-owner-2
  tx: "0x69f4336cc249a4ea0189b874b9f553a0d1a75b491d09145fe90820239045f891"
  to: "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"
  ok: true
  says: "the owner paid in 1,725 ETH with this transaction, at block 20,965,589, before 0x5883abb4 sent it any ETH"
  for: [whose, notes]
- id: money-came-from
  tx: "0xf2ff70e4b60081f35f3108bc2cbfc5d03f038b16b7910ecd24a2e32084721db0"
  to: "0x9a571056f8ecd67d153b25bd3108923160aaeef6"
  ok: true
  says: "0x5883abb4 sent the owner 4,187 ETH with this transaction, at block 21,889,683"
  for: [whose, notes]
- id: aave4
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  fn: "getUserSuppliedAssets(uint256,address)(uint256)"
  args: [4, "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"]
  is: 10000011
  says: "Aave v4 holds 0.1 of this Safe's cbBTC"
  for: [notes]
- id: aave4-debt
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  fn: "getUserTotalDebt(uint256,address)(uint256)"
  args: [7, "0xab5a28b6ca2d1e12fe5acc7341352d5032b74438"]
  is: 1005221716
  says: "against 1,005 USDC it owes there"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One test owner key sends part of the aEthWETH at the block and the real Safe refuses it; the small Aave v4 position is read at the block."
  claims: "50fa302037fdf67fffcc0a20bed6dddc3e27d56b2c8bed27fd4d3cb92c3f190f"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose mixed follows: the owner's 4,358 ETH paid in after 5883abb4's 4,187 ETH (that money, block 21,889,683) isn't tied to it; its first 3,873 ETH and 2,715 repaid ETH are its own."
  claims: "b6406495e32707534029514e063d7944b9861e008ce0d93203a190efcec4d069"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $1,758,463 equals the value tool's figure at the block (was $0 without deposits); the on-deposit part matches; only value text and History changed."
  claims: "e977d778d132ee7efc56ac4efe0dec3154f6265c4b13d2623ea0ff3e57a3870f"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 3,099 aEthWETH, less the $3.3M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xab5a28b6ca2d1e12fe5acc7341352d5032b74438#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 310 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0xab5a28b6ca2d1e12fe5acc7341352d5032b74438) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xab5a28b6ca2d1e12fe5acc7341352d5032b74438: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 3 priced tokens = $1,758,463, of it $1,758,463 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Left out of that sum: Aave v4, 0.1 cbBTC against 1,005 USDC of debt.
- Aave counts $5.0M of deposits against $3.3M of debt, so $1.8M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read over the Safe's whole life, from Etherscan's transfer lists up to block 26,738,500 and the receipts of the Safe's own transactions, which show what a protocol pays straight to the owner. Only the owner paid in: $17.7M at Aave's prices at the block, of which $5.8M went back out. The 2,715 ETH cited is part of that, paid in again. Its first 3,873 ETH came from its own withdrawals from an exchange. The next 4,358 ETH followed 4,187 ETH that 0x5883abb4 had sent it within the week before (checks paid-by-owner-2 and money-came-from), so the owner passed that on, and nothing shows whose it is. So part is the owner's own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: #6709: confirmed by a second reader (not the finder), who read the Safe's whole life and rewrote the note on whose money it is. `whose` stands.
- 2026-12-31: #6709: the Aave v4 position added.
- 2026-12-31: `whose` operator to mixed: part of the owner's payments only passed through it, by the census's rulings on #6709 and #6921.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).

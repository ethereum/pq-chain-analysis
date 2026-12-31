---
id: gnosissafe-6f10b225-owner-ecdsa-keys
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
  address: "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: operator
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
  call: "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"
  fn: "getOwners()(address[])"
  is: ["0x1d35c7c948e4f270132c646376337abc37282497"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x1d35c7c948e4f270132c646376337abc37282497"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"
  fn: "nonce()(uint256)"
  is: 6
  says: "the Safe has run 6 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4579a27af00a62c0eb156349f31b345c08386419"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"]
  is: 740446565020094805795874
  says: "the Safe holds 740,447 aEthsUSDe"
  for: [what, evidence-3]
- id: taken
  call: "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"
  data: "0x6a7612020000000000000000000000004579a27af00a62c0eb156349f31b345c083864190000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000029cfeabffdcc2249700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041230a862a3723ae00a40f45dd4f387dbdee0f19e82d2c25ffefc20a1454d69e2e662cb7f1c623d6613ac70560f9e81d7ed9b3fe8ef139b31da4779c013ddf62941b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 12,341 of the aEthsUSDe to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"
  data: "0x6a7612020000000000000000000000004579a27af00a62c0eb156349f31b345c083864190000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000029cfeabffdcc2249700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041230a862a3723ae00a40f45dd4f387dbdee0f19e82d2c25ffefc20a1454d69e2e662cb7f1c623d6613ac70560f9e81d7ed9b3fe8ef139b31da4779c013ddf62941b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001d35c7c948e4f270132c646376337abc37282497000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000001d35c7c948e4f270132c646376337abc37282497000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"]
  is: [183697255747725, 166414838603712, 0, 9200, 9000, 1015543305548338904]
  says: "Aave counts $1.8M of this Safe's deposits and $1.7M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner-1
  logs: "0x4c9edd5852cd905f086c759e8383e09bff1e68b3"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000001d35c7c948e4f270132c646376337abc37282497", "0x0000000000000000000000006f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"]
  from: 23560858
  to: 23560858
  min: 1
  has: "000000000000000000000000000000000000000000001969368974c05b000000"
  says: "owner 0x1d35c7c9 paid 120,000 USDe into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0x4c9edd5852cd905f086c759e8383e09bff1e68b3"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000001d35c7c948e4f270132c646376337abc37282497", "0x0000000000000000000000006f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"]
  from: 23404908
  to: 23404908
  min: 1
  has: "0000000000000000000000000000000000000000000005f4ee2bc8df5a480000"
  says: "owner 0x1d35c7c9 paid 28,130 USDe into the Safe"
  for: [whose, notes]
- id: paid-by-owner-3
  logs: "0x9d39a5de30e57443bff2a8307a4256c8797a3497"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000001d35c7c948e4f270132c646376337abc37282497", "0x0000000000000000000000006f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"]
  from: 23345494
  to: 23345494
  min: 1
  has: "000000000000000000000000000000000000000000000495a61b256247080000"
  says: "owner 0x1d35c7c9 paid 21,650 sUSDe into the Safe"
  for: [whose, notes]
- id: payout-to-owner
  logs: "0x4c9edd5852cd905f086c759e8383e09bff1e68b3"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000021a31ee1afc51d94c2efccaa2092ad1028285549", "0x0000000000000000000000001d35c7c948e4f270132c646376337abc37282497"]
  from: 23560813
  to: 23560813
  min: 1
  has: "00000000000000000000000000000000000000000000196ce639fc78d1900000"
  says: "0x21a31ee1 sent 120,068 USDe to owner 0x1d35c7c9"
  for: [whose, notes]
- id: payer-is-service
  nonce: "0x21a31ee1afc51d94c2efccaa2092ad1028285549"
  min: 1000000
  says: "0x21a31ee1 had sent more than a million transactions, as an exchange paying its customers does"
  for: [whose, notes]
- id: holds-2
  call: "0x4f5923fc5fd4a93352581b38b7cd26943012decf"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"]
  is: 901333260440840652537823
  says: "the Safe holds 901,333 aEthUSDe"
  for: [what, notes]
- id: taken-2
  call: "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8"
  data: "0x6a7612020000000000000000000000004f5923fc5fd4a93352581b38b7cd26943012decf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000feb1312cb39018ec31676b3b873e8fe98e86bb4c0000000000000000000000000000000000000000000003d13a3c120da3018b84000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041057e5df843d6174bcc3111012df13698d637c42a530ab386cfee44aaa23a86424047be7c79d6fdb66c9f5d336aad294dc73b0ec8cebe85f306416ef70cd1b9691c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with test keys as owners, their signatures also send 18,027 aEthUSDe to a stranger"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 1-of-1 Safe, plain key, no module/guard; take, refused, swap-run ok. Aave $1.84M/$1.66M matches (health 1.016). `operator`: owner's payments ~$174k vs $173k net, service payer shown. MEDIUM."
  claims: "6bc33d52fcaeb61acfb9e73eaf7733daa933e82c34a6c92017a0d47b3b72a2c7"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: New holds-2 (901,333 aEthUSDe) and taken-2 pass; the two aTokens equal Aave's $1.84M of deposits, the $1.7M debt matches debt-aave ($1.66M); value, whose and MEDIUM unchanged."
  claims: "62adf80028daebbfd3c16a552263c823bad87a266cb7dc9dfbafe01e41df3a96"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 740,447 aEthsUSDe and 901,333 aEthUSDe, less the $1.7M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 12,341 [aEthsUSDe](https://etherscan.io/address/0x4579a27af00a62c0eb156349f31b345c08386419?a=0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x6f10b22517ab7a3f5aa722e62a6917a3a7c2e2b8: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $0
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for its positions in the main lending, staking and pool contracts: 740,447 aEthsUSDe ($0.9M), 901,333 aEthUSDe ($0.9M). It owes $1.7M to Aave. `value.usd` counts only ETH and the tokens our tool prices. The other prices are DefiLlama's or the protocols' own at the block.
- Aave counts $1.8M of deposits against $1.7M of debt, so $0.2M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: owner 0x1d35c7c9 paid in 148,130 USDe and 21,650 sUSDe (checks paid-by-owner). 120,068 USDe of it had just come to the owner from 0x21a31ee1 (check payout-to-owner), an account that pays very many others (check payer-is-service), so it is the owner's own withdrawal. At the block's prices that is worth about $174k, about as much as the $173k the Safe holds, net of its debt. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: `whose` counted again: money that left later is taken off, and where the owner's payment came from is checked (#6709).
- 2026-12-31: the front names the largest holdings and the debt, from the scan for #6709.

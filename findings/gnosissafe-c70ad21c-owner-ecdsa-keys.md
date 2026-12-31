---
id: gnosissafe-c70ad21c-owner-ecdsa-keys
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
  address: "0xc70ad21c69cbf3631637f2796a42e94c42013810"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc70ad21c69cbf3631637f2796a42e94c42013810#code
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
  call: "0xc70ad21c69cbf3631637f2796a42e94c42013810"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc70ad21c69cbf3631637f2796a42e94c42013810"
  fn: "getOwners()(address[])"
  is: ["0x280000f00c70cb9a08070ecb403c5b98de59ac8f"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x280000f00c70cb9a08070ecb403c5b98de59ac8f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc70ad21c69cbf3631637f2796a42e94c42013810"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xc70ad21c69cbf3631637f2796a42e94c42013810"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc70ad21c69cbf3631637f2796a42e94c42013810"
  fn: "nonce()(uint256)"
  is: 101
  says: "the Safe has run 101 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xc70ad21c69cbf3631637f2796a42e94c42013810"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xc70ad21c69cbf3631637f2796a42e94c42013810"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc70ad21c69cbf3631637f2796a42e94c42013810"]
  is: 65188019964459333582112
  says: "the Safe holds 65,188 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0xc70ad21c69cbf3631637f2796a42e94c42013810"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000075cb8457398bb1442b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410241d5afff2e9c603f2aefe8d819b19b3c01bde28538d36753ac390bc128227b795bd71d1d5c5b93c66cae0bc163bc90934908fa49ff68b08b0e5ab41077832c1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc70ad21c69cbf3631637f2796a42e94c42013810":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 2,173 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc70ad21c69cbf3631637f2796a42e94c42013810"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000075cb8457398bb1442b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410241d5afff2e9c603f2aefe8d819b19b3c01bde28538d36753ac390bc128227b795bd71d1d5c5b93c66cae0bc163bc90934908fa49ff68b08b0e5ab41077832c1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc70ad21c69cbf3631637f2796a42e94c42013810"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000280000f00c70cb9a08070ecb403c5b98de59ac8f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc70ad21c69cbf3631637f2796a42e94c42013810"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc70ad21c69cbf3631637f2796a42e94c42013810"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000280000f00c70cb9a08070ecb403c5b98de59ac8f000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xc70ad21c69cbf3631637f2796a42e94c42013810"]
  is: [9998001931538318, 7898971775621139, 199409788924898, 8400, 8100, 1063217069392779483]
  says: "Aave counts $100.0M of this Safe's deposits and $79.0M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner
  tx: "0xd7a584931a1afdc170c0c14ac8cee94f2a9f3369b173207cb5db0f49aa5dee6f"
  to: "0xc70ad21c69cbf3631637f2796a42e94c42013810"
  ok: true
  says: "owner 0x280000f0 paid 18,550 ETH into the Safe with this transaction"
  for: [whose, notes]
- id: money-came-from-1
  tx: "0x93ae8df0301b9a94cfbe401aec828068c0fc7e4ac09f304f0641b1bdb9400ab3"
  to: "0x280000f00c70cb9a08070ecb403c5b98de59ac8f"
  ok: true
  says: "0xb1881a34 sent 10,000 ETH to owner 0x280000f0 with this transaction"
  for: [whose, notes]
- id: money-came-from-2
  tx: "0x60868c793d3dd6f1f2422cab09ee0ec7ef103f962eff63ea3af8ed1992429c46"
  to: "0x280000f00c70cb9a08070ecb403c5b98de59ac8f"
  ok: true
  says: "0x9eaa93e6 sent 10,000 ETH to owner 0x280000f0 with this transaction"
  for: [whose, notes]
- id: money-came-from-3
  tx: "0x7398affa83e0e1325b26cf188ddcd8614bfda08273d3c1d29aa913b9a05adc30"
  to: "0x280000f00c70cb9a08070ecb403c5b98de59ac8f"
  ok: true
  says: "0x0b6c0472 sent 10,000 ETH to owner 0x280000f0 with this transaction"
  for: [whose, notes]
- id: money-came-from-4
  tx: "0x78ac511540a8d32195ea3f93ba51a20d51ddf23cfdf1fcbaef02cd8822d0d121"
  to: "0x280000f00c70cb9a08070ecb403c5b98de59ac8f"
  ok: true
  says: "0x2af32a0e sent 8,554 ETH to owner 0x280000f0 with this transaction"
  for: [whose, notes]
- id: one-source-1
  tx: "0x7584d1b8fc6fedc0c868b9315397c5c428a9eef93e59eccff4445bf5182af70e"
  to: "0xb1881a34cae49022a98264ab945165fe8ba597ec"
  ok: true
  says: "0xba0a2eff had sent 0xb1881a34 its 10,000 ETH, in block 14,997,094"
  for: [whose, notes]
- id: one-source-2
  tx: "0xe58455fa4dba7bbe231748c3dc8621dcae5a516b632d25af4b6a7f2c554ca715"
  to: "0x9eaa93e665cdb36ea5efaf0dad1441ea99d6be3a"
  ok: true
  says: "0xba0a2eff had sent 0x9eaa93e6 its 10,000 ETH, in block 14,997,099"
  for: [whose, notes]
- id: one-source-3
  tx: "0x4a70054da061110efaa9f43d70882d31c02b83ddc9cd793561710fc8ee9420f5"
  to: "0x0b6c04721f05913c8a3d004e0e4eef4512f3f6b7"
  ok: true
  says: "0xba0a2eff had sent 0x0b6c0472 its 10,000 ETH, in block 14,997,097"
  for: [whose, notes]
- id: one-source-4
  tx: "0x2c6491057a43a815ed6ce223adf53071abf3920f4389af338652192ad6f911bf"
  to: "0x2af32a0e077ca5271ff7f18f654b638a72124f2e"
  ok: true
  says: "0xba0a2eff had sent 0x2af32a0e its 8,554 ETH, in block 14,997,101"
  for: [whose, notes]
- id: only-send-1
  nonce: "0xb1881a34cae49022a98264ab945165fe8ba597ec"
  is: 1
  says: "0xb1881a34 has sent one transaction ever, the one to owner 0x280000f0"
  for: [whose, notes]
- id: only-send-2
  nonce: "0x9eaa93e665cdb36ea5efaf0dad1441ea99d6be3a"
  is: 1
  says: "0x9eaa93e6 has sent one transaction ever, the one to owner 0x280000f0"
  for: [whose, notes]
- id: only-send-3
  nonce: "0x0b6c04721f05913c8a3d004e0e4eef4512f3f6b7"
  is: 1
  says: "0x0b6c0472 has sent one transaction ever, the one to owner 0x280000f0"
  for: [whose, notes]
- id: only-send-4
  nonce: "0x2af32a0e077ca5271ff7f18f654b638a72124f2e"
  is: 1
  says: "0x2af32a0e has sent one transaction ever, the one to owner 0x280000f0"
  for: [whose, notes]
- id: ran-after
  tx: "0xa05f5d2aad2e580004eadf05ee4f1a15f15f4f2bfbecc9b208f9c6f367af9e48"
  to: "0xc70ad21c69cbf3631637f2796a42e94c42013810"
  ok: true
  says: "owner 0x280000f0 ran a transaction of the Safe after that"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the Safe's owners and threshold, each owner a plain key, no module and no guard, the forged-owner run and the swap runs, all re-read; whose: operator, read under the census's ruling of 17:10 on #6709: the owner's payments came from accounts that also gave the owner ETH before it ran the Safe (limb 2), private accounts and not an exchange's, and nothing on the card or on chain contradicts it; MEDIUM: the owners can swap in post-quantum contract owners"
  claims: "d9a9ce23dc8e9ba71e549ae6c5d7a8c288052bbb401266c614505cdc1d5de87e"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 65,188 aEthWETH, less the $79.0M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc70ad21c69cbf3631637f2796a42e94c42013810#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 2,173 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0xc70ad21c69cbf3631637f2796a42e94c42013810) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0xc70ad21c69cbf3631637f2796a42e94c42013810: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $0
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about $99,980,019 at the block, by those protocols' own prices, before the debt against them.
- Aave counts $100.0M of deposits against $79.0M of debt, so $21.0M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: owner 0x280000f0 paid in 18,550 ETH (check paid-by-owner). The money had just come from four accounts, 38,554 ETH in 12 blocks (checks money-came-from). That was all the ETH the owner then ran the Safe with (check ran-after). The four are one party's: 0xba0a2eff had funded them all within eight blocks (checks one-source), and each one's only transaction ever was passing it on to this owner (checks only-send). At the block's prices that is worth about $28.4M, more than the $21.0M the Safe holds, net of its debt. So the balance is read as the owners' own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: `whose` counted again: money that left later is taken off, and where the owner's payment came from is checked (#6709).
- 2026-12-30: #6683: confirmed by a second reader (not the finder): every fact and check re-read at the block at the new text; whose read under the census's ruling of 17:10 on #6709, with nothing on the card or on chain against it; MEDIUM stands.
- 2026-12-31: `whose` stays operator; checks added that the four payers are one party (#6921).

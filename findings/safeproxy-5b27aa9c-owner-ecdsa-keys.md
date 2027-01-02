---
id: safeproxy-5b27aa9c-owner-ecdsa-keys
format: 2
title: "One forged owner key can take the money of this 1-of-2 Safe"
status: confirmed
severity: MEDIUM
justification: "One forged owner key moves what it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2001861
  whose: mixed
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
  call: "0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"
  fn: "getOwners()(address[])"
  is: ["0xa1d622d9a3814dd3e7549d6a130279d7e6dc9c43", "0xc9a4ced896d3e469b3166a482b35cba5020df947"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xa1d622d9a3814dd3e7549d6a130279d7e6dc9c43"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xc9a4ced896d3e469b3166a482b35cba5020df947"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the Safe runs version 1.5.0"
  for: [notes]
- id: singleton
  storage: "0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"
  fn: "nonce()(uint256)"
  is: 11
  says: "the Safe has run 11 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"]
  is: 3140915824830325598175
  says: "the Safe holds 3,141 aEthWETH"
  for: [what, evidence-3]
- id: taken
  call: "0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002a913da75977a689f70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417654b8234d88cde6df8f409c19fb523845b34502d2a0682e7a27e6cf3709c39a1688423d49eae855214953ce3fb48dcc397c4e4b4aa61e89ec86d6749c580ce51b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 785 of the aEthWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"
  data: "0x6a7612020000000000000000000000004d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000002a913da75977a689f70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417654b8234d88cde6df8f409c19fb523845b34502d2a0682e7a27e6cf3709c39a1688423d49eae855214953ce3fb48dcc397c4e4b4aa61e89ec86d6749c580ce51b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a1d622d9a3814dd3e7549d6a130279d7e6dc9c43000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a1d622d9a3814dd3e7549d6a130279d7e6dc9c43000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"]
  is: [481727815947988, 281367536642999, 108831994274871, 8400, 8100, 1438159391890807435]
  says: "Aave counts $4.8M of this Safe's deposits and $2.8M of its debt"
  for: [what, justification, notes]
- id: owner-held
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc9a4ced896d3e469b3166a482b35cba5020df947"]
  at: 26271700
  is: "3480696642223425428622"
  says: "before it paid anything in, owner 0xc9a4ced8 held 3,481 aEthWETH in its own account"
  for: [whose, notes]
- id: safe-held-none
  call: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db"]
  at: 26271700
  is: 0
  says: "and the Safe held none"
  for: [whose, notes]
- id: paid-by-owner-1
  logs: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000c9a4ced896d3e469b3166a482b35cba5020df947", "0x0000000000000000000000005b27aa9c4f19d3e5a0da25b8cde907aaa72035db"]
  from: 26271771
  to: 26271771
  min: 1
  has: "00000000000000000000000000000000000000000000002e9ee5c38653f00000"
  says: "owner 0xc9a4ced8 paid 860 aEthWETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000c9a4ced896d3e469b3166a482b35cba5020df947", "0x0000000000000000000000005b27aa9c4f19d3e5a0da25b8cde907aaa72035db"]
  from: 26271823
  to: 26271823
  min: 1
  has: "00000000000000000000000000000000000000000000002e9ee5c38653f00000"
  says: "owner 0xc9a4ced8 paid 860 aEthWETH into the Safe"
  for: [whose, notes]
- id: paid-by-other-1
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000d0707963952f2fba59dd06f2b425ace40b492fe", "0x0000000000000000000000005b27aa9c4f19d3e5a0da25b8cde907aaa72035db"]
  from: 26417210
  to: 26417218
  count: 3
  has: "000000000000000000000000000000000000000000000000000000174867a5c0"
  says: "0x0d070796, not an owner, paid 99,999 USDC into the Safe three times"
  for: [whose, notes]
- id: paid-by-other-2
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000d0707963952f2fba59dd06f2b425ace40b492fe", "0x0000000000000000000000005b27aa9c4f19d3e5a0da25b8cde907aaa72035db"]
  from: 26417222
  to: 26417222
  count: 1
  has: "00000000000000000000000000000000000000000000000000000022756d85c0"
  says: "then 147,999 USDC"
  for: [whose, notes]
- id: paid-by-other-3
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000d0707963952f2fba59dd06f2b425ace40b492fe", "0x0000000000000000000000005b27aa9c4f19d3e5a0da25b8cde907aaa72035db"]
  from: 26417282
  to: 26417282
  count: 1
  has: "000000000000000000000000000000000000000000000000000000174867a5c0"
  says: "then 99,999 USDC once more"
  for: [whose, notes]
- id: other-busy
  nonce: "0x0d0707963952f2fba59dd06f2b425ace40b492fe"
  min: 10000000
  says: "0x0d070796 has sent over ten million transactions, as an account that pays customers does"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: two plain ECDSA owners, one signs, no module or guard; one test key moves 785 aEthWETH, refused without it; 27% came from an exchange-like account, so mixed"
  claims: "0b2c28fd7a998b695e357a6063e870fb978f3d0bbe8c778b24c611a5a94975b2"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify.py --value gives $2,001,861 (was $153), equal to the file; only value, its words and a History line changed; selector fits the singleton."
  claims: "fd4af52434f123d312ad4b7b17a1d923a2e752fe03c4f6fc4a0100894ea9ec6e"
related: []
---

## What happens

This Safe runs any transaction that one of its two owners signs. Both owners are ECDSA keys. A quantum attacker who derives one of them can take what it holds, above all 3,141 aEthWETH, less the $2.8M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db#readProxyContract) needs one of its two owners, none with code.
- In a simulation, one test key in the owner's place makes the Safe send 785 [aEthWETH](https://etherscan.io/address/0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8?a=0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes32,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x5b27aa9c4f19d3e5a0da25b8cde907aaa72035db: verified, name SafeProxy
- value at block 26,738,500: 0.10 ETH + 1 priced token = $2,001,861, of it $2,001,708 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $4.8M of deposits against $2.8M of debt, so $2.0M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read over the Safe's whole life, from Etherscan's transfer lists up to block 26,738,500 and the receipts of the Safe's own transactions. Owner 0xc9a4ced8 paid in aEthWETH that it already held in its own account, 1,720 of it in the two payments cited (checks owner-held, safe-held-none, paid-by-owner). 0x0d070796, not an owner, pays many accounts as an exchange does, and paid in 547,995 USDC (checks paid-by-other, other-busy), about 27% of the $2.0M the Safe holds, net of its debt. A payment from such an account doesn't show whose the money is. So `whose` is mixed.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: #6709: confirmed by a second reader (not the finder), who corrected `whose` from operator to mixed, by the census's rulings there.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).

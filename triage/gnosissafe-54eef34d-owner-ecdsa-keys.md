---
id: gnosissafe-54eef34d-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-2 Safe"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x54eef34da49a78ca8fd6cb490db3dd08dfdec245#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1377844
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"
  fn: "getOwners()(address[])"
  is: ["0x95336f23bca6c57a6720469a658140242855cc2c", "0xb9625a26fd5d0758ef04d5fddb6e2594143eab31"]
  says: "the two owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x95336f23bca6c57a6720469a658140242855cc2c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xb9625a26fd5d0758ef04d5fddb6e2594143eab31"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"
  fn: "nonce()(uint256)"
  is: 65
  says: "the Safe has run 65 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"]
  is: 560804279899
  says: "the Safe holds 560,804 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000082928a365b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820d3a65948476c945174e31424a6bfbb78aab4924ec57d8ebfb728f8fc00476c43b8e47e83f34d2a65e46c51df1a740dd68c63990918928d6f7f983c4803737091c69a4b5998ea6c2314303b5ea9e37a44326e22fd814da89841e51d33b46248e0f1e0b15372b581dea79019aa1398e8e2d9e93174335112b0033857ce687070fc91c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000082928a365b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820d3a65948476c945174e31424a6bfbb78aab4924ec57d8ebfb728f8fc00476c43b8e47e83f34d2a65e46c51df1a740dd68c63990918928d6f7f983c4803737091c69a4b5998ea6c2314303b5ea9e37a44326e22fd814da89841e51d33b46248e0f1e0b15372b581dea79019aa1398e8e2d9e93174335112b0033857ce687070fc91c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000082928a365b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000820d3a65948476c945174e31424a6bfbb78aab4924ec57d8ebfb728f8fc00476c43b8e47e83f34d2a65e46c51df1a740dd68c63990918928d6f7f983c4803737091c69a4b5998ea6c2314303b5ea9e37a44326e22fd814da89841e51d33b46248e0f1e0b15372b581dea79019aa1398e8e2d9e93174335112b0033857ce687070fc91c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000095336f23bca6c57a6720469a658140242855cc2c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000095336f23bca6c57a6720469a658140242855cc2c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/368c9a00388d6734fc673bd23859b54980a4a1e4/safe-cards/whose/group-b2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: aave4-supplied
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  fn: "getUserSuppliedAssets(uint256,address)(uint256)"
  args: [8, "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"]
  is: 502463611896
  says: "the Safe has 502,463 USDT lent on Aave v4"
  for: [what, notes]
- id: aave4-asset
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  data: "0x77778db30000000000000000000000000000000000000000000000000000000000000008"
  is: "0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000cca852bc40e560adc3b1cc58ca5b55638ce826c9000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000001"
  says: "that reserve is USDT: the reserve's first word names it"
  for: [what, notes]
- id: aave4-debt
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  fn: "getUserTotalDebt(uint256,address)(uint256)"
  args: [8, "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"]
  is: 0
  says: "the Safe owes nothing on that reserve"
  for: [notes]
- id: aave4-withdraw
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  data: "0x0ad58d2f000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000074fd2a43f800000000000000000000000054eef34da49a78ca8fd6cb490db3dd08dfdec245"
  from: "0x54eef34da49a78ca8fd6cb490db3dd08dfdec245"
  is: "0x000000000000000000000000000000000000000000000000000000723f3d5ff100000000000000000000000000000000000000000000000000000074fd2a43f8"
  says: "the Safe itself can withdraw all 502,463 USDT"
  for: [what, notes]
- id: aave4-withdraw-stranger
  call: "0x94e7a5dcbe816e498b89ab752661904e2f56c485"
  data: "0x0ad58d2f000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000074fd2a43f800000000000000000000000054eef34da49a78ca8fd6cb490db3dd08dfdec245"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can withdraw it for the Safe"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that both its owners sign. Both are ECDSA keys. A quantum attacker who derives both can take all it holds, above all 560,804 aEthUSDC and 502,463 USDT it has lent on Aave v4.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x54eef34da49a78ca8fd6cb490db3dd08dfdec245#readProxyContract) needs two of its two owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0x54eef34da49a78ca8fd6cb490db3dd08dfdec245) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x54eef34da49a78ca8fd6cb490db3dd08dfdec245: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 171.17 ETH + 6 priced tokens = $1,377,844, of it $1,092,622 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: aEthUSDC $561k, aEthUSDT $532k, ETH $264k, CRV $15k, USDC $7k. `value.usd` doesn't count liquidUSD $503k, cUSDCv3 $20k, BUSD $20k. Those prices are DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- Lent on Aave v4, which our tool doesn't read: 502,463 USDT on reserve 8 of spoke 0x94e7a5dc, with nothing owed there (aave4-supplied, aave4-asset, aave4-debt). The Safe can withdraw all of it and a stranger can't (aave4-withdraw, aave4-withdraw-stranger). `value.usd` leaves it out.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0x95336f23 paid in $27k; the owners took out nothing. 0x6265aad8 paid in $43k, and gave an owner most of its ETH before that owner ran the Safe. 0xa28cfaed, a wallet contract tied to the owners, paid in $13k; where that came from isn't read, so it doesn't count as theirs. No owner was ever removed. Of what it holds today, about 1% is shown to be the owners'. The rest came from other accounts, the most from 0x5041ed75 ($1.7M), 0x4ca9a8d4 ($1.5M), 0xe8d488bc ($700k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: the front, a check and the notes name the 502,463 USDT it has lent on Aave v4, which the filing had missed (#7515).

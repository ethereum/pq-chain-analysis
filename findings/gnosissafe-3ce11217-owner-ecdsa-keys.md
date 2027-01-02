---
id: gnosissafe-3ce11217-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged keys move all it holds; the owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1943855
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the module, or give it post-quantum members; then swap every owner key for a post-quantum signer contract."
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
  call: "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"
  fn: "getOwners()(address[])"
  is: ["0x8dd63ead527b1e870d8ea15920a0db73267bcda9", "0xdec0dedef2a90410c3b5278590a2b893a68ad6b9", "0xb115a77344f46acf8bd8b56b163913e84f13820c", "0xa69d59844f320113a10a462df65f57e7c454d0af", "0xf8abcafdc65e4fb6df28def9be938ce0cac0ffee"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x8dd63ead527b1e870d8ea15920a0db73267bcda9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xdec0dedef2a90410c3b5278590a2b893a68ad6b9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xb115a77344f46acf8bd8b56b163913e84f13820c"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xa69d59844f320113a10a462df65f57e7c454d0af"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xf8abcafdc65e4fb6df28def9be938ce0cac0ffee"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"
  fn: "nonce()(uint256)"
  is: 39
  says: "the Safe has run 39 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0x4daf550a22de868f9d282474629cd9ac5b49243a"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled: a Zodiac Delay module"
  for: [what, action, notes]
- id: delay-members
  call: "0x4daf550a22de868f9d282474629cd9ac5b49243a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xaf7d8445a4e1dd6202c850dd4e0390bc6b27c139"], "0x0000000000000000000000000000000000000001"]
  says: "one account may queue transactions there"
  for: [what, action, notes]
- id: delay-member-is
  call: "0xaf7d8445a4e1dd6202c850dd4e0390bc6b27c139"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "0xaf7d8445 is a Safe that acts on two owner approvals"
  for: [what, action, notes]
- id: delay-member-is-owners
  call: "0xaf7d8445a4e1dd6202c850dd4e0390bc6b27c139"
  fn: "getOwners()(address[])"
  is: ["0x1953f26d07c4dd57943349edc87cedb87cdb1c21", "0xf1c0aa21577a81e455fedf81c3b3ba26552d5d1f", "0xce33b17ed52c194e780755244b41050282fddacf", "0x035f609b88e71588752b473d563118d481bf1554"]
  says: "the four owners of that Safe"
  for: [what, notes]
- id: delay-wait
  call: "0x4daf550a22de868f9d282474629cd9ac5b49243a"
  fn: "txCooldown()(uint256)"
  is: 2419200
  says: "a queued transaction waits 2,419,200 seconds, 28 days"
  for: [what, action, notes]
- id: delay-clone
  bytecode: "0x4daf550a22de868f9d282474629cd9ac5b49243a"
  has: 363d3d373d3d3d363d73d54895b1121a2ee3f37b502f507631fa1331bed65af43d82803e903d91602b57fd5bf3
  says: "the module is a minimal proxy of the Delay code at 0xd54895b1, whose source is cited"
  for: [what, action, notes]
- id: delay-rule
  source: "0xd54895b1121a2ee3f37b502f507631fa1331bed6"
  file: contracts/Delay.sol
  line: 187
  has: "block.timestamp - txCreationTimestamp >= txCooldown,"
  says: "once the wait is over, the queued transaction can be run through the Safe"
  for: [what, action, notes]
- id: delay-stop
  source: "0xd54895b1121a2ee3f37b502f507631fa1331bed6"
  file: contracts/Delay.sol
  line: 114
  has: "function setTxNonce(uint256 _nonce) public onlyOwner {"
  says: "the module's owner can skip a queued transaction meanwhile"
  for: [action, notes]
- id: delay-owner
  call: "0x4daf550a22de868f9d282474629cd9ac5b49243a"
  fn: "owner()(address)"
  is: "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"
  says: "the owner of the module is this Safe"
  for: [action, notes]
- id: delay-target
  call: "0x4daf550a22de868f9d282474629cd9ac5b49243a"
  fn: "target()(address)"
  is: "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"
  says: "its transactions run through this Safe"
  for: [what, notes]
- id: delay-queue
  call: "0x4daf550a22de868f9d282474629cd9ac5b49243a"
  data: "0x468721a7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0xaf7d8445a4e1dd6202c850dd4e0390bc6b27c139"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0xaf7d8445 can queue a transfer of the Safe's tokens"
  for: [what, notes]
- id: delay-queue-other
  call: "0x4daf550a22de868f9d282474629cd9ac5b49243a"
  data: "0x468721a7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: module-off
  call: "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"
  data: "0xe009cfde00000000000000000000000000000000000000000000000000000000000000010000000000000000000000004daf550a22de868f9d282474629cd9ac5b49243a"
  from: "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"]
  is: 1390000000500
  says: "the Safe holds 1,390,000 USDC"
  for: [what, evidence-3]
- id: taken
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003ce1121738fea7f65a8b9ea464404fc86bb5a67f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002c46a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000143a274cdf40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e4c5f39cc9cd28475d71120c79c217013eef778d8f613a6a059fec158b618ef11c2f02b5655289d8e89c6c36a582817d0c8dea9c73afc6cc87c6023d4a60c4751bc8bcdf613adfbb6a8a55c707f75ddc0202231c57fc0f27cf09c6b5f9dae155b623bd7dec1559eb6aaf9c5a2bd49aa39d30c77b9e61bd77100ef1ceafef1224e41b78ac39ec172cdbab38f19db3739653e2a23519b5c27c226201c3402e5fb6bb0f0240f31d852080ea89925e76e7de60bdfab1cb471d04af521a1d52fef1d27a191b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f":
      stateDiff:
        "0xb304a229460c22eeff29d7affcab6823b512e4f8eed8111fbd8722d56014aa7d": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xc11d02123206275a4b1fe6294aa6a2bdf9ffe64287ccbcb63ba16e37f19cedc7": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x540c2c48cb777e542730323b397c455d1a656303caeda3cafd403e8791f6f9de": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, they approve and the USDC goes to a stranger, in one call"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003ce1121738fea7f65a8b9ea464404fc86bb5a67f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002c46a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000143a274cdf40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e4c5f39cc9cd28475d71120c79c217013eef778d8f613a6a059fec158b618ef11c2f02b5655289d8e89c6c36a582817d0c8dea9c73afc6cc87c6023d4a60c4751bc8bcdf613adfbb6a8a55c707f75ddc0202231c57fc0f27cf09c6b5f9dae155b623bd7dec1559eb6aaf9c5a2bd49aa39d30c77b9e61bd77100ef1ceafef1224e41b78ac39ec172cdbab38f19db3739653e2a23519b5c27c226201c3402e5fb6bb0f0240f31d852080ea89925e76e7de60bdfab1cb471d04af521a1d52fef1d27a191b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003ce1121738fea7f65a8b9ea464404fc86bb5a67f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002c46a761202000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000143a274cdf40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3e4c5f39cc9cd28475d71120c79c217013eef778d8f613a6a059fec158b618ef11c2f02b5655289d8e89c6c36a582817d0c8dea9c73afc6cc87c6023d4a60c4751bc8bcdf613adfbb6a8a55c707f75ddc0202231c57fc0f27cf09c6b5f9dae155b623bd7dec1559eb6aaf9c5a2bd49aa39d30c77b9e61bd77100ef1ceafef1224e41b78ac39ec172cdbab38f19db3739653e2a23519b5c27c226201c3402e5fb6bb0f0240f31d852080ea89925e76e7de60bdfab1cb471d04af521a1d52fef1d27a191b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f":
      stateDiff:
        "0xb304a229460c22eeff29d7affcab6823b512e4f8eed8111fbd8722d56014aa7d": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xc11d02123206275a4b1fe6294aa6a2bdf9ffe64287ccbcb63ba16e37f19cedc7": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [evidence-3, notes]
- id: swap-run-1
  call: "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008dd63ead527b1e870d8ea15920a0db73267bcda9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"
  is: "0x"
  says: "this Safe, on its owners' approval, can put a contract in a key's place"
  for: [justification, action, notes]
- id: swap-stranger-1
  call: "0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000008dd63ead527b1e870d8ea15920a0db73267bcda9000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/368c9a00388d6734fc673bd23859b54980a4a1e4/safe-cards/whose/group-b2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d5ac-5df6-745c-addc-55cae3f229e9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getThreshold 3 and five owners (one 7702), ecrecover in checkNSignatures, the Delay clone's cooldown and setTxNonce at Delay.sol:114,187 and the USDC run settle it; owners 14-52%"
  claims: "efbef1a367bbdc33b80180a89522285a6bdf710b4e65bf9610427db33479081f"
- who: "skylenet:T-01a2d5ac-5df6-745c-addc-55cae3f229e9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getThreshold 3 and five owners (one 7702), ecrecover in checkNSignatures, the Delay clone's cooldown and setTxNonce at Delay.sol:114,187 and the USDC run settle it; owners 14-52%"
  claims: "394f7770a5e5bb45998563f9f6dba58712810ef2374081af9114bb75cf92d976"
related: []
---

## What happens

This Safe obeys three of its five owners. All are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 1,390,000 USDC. Another Safe (2 of 4) can queue any transaction in its delay module; it runs after 28 days unless the owners stop it.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each key's signature with ECDSA. It then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f#readProxyContract) needs three of its five owners; one of them carries an EIP-7702 delegation.
- In a simulation, three test keys in the owners' places approve, and all its [USDC](https://etherscan.io/address/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48?a=0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f) goes to a stranger; with one key fewer it fails.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce and has checkNSignatures count 3 valid owner approvals. A key's signature is recovered with ecrecover. An owner can also approve the hash with approveHash, in a transaction of its own.

Rating: the owners can fix it in place, by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x3ce1121738fea7f65a8b9ea464404fc86bb5a67f: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 360.00 ETH + 3 priced tokens = $1,943,855
- Delay module 0x4daf550a: another Safe (2 of 4) can queue any transaction. It waits 28 days, in which the Safe can skip it.
- The module is a separate key set: changing this Safe's owners does not close it. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: USDC $1.39M, ETH $554k. `value.usd` doesn't count ASTEROID $10k. That price is DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC).
- The simulation writes test keys into the owner lists and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xdec0dede paid in $4k; the owners took out $91k. Four former owners count as owners. Of what it holds today, 14 to 52% is the owners' by three ways of counting. The rest came from other accounts, the most from 0xee7ae85f ($1.2M), 0x28c6c062 ($347k), 0xf89d7b9c ($230k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

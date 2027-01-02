---
id: gnosissafe-d2c3c49e-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can disable the module and change signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 2726171
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Disable the Allowance Module, or give it post-quantum delegates; then swap each owner for a post-quantum signer contract."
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
  call: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  fn: "getOwners()(address[])"
  is: ["0x7dc08a1bacef6c8cbc9234c65e146bf103e7a2ad", "0x17c87b3d975ffbba357f686c4b0c037e2d84da50", "0x0f924173a45249ae237375aeb0a75597b0a87c00"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x7dc08a1bacef6c8cbc9234c65e146bf103e7a2ad"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x17c87b3d975ffbba357f686c4b0c037e2d84da50"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x0f924173a45249ae237375aeb0a75597b0a87c00"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  fn: "nonce()(uint256)"
  is: 44
  says: "the Safe has run 44 transactions, so its owners act"
  for: [action, notes]
- id: module
  call: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [["0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"], "0x0000000000000000000000000000000000000001"]
  says: "one module is enabled, the Allowance Module"
  for: [what, action, notes]
- id: delegates
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0xeb37abe0000000000000000000000000d2c3c49e2a93917b5557d5b0ce81378b0b3b8eb900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000032"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000f924173a45249ae237375aeb0a75597b0a87c00"
  says: "every delegate the Allowance Module lists for this Safe"
  for: [what, notes]
- id: delegate-1
  code: "0x0f924173a45249ae237375aeb0a75597b0a87c00"
  is: empty
  says: "this delegate, also an owner, has no code: a plain key"
  for: [what, action, notes]
- id: allowance-1-eth
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9", "0x0f924173a45249ae237375aeb0a75597b0a87c00", "0x0000000000000000000000000000000000000000"]
  is: [50000000000000000000, 0, 10080, 29973342, 5]
  says: "0x0f924173 may send 50 ETH a week"
  for: [what, action, notes]
- id: allowance-1-usdc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9", "0x0f924173a45249ae237375aeb0a75597b0a87c00", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: [100000000000, 0, 1440, 29976318, 16]
  says: "0x0f924173 may send 100,000 USDC a day"
  for: [what, action, notes]
- id: allowance-1-eurc
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  fn: "getTokenAllowance(address,address,address)(uint256[5])"
  args: ["0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9", "0x0f924173a45249ae237375aeb0a75597b0a87c00", "0x1abaea1f7c830bd89acc67ec4af516284b1bc33c"]
  is: [100000000000, 0, 1440, 29975371, 5]
  says: "0x0f924173 may send 100,000 EURC a day"
  for: [what, action, notes]
- id: allowance-1-run
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000d2c3c49e2a93917b5557d5b0ce81378b0b3b8eb90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000002b5e3af16b1880000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f924173a45249ae237375aeb0a75597b0a87c0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0f924173a45249ae237375aeb0a75597b0a87c00"
  is: "0x"
  says: "that key alone sends 50 ETH of the Safe to a stranger"
  for: [what, notes]
- id: allowance-other
  call: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  data: "0x4515641a000000000000000000000000d2c3c49e2a93917b5557d5b0ce81378b0b3b8eb90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000002b5e3af16b1880000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f924173a45249ae237375aeb0a75597b0a87c0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "the same call from another account is refused"
  for: [what, notes]
- id: allowance-ecdsa
  source: "0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  file: AlowanceModule.sol
  line: 270
  has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"
  says: "a delegate's signature is recovered with ECDSA"
  for: [what, notes]
- id: module-off
  call: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  data: "0xe009cfde0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cfbfac74c26f8647cbdb8c5caf80bb5b32e43134"
  from: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  is: "0x"
  says: "the Safe can disable the module, on its owners' approval"
  for: [action, notes]
- id: no-guard
  storage: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"]
  is: 897647778418786711682
  says: "the Safe holds 898 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000030a95d8a87b65638820000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ede05fc462c43da8fb21d9b09788ff8420c01faa79ff482facad78532908315a253afdae35c18691a8d7d22a2d8e7a14b009e69e9899c8209370398e3c48797e1bb82b342bbe5073970d2960a6760e2d047e7225dfd5b69569e654b4117ab16a97300c6905d2ddf032ae1c593381a4c632001498807cd221a90b654ab38798ff391b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000030a95d8a87b65638820000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ede05fc462c43da8fb21d9b09788ff8420c01faa79ff482facad78532908315a253afdae35c18691a8d7d22a2d8e7a14b009e69e9899c8209370398e3c48797e1bb82b342bbe5073970d2960a6760e2d047e7225dfd5b69569e654b4117ab16a97300c6905d2ddf032ae1c593381a4c632001498807cd221a90b654ab38798ff391b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000030a95d8a87b65638820000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ede05fc462c43da8fb21d9b09788ff8420c01faa79ff482facad78532908315a253afdae35c18691a8d7d22a2d8e7a14b009e69e9899c8209370398e3c48797e1bb82b342bbe5073970d2960a6760e2d047e7225dfd5b69569e654b4117ab16a97300c6905d2ddf032ae1c593381a4c632001498807cd221a90b654ab38798ff391b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007dc08a1bacef6c8cbc9234c65e146bf103e7a2ad000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007dc08a1bacef6c8cbc9234c65e146bf103e7a2ad000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  note: "tools/verify_card.py, another model, from --prepare: getThreshold 2, three code-less owners, the Allowance Module delegate and limits, ecrecover in checkNSignatures and the run sending all 898 ETH settle it; owners 47-64%"
  claims: "e1cccc4836222bbe69377c1bf91d52339a7ec708a814658b602361ba1fab5d2f"
related: []
---

## What happens

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 898 ETH. One owner key can also send 50 ETH, 100,000 USDC and 100,000 EURC a week alone, through the Allowance Module.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9#readProxyContract) needs two of its three owners, none with code.
- In a simulation, two test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xd2c3c49e2a93917b5557d5b0ce81378b0b3b8eb9: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 897.65 ETH + 5 priced tokens = $2,726,171, of it $51,900 on deposit, net of debt
- The Allowance Module is a second way in, with one delegate (checks allowance-…). Swapping the owners leaves the delegates their limits. No guard is set.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: ETH $1.38M, EURC $925k, USDC $368k, reservoirUSDC $52k. `value.usd` doesn't count WLD $130k, uniswap3 WLD $12k, safesmmUSDC $10k. Those prices are DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC); a vault share is its rate times that price.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). Two owners paid in $2.7M and took out $939k, 0x0f924173 the most. 0x2c843033 paid in $252k, and gave an owner most of its ETH before that owner ran the Safe. No owner was ever removed. Of what it holds today, 47 to 64% is the owners' by three ways of counting. The rest came from other accounts, the most from 0xae2d4617 ($1.0M), 0x2744dfd9 ($500k), 0x267be1c1 ($441k); nothing shows whose it is. So part is the owners' own and part isn't shown to be.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

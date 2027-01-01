---
id: gnosissafe-8e03609e-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x8e03609ed680b237c7b6f8020472ca0687308b24"
  name: "GnosisSafe"
  project: api3
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8e03609ed680b237c7b6f8020472ca0687308b24#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 6315419
  whose: operator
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
  call: "0x8e03609ed680b237c7b6f8020472ca0687308b24"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x8e03609ed680b237c7b6f8020472ca0687308b24"
  fn: "getOwners()(address[])"
  is: ["0x09dea15d4e1f82787e181f23788dc3f4b3d3dae4", "0xa3647cff715457e34eb6a0c7c0fd24bd2b7f53ca", "0x642379ed64c6b65d8164075f2565bab6825d1214", "0xe0625a7b539090130f6edcdef208f6be129a6291", "0xbf0e96198628382a4644a985ea63ae19d53264d9"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x09dea15d4e1f82787e181f23788dc3f4b3d3dae4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xa3647cff715457e34eb6a0c7c0fd24bd2b7f53ca"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x642379ed64c6b65d8164075f2565bab6825d1214"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xe0625a7b539090130f6edcdef208f6be129a6291"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xbf0e96198628382a4644a985ea63ae19d53264d9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x8e03609ed680b237c7b6f8020472ca0687308b24"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x8e03609ed680b237c7b6f8020472ca0687308b24"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x8e03609ed680b237c7b6f8020472ca0687308b24"
  fn: "nonce()(uint256)"
  is: 485
  says: "the Safe has run 485 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x8e03609ed680b237c7b6f8020472ca0687308b24"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x8e03609ed680b237c7b6f8020472ca0687308b24"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8e03609ed680b237c7b6f8020472ca0687308b24"]
  is: 3288880925293260448373
  says: "the Safe holds 3,289 wstETH"
  for: [what, evidence-3]
- id: taken
  call: "0x8e03609ed680b237c7b6f8020472ca0687308b24"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000b24a644050f6d222750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c314d512beef44cad672b8d6a2ce41267727dbf67953ddd4a65c72dd674a77d6ae0e7537b32b010e7cc8030a6a5491a3b61c407055e0d86d7261600110f3aed05a1bccab967cf71bfe066892377dae2663ad615217718e6d0076e94be7c43ea43a8f40f73383b93a3a220352a7000f18250a0f05725681932c94b5690b50dcd35e691c02b1c08ef22847cb0735db272c2c6e3c2b56b3bc40b53d8bafbbe58a62a7ab4346cc873a2d7a8e8a02bec89d6397683d5bf9974f968c9a05ef6555719b9bf7d21b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8e03609ed680b237c7b6f8020472ca0687308b24":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the wstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8e03609ed680b237c7b6f8020472ca0687308b24"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000b24a644050f6d222750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c314d512beef44cad672b8d6a2ce41267727dbf67953ddd4a65c72dd674a77d6ae0e7537b32b010e7cc8030a6a5491a3b61c407055e0d86d7261600110f3aed05a1bccab967cf71bfe066892377dae2663ad615217718e6d0076e94be7c43ea43a8f40f73383b93a3a220352a7000f18250a0f05725681932c94b5690b50dcd35e691c02b1c08ef22847cb0735db272c2c6e3c2b56b3bc40b53d8bafbbe58a62a7ab4346cc873a2d7a8e8a02bec89d6397683d5bf9974f968c9a05ef6555719b9bf7d21b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x8e03609ed680b237c7b6f8020472ca0687308b24"
  data: "0x6a7612020000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000b24a644050f6d222750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c314d512beef44cad672b8d6a2ce41267727dbf67953ddd4a65c72dd674a77d6ae0e7537b32b010e7cc8030a6a5491a3b61c407055e0d86d7261600110f3aed05a1bccab967cf71bfe066892377dae2663ad615217718e6d0076e94be7c43ea43a8f40f73383b93a3a220352a7000f18250a0f05725681932c94b5690b50dcd35e691c02b1c08ef22847cb0735db272c2c6e3c2b56b3bc40b53d8bafbbe58a62a7ab4346cc873a2d7a8e8a02bec89d6397683d5bf9974f968c9a05ef6555719b9bf7d21b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8e03609ed680b237c7b6f8020472ca0687308b24":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x8e03609ed680b237c7b6f8020472ca0687308b24"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000009dea15d4e1f82787e181f23788dc3f4b3d3dae4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8e03609ed680b237c7b6f8020472ca0687308b24"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8e03609ed680b237c7b6f8020472ca0687308b24"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000009dea15d4e1f82787e181f23788dc3f4b3d3dae4000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b23a76a41860fed2f4b68c839094b66b62626d36/safe-cards/whose/group-2.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: named
  ref: "https://github.com/api3dao/api3-docs/blob/43f8646a344cbd17048cb651aa5f113d53a7a018/docs/dao/index.md#L39-L43"
  says: "API3's documentation says this Safe holds the DAO's assets other than API3"
  for: [project, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2d1cd-aac0-7078-b6f7-45cf135c1cca, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-5 Safe 1.3.0, five plain ECDSA owners, no module or guard; three test keys move all 3,289 wstETH; swapOwner and legacy 1271 selector hold; project api3 and whose operator backed by API3's docs (Vault) and who-paid."
  claims: "c872d154b4c2406747133bfe7bc49ca72c9d8be2bcfcd9d42d73e99fc185b7b3"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 3,289 wstETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x8e03609ed680b237c7b6f8020472ca0687308b24#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [wstETH](https://etherscan.io/address/0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0?a=0x8e03609ed680b237c7b6f8020472ca0687308b24) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x8e03609ed680b237c7b6f8020472ca0687308b24: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 3 priced tokens = $6,315,419
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: wstETH $6.32M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xe0625a7b paid in $9k; the owners took out $238k. 0xbbe0de97, a wallet contract tied to the owners, paid in $9.1M; where that came from isn't read, so it doesn't count as theirs. Five former owners count as owners. Of what it holds today, under 1% is shown to be the owners'. The rest came from other accounts, the most from 0xa742e1d1 ($2.4M), 0x0c403076 ($241k), 0xd2448737 ($182k). API3's documentation calls this Safe the Vault, which holds the DAO's assets other than API3, and 0xbbe0de97, which paid in $9.1M, the DAO's Agent (check named). So the money is read as API3's own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

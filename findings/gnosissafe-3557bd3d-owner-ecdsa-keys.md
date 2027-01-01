---
id: gnosissafe-3557bd3d-owner-ecdsa-keys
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
  address: "0x3557bd3d422300198719710cc3f00194e1c20a46"
  name: "GnosisSafe"
  project: tokenlon
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3557bd3d422300198719710cc3f00194e1c20a46#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 8856485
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
  call: "0x3557bd3d422300198719710cc3f00194e1c20a46"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x3557bd3d422300198719710cc3f00194e1c20a46"
  fn: "getOwners()(address[])"
  is: ["0xbdd9171211b3eb8b45158fd76d909cf79e0f121b", "0xc0fca595f60cc10a727932ad57817ccc468aad32", "0x636e1a283f753e347d7c64eb5cc12bc5314a82dd", "0xcc734cebf6bd685e1d74ac6b09bf2fca867d7791", "0xb9e29984fe50602e7a619662ebed4f90d93824c7"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xbdd9171211b3eb8b45158fd76d909cf79e0f121b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xc0fca595f60cc10a727932ad57817ccc468aad32"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x636e1a283f753e347d7c64eb5cc12bc5314a82dd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xcc734cebf6bd685e1d74ac6b09bf2fca867d7791"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xb9e29984fe50602e7a619662ebed4f90d93824c7"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x3557bd3d422300198719710cc3f00194e1c20a46"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x3557bd3d422300198719710cc3f00194e1c20a46"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x3557bd3d422300198719710cc3f00194e1c20a46"
  fn: "nonce()(uint256)"
  is: 113
  says: "the Safe has run 113 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x3557bd3d422300198719710cc3f00194e1c20a46"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x3557bd3d422300198719710cc3f00194e1c20a46"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3557bd3d422300198719710cc3f00194e1c20a46"]
  is: 8466009648118
  says: "the Safe holds 8,466,010 USDT"
  for: [what, evidence-3]
- id: taken
  call: "0x3557bd3d422300198719710cc3f00194e1c20a46"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000007b3257f6bf60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3613db306a03b740a5d7281526586a9d42cd1f727521e43e1442b72bc09cfb28a6cbd0f4cdcfa9d660576b7cad65c3e6c6b0b12633e93c33760e71117a4e75cf81caff91df5eb9ced220afda77cc27d012090312c178286cc6e0ca30c6610d50ac409943dbf3ac635f377059d6dbc0f535fc108da93625282da81a04688937823ff1bdd9f4104cbfbded86632b90f4ae92e458707bca0a685de67441c2ec22a0c169a1ca3dda9cc6b09824a97bc1c67244d04457054a5b09b8dd3651d07c56949b4dd1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3557bd3d422300198719710cc3f00194e1c20a46":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the USDT to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x3557bd3d422300198719710cc3f00194e1c20a46"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000007b3257f6bf60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3613db306a03b740a5d7281526586a9d42cd1f727521e43e1442b72bc09cfb28a6cbd0f4cdcfa9d660576b7cad65c3e6c6b0b12633e93c33760e71117a4e75cf81caff91df5eb9ced220afda77cc27d012090312c178286cc6e0ca30c6610d50ac409943dbf3ac635f377059d6dbc0f535fc108da93625282da81a04688937823ff1bdd9f4104cbfbded86632b90f4ae92e458707bca0a685de67441c2ec22a0c169a1ca3dda9cc6b09824a97bc1c67244d04457054a5b09b8dd3651d07c56949b4dd1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x3557bd3d422300198719710cc3f00194e1c20a46"
  data: "0x6a761202000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000007b3257f6bf60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3613db306a03b740a5d7281526586a9d42cd1f727521e43e1442b72bc09cfb28a6cbd0f4cdcfa9d660576b7cad65c3e6c6b0b12633e93c33760e71117a4e75cf81caff91df5eb9ced220afda77cc27d012090312c178286cc6e0ca30c6610d50ac409943dbf3ac635f377059d6dbc0f535fc108da93625282da81a04688937823ff1bdd9f4104cbfbded86632b90f4ae92e458707bca0a685de67441c2ec22a0c169a1ca3dda9cc6b09824a97bc1c67244d04457054a5b09b8dd3651d07c56949b4dd1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x3557bd3d422300198719710cc3f00194e1c20a46":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x3557bd3d422300198719710cc3f00194e1c20a46"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bdd9171211b3eb8b45158fd76d909cf79e0f121b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x3557bd3d422300198719710cc3f00194e1c20a46"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x3557bd3d422300198719710cc3f00194e1c20a46"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bdd9171211b3eb8b45158fd76d909cf79e0f121b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/62399901b084ac08a75fca6ae5a211261145f6b9/safe-cards/whose/group-1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: named
  ref: "https://github.com/consenlabs/tokenlon-contracts/blob/ada28eb58dc50cde59f87fcb97165a0a5c6655cd/financial-statements/2025_Q1.csv#L3"
  says: "Tokenlon's financial statement calls this Safe its community treasury"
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
  note: "tools/verify_card.py, another model, from --prepare: 3-of-5 Safe 1.3.0, five plain ECDSA owners, no module or guard; three test keys move all 8,466,010 USDT; swapOwner and legacy 1271 selector hold; project tokenlon and whose operator backed by Tokenlon's statement L3 and who-paid."
  claims: "ba45a7580379c0cdf887bcbcec5538a5ed2992f2f4cc2826b43a9ea0610f2e33"
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 8,466,010 USDT.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x3557bd3d422300198719710cc3f00194e1c20a46#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [USDT](https://etherscan.io/address/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x3557bd3d422300198719710cc3f00194e1c20a46) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x3557bd3d422300198719710cc3f00194e1c20a46: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 10 priced tokens = $8,856,485
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDT $8.46M, USDC $313k, WBTC $76k, UNI $3k, AAVE $2k, DAI $2k. `value.usd` doesn't count LON $1.27M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). The owner 0xcc734ceb paid in $1.4M; the owners took out nothing. 0x00738c1d, a wallet contract tied to the owners, paid in $5.2M; where that came from isn't read, so it doesn't count as theirs. Four former owners count as owners. Of what it holds today, 0 to 5% is shown to be the owners'. The rest came from other accounts, the most from 0x00738c1d ($5.2M), 0xa2550dd2 ($1.7M), 0x5041ed75 ($114k). Tokenlon's own financial statement calls this Safe the Tokenlon Community Treasury and lists the budget it pays out (check named). So the money is read as Tokenlon's own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

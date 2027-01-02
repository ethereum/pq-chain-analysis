---
id: gnosissafe-46f8e38c-owner-ecdsa-keys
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
  address: "0x46f8e38c34d72649b08fabeaab875826197be59f"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x46f8e38c34d72649b08fabeaab875826197be59f#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1288353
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
  call: "0x46f8e38c34d72649b08fabeaab875826197be59f"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x46f8e38c34d72649b08fabeaab875826197be59f"
  fn: "getOwners()(address[])"
  is: ["0x9320287a281eafad41ade6a4130b8b03a9b54543"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x9320287a281eafad41ade6a4130b8b03a9b54543"
  is: delegation
  says: "this owner has an EIP-7702 delegation; its ECDSA key still signs here"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x46f8e38c34d72649b08fabeaab875826197be59f"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x46f8e38c34d72649b08fabeaab875826197be59f"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x46f8e38c34d72649b08fabeaab875826197be59f"
  fn: "nonce()(uint256)"
  is: 5
  says: "the Safe has run 5 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x46f8e38c34d72649b08fabeaab875826197be59f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x46f8e38c34d72649b08fabeaab875826197be59f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x59cd1c87501baa753d0b5b5ab5d8416a45cd71db"
  fn: "balanceOf(address)(uint256)"
  args: ["0x46f8e38c34d72649b08fabeaab875826197be59f"]
  is: 1535759555320722790564
  says: "the Safe holds 1,536 spWETH"
  for: [what, evidence-3]
- id: taken
  call: "0x46f8e38c34d72649b08fabeaab875826197be59f"
  data: "0x6a76120200000000000000000000000059cd1c87501baa753d0b5b5ab5d8416a45cd71db0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000014d03c7eb0b9e326290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413032fe0a8c0834c682935006fc9295b2413c51202e35cc7fb56c83af02f8362257fa4286934fae9da7343d01e8ce2f07aa7293add40042100e2813731d2d6a321b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x46f8e38c34d72649b08fabeaab875826197be59f":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 384 of the spWETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x46f8e38c34d72649b08fabeaab875826197be59f"
  data: "0x6a76120200000000000000000000000059cd1c87501baa753d0b5b5ab5d8416a45cd71db0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000014d03c7eb0b9e326290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413032fe0a8c0834c682935006fc9295b2413c51202e35cc7fb56c83af02f8362257fa4286934fae9da7343d01e8ce2f07aa7293add40042100e2813731d2d6a321b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x46f8e38c34d72649b08fabeaab875826197be59f"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009320287a281eafad41ade6a4130b8b03a9b54543000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x46f8e38c34d72649b08fabeaab875826197be59f"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x46f8e38c34d72649b08fabeaab875826197be59f"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000009320287a281eafad41ade6a4130b8b03a9b54543000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x46f8e38c34d72649b08fabeaab875826197be59f"]
  is: [235449498034515, 106614247104378, 93517826224960, 8600, 8500, 1899244930290072889]
  says: "Spark counts $2.4M of this Safe's deposits and $1.1M of its debt"
  for: [what, justification, notes]
- id: owner-funded
  tx: "0xf2882f80052b0f13bac7b1a716ac2d18ee612e76117f64c0b2e42e0c61777fc2"
  to: "0x9320287a281eafad41ade6a4130b8b03a9b54543"
  ok: true
  says: "0x691cf5a1 sent the owner 0.1 ETH, which pays for its transactions"
  for: [notes, whose]
- id: vault-given
  tx: "0x1fbe76cc1609f587652f06086dedf99f0678ec1b150db3d17cfe1f7c1ed9cced"
  to: "0x8a2fc976e737692519f4af64d5650946e33f9582"
  ok: true
  says: "0x691cf5a1 then acted through its proxy 0x8a2fc976"
  for: [notes, whose]
- id: vault-to-owner
  logs: "0x5ef30b9986345249bc32d8928b7ee64de9435e39"
  topic: "0xfcafcc6800000000000000000000000000000000000000000000000000000000"
  topics: ["0x0000000000000000000000008a2fc976e737692519f4af64d5650946e33f9582", "0x0000000000000000000000000000000000000000000000000000000000005002", "0x0000000000000000000000009320287a281eafad41ade6a4130b8b03a9b54543"]
  from: 23449069
  to: 23449069
  count: 1
  says: "in that transaction the proxy gave Maker vault 20482 to the owner"
  for: [notes, whose]
- id: vault-to-safe
  logs: "0x5ef30b9986345249bc32d8928b7ee64de9435e39"
  topic: "0xfcafcc6800000000000000000000000000000000000000000000000000000000"
  topics: ["0x0000000000000000000000009320287a281eafad41ade6a4130b8b03a9b54543", "0x0000000000000000000000000000000000000000000000000000000000005002", "0x00000000000000000000000046f8e38c34d72649b08fabeaab875826197be59f"]
  from: 23449111
  to: 23449111
  count: 1
  says: "42 blocks later the owner gave the vault to the Safe"
  for: [notes, whose]
- id: owner-ran
  tx: "0x6a0ad58b670b3e70d35432c003d542b91e8073e84f31a86d981d6c651600da63"
  to: "0x46f8e38c34d72649b08fabeaab875826197be59f"
  ok: true
  says: "the owner ran the Safe later, in block 26,344,633"
  for: [notes, whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 31 checks re-ran ok: 1-of-1 Safe, a key with a 7702 delegation, 1,536 spWETH; its vault came from 0x691cf5a1, whose 0.1 ETH paid for every run of the Safe."
  claims: "36cfe3feb3444fcd35ada6f2c7f59d5d0ba5cb9b88d96a7f268d44a43fd86dd0"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $1,288,353 equals the value tool's figure at the block (was $0 without deposits); the on-deposit part matches; only value text and History changed."
  claims: "b389eaee4a45bba363cb9e583764626b248bfe696be765533f29e7c8a80a4010"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 1,536 spWETH, less the $1.1M it owes Spark.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x46f8e38c34d72649b08fabeaab875826197be59f#readProxyContract) needs its one owner, a key with an EIP-7702 delegation.
- In a simulation, one test key in the owner's place makes the Safe send 384 [spWETH](https://etherscan.io/address/0x59cd1c87501baa753d0b5b5ab5d8416a45cd71db?a=0x46f8e38c34d72649b08fabeaab875826197be59f) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x46f8e38c34d72649b08fabeaab875826197be59f: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $1,288,353, of it $1,288,353 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Spark counts $2.4M of deposits against $1.1M of debt, so $1.3M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here beyond the checks. The Safe's position came from Maker vault 20482. 0x691cf5a1 sent the owner 0.1 ETH, then its proxy gave the owner that vault, and the owner gave it to the Safe, all within 168 blocks. The owner later ran the Safe and added $140k in DAI against the debt. An account that funded a signer who then ran the Safe counts as an owner (census ruling on #6709). Nobody else paid in, so the money is read as the owner's own.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-31: `whose` set to operator: a payer funded a signer who then ran the Safe (#6753).
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).

---
id: gnosissafe-2eee0bab-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-5 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x2eee0babf7af64a21d77b8752c79329c6593d31c"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2eee0babf7af64a21d77b8752c79329c6593d31c#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3371452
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
  call: "0x2eee0babf7af64a21d77b8752c79329c6593d31c"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x2eee0babf7af64a21d77b8752c79329c6593d31c"
  fn: "getOwners()(address[])"
  is: ["0xf027b9dcd2d4c35bc98865d9e07096123d70db34", "0x938c3575eac1767e959f14d8514cdc9950379fcd", "0xe707e0bdd9b5d5b0335d479a3469252cca297d84", "0x2facb6b3dd394420dceae2c3c523dfbca7a63e66", "0x8ccec8cdb338b5ebf527688ae03959e5818f5a3b"]
  says: "the five owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xf027b9dcd2d4c35bc98865d9e07096123d70db34"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x938c3575eac1767e959f14d8514cdc9950379fcd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0xe707e0bdd9b5d5b0335d479a3469252cca297d84"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x2facb6b3dd394420dceae2c3c523dfbca7a63e66"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0x8ccec8cdb338b5ebf527688ae03959e5818f5a3b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x2eee0babf7af64a21d77b8752c79329c6593d31c"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x2eee0babf7af64a21d77b8752c79329c6593d31c"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x2eee0babf7af64a21d77b8752c79329c6593d31c"
  fn: "nonce()(uint256)"
  is: 9
  says: "the Safe has run 9 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x2eee0babf7af64a21d77b8752c79329c6593d31c"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x2eee0babf7af64a21d77b8752c79329c6593d31c"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x2eee0babf7af64a21d77b8752c79329c6593d31c"]
  is: 2189985422962335078047
  says: "the Safe holds 2,190 ETH"
  for: [what, evidence-3]
- id: taken
  call: "0x2eee0babf7af64a21d77b8752c79329c6593d31c"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000076b8272b24e992d69f00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3782b535295231530a8b91299d2e14759924a19d465248e1c5266657e8748b29b12b31cc1b4e9a0baba7689eec263956d980590d56708dc888821dd95f23d9c781c8f1600f670fc7a33c9fe8544e19ada00fdaa057b2030e8b5ac9f8c1d6a3631b603a6404bdfbdc9aa366764784eb883b417134345e675fd68073c8702a47587131b206739b767c2be229e8c0a133565b1dd95ccc57ab46ff1acfd0f732b8c882dce4efd04f6f1a26df69465fa4ab18d61849c5e89fb66f42decd4633ffff18d90bb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2eee0babf7af64a21d77b8752c79329c6593d31c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the ETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x2eee0babf7af64a21d77b8752c79329c6593d31c"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000076b8272b24e992d69f00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3782b535295231530a8b91299d2e14759924a19d465248e1c5266657e8748b29b12b31cc1b4e9a0baba7689eec263956d980590d56708dc888821dd95f23d9c781c8f1600f670fc7a33c9fe8544e19ada00fdaa057b2030e8b5ac9f8c1d6a3631b603a6404bdfbdc9aa366764784eb883b417134345e675fd68073c8702a47587131b206739b767c2be229e8c0a133565b1dd95ccc57ab46ff1acfd0f732b8c882dce4efd04f6f1a26df69465fa4ab18d61849c5e89fb66f42decd4633ffff18d90bb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x2eee0babf7af64a21d77b8752c79329c6593d31c"
  data: "0x6a761202000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000076b8272b24e992d69f00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3782b535295231530a8b91299d2e14759924a19d465248e1c5266657e8748b29b12b31cc1b4e9a0baba7689eec263956d980590d56708dc888821dd95f23d9c781c8f1600f670fc7a33c9fe8544e19ada00fdaa057b2030e8b5ac9f8c1d6a3631b603a6404bdfbdc9aa366764784eb883b417134345e675fd68073c8702a47587131b206739b767c2be229e8c0a133565b1dd95ccc57ab46ff1acfd0f732b8c882dce4efd04f6f1a26df69465fa4ab18d61849c5e89fb66f42decd4633ffff18d90bb1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x2eee0babf7af64a21d77b8752c79329c6593d31c":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x2eee0babf7af64a21d77b8752c79329c6593d31c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f027b9dcd2d4c35bc98865d9e07096123d70db34000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x2eee0babf7af64a21d77b8752c79329c6593d31c"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x2eee0babf7af64a21d77b8752c79329c6593d31c"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f027b9dcd2d4c35bc98865d9e07096123d70db34000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/12eb63b50c413315df3859f93c50e025d6c28290/safe-cards/whose/group-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe runs any transaction that three of its five owners sign. All five owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 2,190 ETH.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x2eee0babf7af64a21d77b8752c79329c6593d31c#readProxyContract) needs three of its five owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [ETH](https://etherscan.io/address/0x2eee0babf7af64a21d77b8752c79329c6593d31c) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x2eee0babf7af64a21d77b8752c79329c6593d31c: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 2,189.99 ETH + 1 priced token = $3,371,452
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: ETH $3.37M.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. One former owner counts as owner. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xc62cba8e ($3.1M), 0xf2fe9a7c ($1.3M), 0x7b8df0e0 ($230k). Nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).

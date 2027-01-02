---
id: gnosissafe-1825377e-owner-ecdsa-keys
format: 2
title: "Three forged owner keys can empty this 3-of-6 Safe"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x1825377ece03098f35951e9600cf3a3cf718bebf"
  name: "GnosisSafe"
  project: alchemix
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1825377ece03098f35951e9600cf3a3cf718bebf#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3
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
  call: "0x1825377ece03098f35951e9600cf3a3cf718bebf"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x1825377ece03098f35951e9600cf3a3cf718bebf"
  fn: "getOwners()(address[])"
  is: ["0xf0daaa720286868c8c7b235f450429c197cd579b", "0x5788f90196954a272347aee78c3b3f86f548d0a9", "0x22d77fc3b7e87bfd6d8ca57071cbfc71e8da5213", "0xffaa3cda4f169d33291dd9ddbea8578d1398430e", "0xf872703f1c8f93fa186869bac83bac5a0c87c3c8", "0xf2a980f072b14cf1b9b464f37fd5a95390f1064d"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0xf0daaa720286868c8c7b235f450429c197cd579b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x5788f90196954a272347aee78c3b3f86f548d0a9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x22d77fc3b7e87bfd6d8ca57071cbfc71e8da5213"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0xffaa3cda4f169d33291dd9ddbea8578d1398430e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xf872703f1c8f93fa186869bac83bac5a0c87c3c8"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xf2a980f072b14cf1b9b464f37fd5a95390f1064d"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x1825377ece03098f35951e9600cf3a3cf718bebf"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x1825377ece03098f35951e9600cf3a3cf718bebf"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x1825377ece03098f35951e9600cf3a3cf718bebf"
  fn: "nonce()(uint256)"
  is: 81
  says: "the Safe has run 81 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x1825377ece03098f35951e9600cf3a3cf718bebf"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x1825377ece03098f35951e9600cf3a3cf718bebf"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xbc6da0fe9ad5f3b0d58160288917aa56653660e9"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1825377ece03098f35951e9600cf3a3cf718bebf"]
  is: 2340744878550593727676715
  says: "the Safe holds 2,340,745 alUSD"
  for: [what, evidence-3]
- id: taken
  call: "0x1825377ece03098f35951e9600cf3a3cf718bebf"
  data: "0x6a761202000000000000000000000000bc6da0fe9ad5f3b0d58160288917aa56653660e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001efac08bc9be1a178c12b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c398daacd51f8c58104e128d887ed27afcb9715065c28ddf43a5cc423611e17c676ec55f6aa773376f3e5883dbd669dc3198de3738d74d9ece6b2eee9fb87537ab1b6d46be1118d07a8c4ff0ef1b6868a0881d6b1abb3d084b6442072a901cd07dde5525a9285e5c2b8fc383feb704c691ae12e88b3d9caba15f954a16e1697763ea1bd3d9219c0885b3b3554baf8a97d51533b950973cacc02868bb9b45722172685d5b455acfef8bddae50dbc829a93ad499f5917aa845e463ca57426c3b6453fae51b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1825377ece03098f35951e9600cf3a3cf718bebf":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x02070375f1c9c69daf9724b72d8e639d300cee89a64c8b7797e2fb1466b58980": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys set as owners, their signatures send all of the alUSD to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x1825377ece03098f35951e9600cf3a3cf718bebf"
  data: "0x6a761202000000000000000000000000bc6da0fe9ad5f3b0d58160288917aa56653660e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001efac08bc9be1a178c12b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c398daacd51f8c58104e128d887ed27afcb9715065c28ddf43a5cc423611e17c676ec55f6aa773376f3e5883dbd669dc3198de3738d74d9ece6b2eee9fb87537ab1b6d46be1118d07a8c4ff0ef1b6868a0881d6b1abb3d084b6442072a901cd07dde5525a9285e5c2b8fc383feb704c691ae12e88b3d9caba15f954a16e1697763ea1bd3d9219c0885b3b3554baf8a97d51533b950973cacc02868bb9b45722172685d5b455acfef8bddae50dbc829a93ad499f5917aa845e463ca57426c3b6453fae51b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0x1825377ece03098f35951e9600cf3a3cf718bebf"
  data: "0x6a761202000000000000000000000000bc6da0fe9ad5f3b0d58160288917aa56653660e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001efac08bc9be1a178c12b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c398daacd51f8c58104e128d887ed27afcb9715065c28ddf43a5cc423611e17c676ec55f6aa773376f3e5883dbd669dc3198de3738d74d9ece6b2eee9fb87537ab1b6d46be1118d07a8c4ff0ef1b6868a0881d6b1abb3d084b6442072a901cd07dde5525a9285e5c2b8fc383feb704c691ae12e88b3d9caba15f954a16e1697763ea1bd3d9219c0885b3b3554baf8a97d51533b950973cacc02868bb9b45722172685d5b455acfef8bddae50dbc829a93ad499f5917aa845e463ca57426c3b6453fae51b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x1825377ece03098f35951e9600cf3a3cf718bebf":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x1825377ece03098f35951e9600cf3a3cf718bebf"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f0daaa720286868c8c7b235f450429c197cd579b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x1825377ece03098f35951e9600cf3a3cf718bebf"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x1825377ece03098f35951e9600cf3a3cf718bebf"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f0daaa720286868c8c7b235f450429c197cd579b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e33bb63c8dfc13220aad2c2c45f211180ba7b9e6/safe-cards/whose/group-n3.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: shared-1
  call: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  fn: "getOwners()(address[])"
  is: ["0xc0cdb2ff3699de3c90beb7ec9f312a4b0dd9dbc1", "0xf0daaa720286868c8c7b235f450429c197cd579b", "0x5788f90196954a272347aee78c3b3f86f548d0a9", "0x22d77fc3b7e87bfd6d8ca57071cbfc71e8da5213", "0xf2a980f072b14cf1b9b464f37fd5a95390f1064d", "0xffaa3cda4f169d33291dd9ddbea8578d1398430e", "0xf872703f1c8f93fa186869bac83bac5a0c87c3c8"]
  says: "Safe 0xf56d6601 has six of the same owners"
  for: [what, notes]
- id: shared-1-need
  call: "0xf56d660138815fc5d7a06cd0e1630225e788293d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "and needs three signatures"
  for: [what, notes]
- id: named-by
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e33bb63c8dfc13220aad2c2c45f211180ba7b9e6/money-owners/named-safes.md"
  says: "Alchemix's treasury page lists this Safe as the operator of alUSD on Ethereum"
  for: [project, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [gnosissafe-f56d6601-vault-owner-keys]
---

## What happens

This Safe runs any transaction that three of its six owners sign. All six owners are ECDSA keys. A quantum attacker who derives three of them can take all it holds, above all 2,340,745 alUSD. Three of the same keys also open one more Safe.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x1825377ece03098f35951e9600cf3a3cf718bebf#readProxyContract) needs three of its six owners, none with code.
- In a simulation, three test keys in the owners' places make the Safe send all its [alUSD](https://etherscan.io/address/0xbc6da0fe9ad5f3b0d58160288917aa56653660e9?a=0x1825377ece03098f35951e9600cf3a3cf718bebf) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 3 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x1825377ece03098f35951e9600cf3a3cf718bebf: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 2 priced tokens = $3
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: 2,340,745 alUSD ($2.29M), 1,028,750 sd-FrxMsUSD-vault ($890k), 95,172 PLP-siUSD-7JAN2027 ($201k). The prices are DefiLlama's for the time of block 26,740,000 (2026-12-30 02:00 UTC). `value.usd` counts none of these: our tool has no price for them.
- Shared keys: one forgery of three keys reaches these Safes too, with holdings from our list of 1 January where they are on it: 0xf56d6601 (gnosissafe-f56d6601-vault-owner-keys).
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x9e2b6378, a wallet contract tied to the owners, paid in $9.3M; where that came from isn't read, so it doesn't count as theirs. No owner was ever removed. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0x9e2b6378 ($9.3M). Nothing shows whose that is.
- Alchemix's own treasury page lists this Safe among its market operators (named-by). Whether what it holds is the DAO's or backs alUSD isn't said there.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: what it holds outside our price list now has the number of tokens, and DefiLlama's price at the block's time (#7395).

---
id: gnosissafe-c730fed6-owner-ecdsa-keys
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
  address: "0xc730fed6c28c3fe74073d278e27aedac49cafe1d"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc730fed6c28c3fe74073d278e27aedac49cafe1d#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 157913893
  whose: mixed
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
  call: "0xc730fed6c28c3fe74073d278e27aedac49cafe1d"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xc730fed6c28c3fe74073d278e27aedac49cafe1d"
  fn: "getOwners()(address[])"
  is: ["0x25c60ea249854043410cf1ba40c69f6ccb813291"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x25c60ea249854043410cf1ba40c69f6ccb813291"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xc730fed6c28c3fe74073d278e27aedac49cafe1d"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xc730fed6c28c3fe74073d278e27aedac49cafe1d"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xc730fed6c28c3fe74073d278e27aedac49cafe1d"
  fn: "nonce()(uint256)"
  is: 18
  says: "the Safe has run 18 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xc730fed6c28c3fe74073d278e27aedac49cafe1d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xc730fed6c28c3fe74073d278e27aedac49cafe1d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x12b54025c112aa61face2cdb7118740875a566e9"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc730fed6c28c3fe74073d278e27aedac49cafe1d"]
  is: 135519812743872299706313
  says: "the Safe holds 135,520 spwstETH"
  for: [what, evidence-3]
- id: taken
  call: "0xc730fed6c28c3fe74073d278e27aedac49cafe1d"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000e59459a3de7d5f453e400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004106471a90ed9eece6b6811a95f6850fc1bc26b570fd30412d5e6adbd835e0a3996c680cadacb56d730f61f39b17e22853c307069bd172bba9e1594e0f19baeb151c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xc730fed6c28c3fe74073d278e27aedac49cafe1d":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 67,760 of the spwstETH to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xc730fed6c28c3fe74073d278e27aedac49cafe1d"
  data: "0x6a76120200000000000000000000000012b54025c112aa61face2cdb7118740875a566e90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000e59459a3de7d5f453e400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004106471a90ed9eece6b6811a95f6850fc1bc26b570fd30412d5e6adbd835e0a3996c680cadacb56d730f61f39b17e22853c307069bd172bba9e1594e0f19baeb151c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xc730fed6c28c3fe74073d278e27aedac49cafe1d"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000025c60ea249854043410cf1ba40c69f6ccb813291000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xc730fed6c28c3fe74073d278e27aedac49cafe1d"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xc730fed6c28c3fe74073d278e27aedac49cafe1d"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000025c60ea249854043410cf1ba40c69f6ccb813291000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-spark
  call: "0xc13e21b648a5ee794902342038ff3adab66be987"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0xc730fed6c28c3fe74073d278e27aedac49cafe1d"]
  is: [26039374644849412, 10181717620295396, 11430963334929616, 8400, 8300, 2148269625752881148]
  says: "Spark counts $260.4M of this Safe's deposits and $101.8M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner-1
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000025c60ea249854043410cf1ba40c69f6ccb813291", "0x000000000000000000000000c730fed6c28c3fe74073d278e27aedac49cafe1d"]
  from: 26580030
  to: 26580030
  min: 1
  has: "00000000000000000000000000000000000000000000065a4da25e18eb651000"
  says: "owner 0x25c60ea2 paid 30,000 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-2
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000025c60ea249854043410cf1ba40c69f6ccb813291", "0x000000000000000000000000c730fed6c28c3fe74073d278e27aedac49cafe1d"]
  from: 26579941
  to: 26579941
  min: 1
  has: "00000000000000000000000000000000000000000000065a4da25e18eb651000"
  says: "owner 0x25c60ea2 paid 30,000 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-3
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000025c60ea249854043410cf1ba40c69f6ccb813291", "0x000000000000000000000000c730fed6c28c3fe74073d278e27aedac49cafe1d"]
  from: 26579886
  to: 26579886
  min: 1
  has: "00000000000000000000000000000000000000000000065a4da25d3016c00000"
  says: "owner 0x25c60ea2 paid 30,000 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-4
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000025c60ea249854043410cf1ba40c69f6ccb813291", "0x000000000000000000000000c730fed6c28c3fe74073d278e27aedac49cafe1d"]
  from: 26579856
  to: 26579856
  min: 1
  has: "00000000000000000000000000000000000000000000054b40b1f93b92451000"
  says: "owner 0x25c60ea2 paid 25,000 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-5
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000025c60ea249854043410cf1ba40c69f6ccb813291", "0x000000000000000000000000c730fed6c28c3fe74073d278e27aedac49cafe1d"]
  from: 26579831
  to: 26579831
  min: 1
  has: "0000000000000000000000000000000000000000000002a1baa638092288881e"
  says: "owner 0x25c60ea2 paid 12,428 wstETH into the Safe"
  for: [whose, notes]
- id: paid-by-owner-6
  logs: "0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000025c60ea249854043410cf1ba40c69f6ccb813291", "0x000000000000000000000000c730fed6c28c3fe74073d278e27aedac49cafe1d"]
  from: 26643878
  to: 26643878
  min: 1
  has: "0000000000000000000000000000000000000000000001b13b2dd2fb636f622a"
  says: "owner 0x25c60ea2 paid 7,992 wstETH into the Safe"
  for: [whose, notes]
- id: money-came-from
  tx: "0x5992e0313b1858cb2663b92a271d4bcc41283fa040a744eb539d34419ae46eed"
  to: "0x25c60ea249854043410cf1ba40c69f6ccb813291"
  ok: true
  says: "0x7d6149ad sent 1.00 ETH to owner 0x25c60ea2 with this transaction"
  for: [whose, notes]
- id: ran-after
  tx: "0x1e055fcf05cd65be76a5bb5f84a3eadcd65f5d7f76b08b832619dedfd5a96da1"
  to: "0xc730fed6c28c3fe74073d278e27aedac49cafe1d"
  ok: true
  says: "owner 0x25c60ea2 ran a transaction of the Safe after that"
  for: [whose, notes]
- id: bridge-senders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b5384d05d3e6ac89e169eeed7aaef2f1ce9d591e/safe-owner-payments/bridge-senders/README.md"
  says: "a payer that isn't tied to the owner, and the owner's share without it"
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
  claims: "ce3b6c72b99ad648bcf90156636771b200389cabb854fc7fb343d0daa781295a"
- who: "skylenet:T-01a2d429-d68c-7129-a179-f179f9a76da9, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 34 checks re-ran ok, the record link opened: 1-of-1 Safe, one plain key, no module; whose mixed at 94% without the untied $15.3M; value $157,913,893 with deposits."
  claims: "676173ac60b56416c406c0c472604e8463969ea8f91e92cce861f9850cfff746"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 135,520 spwstETH, less the $101.8M it owes Spark.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xc730fed6c28c3fe74073d278e27aedac49cafe1d#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 67,760 [spwstETH](https://etherscan.io/address/0x12b54025c112aa61face2cdb7118740875a566e9?a=0xc730fed6c28c3fe74073d278e27aedac49cafe1d) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.00 ETH + 1 priced token = $157,913,893, all of it on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the Safe's deposits in Aave, Spark and large vaults, net of debt.
- Spark counts $260.4M of deposits against $101.8M of debt, so $158.6M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: owner 0x25c60ea2 paid in 135,420 wstETH (checks paid-by-owner). The money had just come to owner 0x25c60ea2 from 0x7d6149ad, which also sent it ETH (check money-came-from) before that owner ran the Safe (check ran-after). At the block's prices that is worth about $257.3M, more than the $158.6M the Safe holds, net of its debt. About $101.5M left again after the first of these payments, by a count of all its transfers; the rest covers 90% of the balance or more. But 7,992 wstETH ($15.3M) had just come from 0x4004c724, a plain account that nothing ties to the owner (bridge-senders). Without it, the owner's share is 94% by each of three counts. So part is the owner's own and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` settled from the owners' own payments, by the census's test on #6632.
- 2026-12-30: `whose` counted again: money that left later is taken off, and where the owner's payment came from is checked (#6709).
- 2026-12-30: #6683: confirmed by a second reader (not the finder): every fact and check re-read at the block at the new text; whose read under the census's ruling of 17:10 on #6709, with nothing on the card or on chain against it; MEDIUM stands.
- 2027-01-02: `whose` from operator to mixed: the payers behind the owner's money were read again (#6677). `value.usd` now counts deposits.

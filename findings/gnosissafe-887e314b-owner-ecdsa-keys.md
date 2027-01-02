---
id: gnosissafe-887e314b-owner-ecdsa-keys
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
  address: "0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x887e314bc54fd8e3fdebbbce302daeddfb418c2b#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1230556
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
  call: "0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one owner approval runs a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"
  fn: "getOwners()(address[])"
  is: ["0x2d966e07ec3e401dea06c21331f109917af8df90"]
  says: "the one owner"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x2d966e07ec3e401dea06c21331f109917af8df90"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"
  fn: "nonce()(uint256)"
  is: 203
  says: "the Safe has run 203 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"]
  is: 1815612079693
  says: "the Safe holds 1,815,612 aEthUSDC"
  for: [what, evidence-3]
- id: taken
  call: "0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000d35d74df260000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411ca38ecb5e7bec9c65b4c4545bd9a61978a292249a8e421be8f7faccd4b17e5648d1732c4813dcf1803d88ea6a4bee95d8131afc8fca5c346946d806f0ccd7851c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x887e314bc54fd8e3fdebbbce302daeddfb418c2b":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with one test key set as owner, its signature sends 907,806 of the aEthUSDC to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"
  data: "0x6a76120200000000000000000000000098c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000d35d74df260000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411ca38ecb5e7bec9c65b4c4545bd9a61978a292249a8e421be8f7faccd4b17e5648d1732c4813dcf1803d88ea6a4bee95d8131afc8fca5c346946d806f0ccd7851c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: swap-run
  call: "0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002d966e07ec3e401dea06c21331f109917af8df90000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000002d966e07ec3e401dea06c21331f109917af8df90000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: debt-aave
  call: "0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2"
  fn: "getUserAccountData(address)(uint256,uint256,uint256,uint256,uint256,uint256)"
  args: ["0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"]
  is: [193180255090471, 70157921197842, 0, 7842, 489, 2159377911096424669]
  says: "Aave counts $1.9M of this Safe's deposits and $0.7M of its debt"
  for: [what, justification, notes]
- id: paid-by-owner
  logs: "0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000002d966e07ec3e401dea06c21331f109917af8df90", "0x000000000000000000000000887e314bc54fd8e3fdebbbce302daeddfb418c2b"]
  from: 22270983
  to: 22270983
  min: 1
  has: "00000000000000000000000000000000000000000000001165fdfb508ae3e171"
  says: "owner 0x2d966e07 paid 321 aEthWETH into the Safe"
  for: [whose, notes]
- id: came-from-outside
  tx: "0x0b2533c82fd94f04197ea08b17fba3815e88b3f4632350893d7bc852a1dfe825"
  to: "0x2d966e07ec3e401dea06c21331f109917af8df90"
  ok: true
  says: "0x3bedf712 paid owner 0x2d966e07 57.07 ETH"
  for: [whose, notes]
- id: passed-on
  tx: "0x711e02053745076fe394baad32a31c33901455ace00d2c03a9269d0a4134daeb"
  to: "0x887e314bc54fd8e3fdebbbce302daeddfb418c2b"
  ok: true
  says: "18 blocks later the owner paid 57 ETH into the Safe"
  for: [whose, notes]
- id: held-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/98167a8c6cc62f9a84cdd898d841d091996e0f12/safe-owner-payments/held-today/through-owners/shares.tsv"
  says: "the owners' share of what this Safe holds now: 91.6%, 91.5% and 91.6%"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 1-of-1 Safe, plain key, no module/guard; take, refused, swap-run ok. Aave $1.93M/$0.70M matches. `operator`: owners paid in $1.6M, took out $658k, no other payer (index). MEDIUM."
  claims: "5dce780bc13e652823c9301b3231a84455f9dac46a2661d019c39bd7c513294a"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mixed holds: 0x3bedf712 relayed 57+38 ETH from exchange-like accounts to the owner, who paid it in 18 blocks later; owners, 1.3.0 selector, holdings and Aave debt verified."
  claims: "7ca72a994ab6a5616d9ba3e30dee4c09c800a409e3251f0d9aa451201401542b"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sentence matches through-owners/shares.tsv (0.9165/0.9145/0.9165 = 91.6, 91.5, 91.6%; pass-through $145,255); untied 8.4% under all three, so mixed holds; the checks pass."
  claims: "03a83cbf459bf6c6765e0bef02460b2ec3c00f90b3f368bdeb25d0aeee88020a"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: value.usd $1,230,556 equals the value tool's figure at the block (was $85 without deposits); the on-deposit part matches; only value text and History changed."
  claims: "1c111175c25c30bdebcde2c14c38b49eb72d554da7dc0b3c528c1fd277446b85"
related: []
---

## What happens

This Safe runs any transaction that its one owner signs, and that owner is an ECDSA key. A quantum attacker who derives that key can take what it holds, above all 1,815,612 aEthUSDC, less the $0.7M it owes Aave.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0x887e314bc54fd8e3fdebbbce302daeddfb418c2b#readProxyContract) needs its one owner, a plain key.
- In a simulation, one test key in the owner's place makes the Safe send 907,806 [aEthUSDC](https://etherscan.io/address/0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c?a=0x887e314bc54fd8e3fdebbbce302daeddfb418c2b) to a stranger; with its real owner it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 1 valid owner approval, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 171 bytes
- Safe proxy: slot 0 at block 26,738,500 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- owner() and admin() at block 26,738,500: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x887e314bc54fd8e3fdebbbce302daeddfb418c2b: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,738,500: 0.06 ETH + 3 priced tokens = $1,230,556, of it $1,230,471 on deposit, net of debt
- No module and no guard at the block, so no other key set moves the money.
- `value.usd` counts ETH, the tokens our tool prices and the deposits in Aave, Spark and large vaults, net of debt.
- Aave counts $1.9M of deposits against $0.7M of debt, so $1.2M there is the Safe's own.
- The simulation writes test keys into the owner list and changes nothing else. A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave.
- Whose money: read from an index of the chain up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and about 280 tokens. The owners' accounts paid in $1.6M and took out $658k. $145k of what they paid in had come to an owner within a week before from 0x3bedf712, which gave no owner most of its ETH apart from that money, so nothing shows whose that part is (checks came-from-outside, passed-on). No other account paid in. Of what it holds now, 91.6%, 91.5% and 91.6% is the owners', by three accountings: in proportion, newest money first, and owners' withdrawals from their own part (held-today). So part is the owners' own (check paid-by-owner) and part isn't shown to be.

### History

- 2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).
- 2026-12-30: `whose` read from the Safe's whole life, by the census's ruling on #6709.
- 2026-12-31: `whose` kept, amounts recounted: payers read again by full address, equal payments each counted (#6709).
- 2026-12-31: `whose` from operator to mixed: part of what an owner paid in was others' money passing through (#6921).
- 2027-01-01: the owners' share of today's holdings added, by the census's rulings on #6921; `mixed` stands.
- 2027-01-02: `value.usd` now counts deposits, net of debt (#6905).

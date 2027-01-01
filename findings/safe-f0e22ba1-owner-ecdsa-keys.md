---
id: safe-f0e22ba1-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-6 Safe"
status: confirmed
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a"
  name: "Safe"
  project: sky
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3539605
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: checked
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 172
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: exec
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 203
  has: success = execute(to, value, data, operation,
  says: execTransaction then executes any call with any value
  for: [what, justification]
- id: ecdsa
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an ordinary signature slot is recovered with ECDSA
  for: [what, evidence-1, justification]
- id: owner-match
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: the recovered address only has to be a current owner; the owner's account is not asked
  for: [what, evidence-1, justification]
- id: legacy-1271
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a contract owner is asked through isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: legacy-magic
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the answer expected is the legacy magic 0x20c13b0b
  for: [action, notes]
- id: legacy-bytecode
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 6320c13b0b
  says: the singleton pushes the legacy selector 0x20c13b0b
  for: [action, notes]
- id: no-final-1271
  bytecode: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton
  for: [action, notes]
- id: swap
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized
  says: swapOwner replaces an owner, through a call by the Safe itself
  for: [action, justification]
- id: swap-set
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for: [action]
- id: self-call
  source: '0x41675c099f32341bf84bfc5382af534df5c7461a'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: owner changes need a Safe transaction, so its owners have to approve them
  for: [action, justification]
- id: threshold
  call: "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a"
  fn: "getOwners()(address[])"
  is: ["0x99c620de668ab4c12229930f7f899c710595d055", "0xf65475e74c1ed6d004d5240b06e3088724dfda5d", "0x5180ab7911366ce29a071d797ef7b237da2a0c2c", "0x0a297cce576b3d602ef69b57e98041964172386a", "0xe7c5d3b0417d0208c16bd172ef2f5d2ad59c776e", "0xc581a54f3ed1baf27ba86904e6649ff41ee8c163"]
  says: "the six owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x99c620de668ab4c12229930f7f899c710595d055"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0xf65475e74c1ed6d004d5240b06e3088724dfda5d"
  is: contract
  says: "this owner is itself a Safe"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x5180ab7911366ce29a071d797ef7b237da2a0c2c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-4
  code: "0x0a297cce576b3d602ef69b57e98041964172386a"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-5
  code: "0xe7c5d3b0417d0208c16bd172ef2f5d2ad59c776e"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-6
  code: "0xc581a54f3ed1baf27ba86904e6649ff41ee8c163"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2-need
  call: "0xf65475e74c1ed6d004d5240b06e3088724dfda5d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the signatures that Safe needs"
  for: [action, notes]
- id: version
  call: "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a"
  fn: "VERSION()(string)"
  is: "1.4.1"
  says: "the Safe runs version 1.4.1"
  for: [notes]
- id: singleton
  storage: "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a"
  fn: "nonce()(uint256)"
  is: 285
  says: "the Safe has run 285 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0xdc035d45d973e3ec169d2276ddab16f1e407384f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a"]
  is: 2599698881305700290236052
  says: "the Safe holds 2,599,699 USDS"
  for: [what, evidence-3]
- id: taken
  call: "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000022681f570608b055b8e94000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082afff73934b3ae34222ae7bf084b99f59ddd2a1cd7a27cefc72c883d73d10b39c15754ba60f61e413a85681a6d2c6c49fb704527ca7c3c85181beeacbfd65f6351bed4b9fd55a7dea2c8c75b8ccbce0c453bfd8a40738f2fe10fc7904c21ccc0d750fcefddc65939094df918691f614cea630c9897d0a579717e83ebab4d02b75251b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the USDS to a stranger"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000022681f570608b055b8e94000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082afff73934b3ae34222ae7bf084b99f59ddd2a1cd7a27cefc72c883d73d10b39c15754ba60f61e413a85681a6d2c6c49fb704527ca7c3c85181beeacbfd65f6351bed4b9fd55a7dea2c8c75b8ccbce0c453bfd8a40738f2fe10fc7904c21ccc0d750fcefddc65939094df918691f614cea630c9897d0a579717e83ebab4d02b75251b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [evidence-3, notes]
- id: one-short
  call: "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a"
  data: "0x6a761202000000000000000000000000dc035d45d973e3ec169d2276ddab16f1e407384f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000022681f570608b055b8e94000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082afff73934b3ae34222ae7bf084b99f59ddd2a1cd7a27cefc72c883d73d10b39c15754ba60f61e413a85681a6d2c6c49fb704527ca7c3c85181beeacbfd65f6351bed4b9fd55a7dea2c8c75b8ccbce0c453bfd8a40738f2fe10fc7904c21ccc0d750fcefddc65939094df918691f614cea630c9897d0a579717e83ebab4d02b75251b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000099c620de668ab4c12229930f7f899c710595d055000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000099c620de668ab4c12229930f7f899c710595d055000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/12eb63b50c413315df3859f93c50e025d6c28290/safe-cards/whose/group-5.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: named
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/a3fcfb2e307ce1bbcee8100df6e04c66f7f3f721/money-owners/project-pages/sky.md"
  says: "Sky's own page names this Safe as the Sky Frontier Foundation's operational multisig (a dated copy)"
  for: [project, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: 2-of-6 Safe, five plain keys, no module or guard; two test keys send all 2.6M USDS, one or the real owners revert GS026; Sky's page at a3fcfb2e names it the foundation's ops multisig"
  claims: "c61a1bddd8f6d861e2bfac1eaef13f964acc30e6e66c7ab6f17ed8cfc90c575c"
related: []
---

## What happens

This Safe runs any transaction that two of its six owners sign. Five owners are ECDSA keys, and one is itself a Safe. A quantum attacker who derives two of them can take all it holds, above all 2,599,699 USDS.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a#readProxyContract) needs two of its six owners; five are keys and one is itself a Safe.
- In a simulation, two test keys in the owners' places make the Safe send all its [USDS](https://etherscan.io/address/0xdc035d45d973e3ec169d2276ddab16f1e407384f?a=0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a) to a stranger; with its real owners it refuses the same call.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a: not verified; Etherscan shows only a Similar Match of 0xdab5dc22350f9a6aff03cf3d9341aad0ba42d2a6, a lead
- Sourcify for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,740,000: 10.05 ETH + 4 priced tokens = $3,539,605
- An owner that is itself a Safe is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts, at the block's prices: USDS $2.60M, USDC $925k, ETH $15k.
- The simulation writes test keys into the owner list and changes nothing else.
- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). No owner paid in. 0x3c5142f2, a wallet contract tied to the owners, paid in $747k; where that came from isn't read, so it doesn't count as theirs. Two former owners count as owners. Of what it holds today, none is shown to be the owners'. The rest came from other accounts, the most from 0xca5183fb ($90.7M), 0x767e06d0 ($4.7M), 0x3c5142f2 ($747k). Sky's own page calls this Safe the Sky Frontier Foundation's operational multisig, "used for day-to-day foundation expenses", and 0xca5183fb, which paid in the most, the foundation's primary treasury (check named). So the money is read as the foundation's own.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-01: the team's name rests on Sky's own page now, not on a third party's list (#6677).
- 2027-01-01: confirmed for #7346; its name and code read with a working source lookup, and its team from the copy of Sky's own page.

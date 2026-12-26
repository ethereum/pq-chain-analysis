---
id: hometoken-368306eb-fixed-signer
format: 2
title: SwapMatic bridge mints stop for good once its one validator takes real code
status: candidate
severity: CRITICAL
justification: Users can't make the validator vouch; once it takes real code, returns here stop and nothing can
  replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x368306eb52c8313fd398418c8220ddd560940e68'
  name: HomeToken
  code: verified
  code_url: https://etherscan.io/address/0x368306eb52c8313fd398418c8220ddd560940e68#code
  copies: 1
  upgradeable: 'no'
  admin: '0xee2a7b2c72217f6ebf0401dabb407c7a600d910f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: 'Keep the validator account free of real code: no function can replace it, so migrating it ends every return
  to this chain.'
evidence_level: source
checks:
- id: exit
  source: '0x368306eb52c8313fd398418c8220ddd560940e68'
  file: HomeToken.sol
  lines:
  - 516
  - 525
  has: address[] memory recovered = recoverAddresses(hash, _signatures);
  says: exit recovers the signers and requires verifyValidators before minting
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x368306eb52c8313fd398418c8220ddd560940e68'
  file: HomeToken.sol
  line: 409
  has: addresses[i] = ecrecover(_hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - what
- id: verify
  source: '0x368306eb52c8313fd398418c8220ddd560940e68'
  file: HomeToken.sol
  lines:
  - 531
  - 539
  has: if(validators[i] != recovered[i]) {
  says: each recovered address must equal the stored validator at the same position
  for:
  - action
  - evidence-1
  - justification
  - what
- id: len
  source: '0x368306eb52c8313fd398418c8220ddd560940e68'
  file: HomeToken.sol
  line: 532
  has: require(recovered.length == validators.length
  says: every validator in the list must sign
  for:
  - what
- id: add
  source: '0x368306eb52c8313fd398418c8220ddd560940e68'
  file: HomeToken.sol
  lines:
  - 503
  - 505
  has: validators.push(_validator);
  says: the owner can only append a validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mintcaller
  source: '0x368306eb52c8313fd398418c8220ddd560940e68'
  file: HomeToken.sol
  line: 522
  has: mint(msg.sender, _amount);
  says: exit mints the tokens to the user who calls it
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: v0
  call: '0x368306eb52c8313fd398418c8220ddd560940e68'
  fn: validators(uint256)(address)
  args:
  - 0
  is: '0xee2a7b2c72217f6ebf0401dabb407c7a600d910f'
  says: the first validator is 0xee2a7b2c
  for:
  - action
  - what
- id: vlen
  storage: '0x368306eb52c8313fd398418c8220ddd560940e68'
  slot: 4
  is: 1
  says: the validators array has one entry
  for:
  - justification
  - what
- id: owner
  call: '0x368306eb52c8313fd398418c8220ddd560940e68'
  fn: owner()(address)
  is: '0xee2a7b2c72217f6ebf0401dabb407c7a600d910f'
  says: the owner is the same account as the validator
  for:
  - action
  - what
- id: eoa
  code: '0xee2a7b2c72217f6ebf0401dabb407c7a600d910f'
  is: empty
  says: the validator account has no code at the block
  for:
  - what
- id: live
  nonce: '0xee2a7b2c72217f6ebf0401dabb407c7a600d910f'
  min: 4036
  says: the validator key has sent 4,036 transactions
  for:
  - what
- id: sup
  call: '0x368306eb52c8313fd398418c8220ddd560940e68'
  fn: totalSupply()(uint256)
  is: '99999737743163500027758984'
  says: total supply at the block
  for:
  - what
- id: foreign
  code: '0x820fe232433248732749c039ebca0d43588ad06d'
  is: empty
  says: the paired contract has no code on Ethereum
  for:
  - notes
- id: no1271
  selector: '0x368306eb52c8313fd398418c8220ddd560940e68'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: no1271old
  selector: '0x368306eb52c8313fd398418c8220ddd560940e68'
  fn: isValidSignature(bytes,bytes)(bytes4)
  absent: true
  says: no legacy ERC-1271 selector in the runtime code
  for:
  - notes
- id: sup13
  call: '0x368306eb52c8313fd398418c8220ddd560940e68'
  fn: totalSupply()(uint256)
  is: '99999737743163500027758984'
  at: 13000000
  says: the supply at block 13,000,000
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-368306eb, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row (also its author)
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Author and refuter agree: CRITICAL candidate, dormant; which chain holds the paired contract
    is open.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exit mints only if the recovered signers equal the one stored validator; addValidator only appends; supply is the same at block 13,000,000; the paired chain is left as a question"
  claims: "399ff3cc976920afe2b4067960ace78fade1a02f6ba22465b80a0e5e81e26d5d"
related: []
---

## What happens

This bridge token mints to whoever calls exit, but only when the signatures match its validator list exactly. The list holds one ordinary key, also the owner. Users cannot make that key vouch, and no function replaces it. Its supply is unchanged since August 2021, but nothing closes the bridge.

## Evidence

- [exit](https://etherscan.io/address/0x368306eb52c8313fd398418c8220ddd560940e68#code) mints to the caller only if every recovered signer equals the stored validator at the same position.
- [addValidator](https://etherscan.io/address/0x368306eb52c8313fd398418c8220ddd560940e68#code) only appends to the list; no function removes or replaces a validator.

## Reviewer notes

### Mechanism

exit (HomeToken.sol lines 516-525) hashes the foreign transaction, the paired contract and the amount with msg.sender, recovers one address per 65-byte signature with ecrecover (recoverAddresses, line 409), and requires verifyValidators (lines 531-539): the number of signatures equals validators.length and each recovered address equals validators[i]. It then mints the amount to msg.sender (line 522); mint is internal and called nowhere else. validators is set only by addValidator (onlyOwner, lines 503-505), which pushes. At the block the list has one entry, validators[0] = 0xee2a7b2c72217f6ebf0401dabb407c7a600d910f, which is also owner(), has no code and has sent 4,036 transactions. If that account takes real code, ecrecover returns nothing for it under EIP-8151, validators[0] never matches again, and adding validators only lengthens the list that must all sign. The contract is not upgradeable. The user who sends exit cannot make the validator's code vouch in that transaction. Total supply is the same at blocks 13,000,000 and 26,438,999: no net mint or burn since August 2021. exit and enter have no pause or end, so the bridge is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a validator with code: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b, and verifyValidators compares recovered addresses only (lines 531-539).
- Ruled out: a direct path to mint: mint is internal and exit (line 522) is its only caller; the owner has no mint function.
- Ruled out: the validator relaying itself: a migrated validator could vouch and send exit for a hash bound to its own address, then pass the tokens on; that is the signer choosing to pay, not something users can count on.
- Ruled out: a gas fault: recoverAddresses uses the ecrecover builtin, which forwards all gas, so nothing fails under the change with nobody migrating.

### Questions

- On which chain does the paired contract 0x820fe232433248732749c039ebca0d43588ad06d run (it has no code on Ethereum), and does it hold or burn the tokens users send back to this chain? That decides whose funds lock if the validator migrates.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.

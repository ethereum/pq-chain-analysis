---
id: floorrelay-1ff0fb56-fixed-signer
format: 2
title: Floor attestations fail if the relay's fixed attester key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, borrowers lose the attested price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50'
  name: FloorRelay
  code: verified
  code_url: https://etherscan.io/address/0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Have consumers such as PawnShop switch to a new relay before the IdentityMD attester key moves its account
  to real code.
evidence_level: source
checks:
- id: relay-recover
  source: '0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50'
  file: src/FloorRelay.sol
  lines:
  - 58
  - 60
  has: 'recovered == IMD_ATTESTER ? bytes4(0x1626ba7e) : bytes4(0xffffffff)'
  says: the signature is recovered with ECDSA and accepted only if it equals the constant key
  for:
  - evidence-1
  - justification
  - what
- id: relay-key
  source: '0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50'
  file: src/FloorRelay.sol
  line: 11
  has: address internal constant IMD_ATTESTER = 0x5598Aa9146215Bc13eb26f2c692Ad1461Fd32982;
  says: the attester key is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nosetter
  source: '0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50'
  file: src/FloorRelay.sol
  line: 9
  has: No owner, storage, constructor arguments or other entry points.
  says: the contract has no owner, storage or other function to change the key
  for:
  - justification
  - what
- id: imd
  source: '0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50'
  file: src/FloorRelay.sol
  line: 7
  has: Immutable ERC-1271 adapter for IdentityMD answers
  says: the relay adapts IdentityMD oracle answers
  for:
  - action
  - what
- id: key-bytes
  bytecode: '0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50'
  has: 735598aa9146215bc13eb26f2c692ad1461fd32982
  says: the deployed code pushes the constant attester key
  for:
  - what
- id: key-empty
  code: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: empty
  says: the attester key has no code at the block
  for:
  - justification
- id: key-nonce
  nonce: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: 0
  says: the attester key has never sent a transaction
  for:
  - notes
- id: relay-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50'
  is: '0'
  says: the relay holds no ETH
  for:
  - notes
- id: consumer
  call: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  fn: oracleSigner()(address)
  is: '0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50'
  says: PawnShop uses this relay as its oracle signer
  for:
  - evidence-2
  - what
- id: fresh
  call: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  fn: floorFresh(address)(bool)
  args:
  - '0x0000ec93127baa929e58e97dd0095a2bfb38ec1d'
  is: 'false'
  says: PawnShop's preset collection floor is stale at the block
  for:
  - what
- id: next-loan
  call: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  fn: nextLoanId()(uint256)
  is: '1'
  says: PawnShop has made no loan
  for:
  - what
- id: rotate
  source: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  file: src/PawnShop.sol
  lines:
  - 294
  - 302
  has: function queueAttester(address signer) external onlyOwner {
  says: PawnShop's owner queues a new attester, executed after the timelock
  for:
  - action
  - evidence-2
- id: owner
  call: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  fn: owner()(address)
  is: '0x23e5d7a7b4ea19530ec39c67cd46aa8c10d15acf'
  says: PawnShop's owner at the block
  for:
  - action
  - evidence-2
- id: pool
  call: '0xf0d9300d7d891bc842da540cc4ddef050da9bcd4'
  fn: lendingPool()(address)
  is: '0xe51a10d7b6978d153ad5075818c22e6ddfe15160'
  says: PawnShop's lending pool is 0xe51a10d7
  for:
  - whose
- id: pool-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe51a10d7b6978d153ad5075818c22e6ddfe15160'
  is: '5000000000000000'
  says: the pool holds 0.005 WETH
  for:
  - whose
- id: pool-supply
  call: '0xe51a10d7b6978d153ad5075818c22e6ddfe15160'
  fn: totalSupply()(uint256)
  is: '5000000000000000000000'
  says: the pool has 5e21 shares in all
  for:
  - whose
- id: owner-shares
  call: '0xe51a10d7b6978d153ad5075818c22e6ddfe15160'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23e5d7a7b4ea19530ec39c67cd46aa8c10d15acf'
  is: '5000000000000000000000'
  says: PawnShop's owner holds 5e21 pool shares
  for:
  - whose
- id: who-sends
  source: '0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50'
  file: 'src/FloorRelay.sol'
  line: 20
  has: 'function isValidSignature(bytes32 hash, bytes calldata sig) external view returns (bytes4) {'
  says: 'any contract asks the relay; the attester is never called'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ff0fb56, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: no check backs whose money it is (relay-eth only shows the relay holds nothing); the money
    that depends on the relay is PawnShop''s lending pool, 0.005 WETH whose every share PawnShop''s owner holds,
    so whose should be operator, backed by checks of the pool''s WETH, its total supply and the owner''s shares
    (the card was edited after this answer)'
- who: reader-93, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: FloorRelay checks attestations by ECDSA against one attester key
    fixed in code (PQ-17 migration notice). The refuter''s objection (whose) is resolved: whose is operator, backed
    by PawnShop pool WETH and share checks.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "589d1c8970fe0a44a219a1004453aaf8c870ea6cc080372c68f228402a2c4634"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: borrowers need the key's signature and lose the attested price; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "45c699e73b475aab85bb16a1fa1d52a885dfd4fb08cb99e68f3413a539639ca8"
related: []
---

## What happens

This relay answers ERC-1271 for attestations signed by one IdentityMD attester key, fixed in its code for good. If that key's account takes real code, every answer fails. PawnShop uses it as attester. It is dormant: PawnShop's floor is stale and no loan exists. Borrowers can't make the key vouch.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x1ff0fb56f9a6c5c5c8201906d487ec4d8f5afc50#code) recovers the signature with ECDSA and accepts it only if it matches the constant attester key.
- [PawnShop](https://etherscan.io/address/0xf0d9300d7d891bc842da540cc4ddef050da9bcd4#code) names this relay as its oracle signer, and its owner can queue another one after a delay.

## Reviewer notes

### Mechanism

isValidSignature (FloorRelay.sol 20-61) checks the payload layout, rebuilds the attestation digest in the caller's domain and compares it with the hash it is asked about, then recomputes the digest in a zero-address domain and calls ECDSA.tryRecover (lines 58-59). It returns the ERC-1271 magic value only when the recovered address equals the constant IMD_ATTESTER 0x5598aa9146215bc13eb26f2c692ad1461fd32982 (lines 11, 60). The contract has no storage, owner or other entry points (line 9; not a proxy), so the key cannot be replaced. Under EIP-8151 the recovery returns nothing once that key's account holds real code, so every answer is 0xffffffff. PawnShop 0xf0d9300d calls it through SignatureChecker as its oracleSigner; its owner 0x23e5 (nonce 11) can queue a new attester (queueAttester/executeAttester, PawnShop.sol 294-302). Under the amended EIP-8151 only the key's own code could vouch for its signature. Borrowers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the attester key: the relay calls ECDSA.tryRecover only and compares with the constant (lines 58-60).
- Ruled out: a fixed gas amount: the relay uses OpenZeppelin ECDSA (ecrecover with all gas); the bytecode matches the dossier code hash 0xfb421e76.
- Ruled out: funds at this address: it holds no ETH at the block; the money that depends on it is PawnShop's lending pool, whose every share the PawnShop owner holds, so whose is operator.
- Ruled out: a key that already has code: 0x5598aa91 has no code and nonce 0 at the block (presumed live).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).

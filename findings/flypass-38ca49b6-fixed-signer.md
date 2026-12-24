---
id: flypass-38ca49b6-fixed-signer
format: 2
title: FLY Pass signed mint stops once its constant signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38ca49b6dfa820bca917a60995cc07b88db7dc4d'
  name: FlyPass
  code: verified
  code_url: https://etherscan.io/address/0x38ca49b6dfa820bca917a60995cc07b88db7dc4d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x665c5c08465e7c52dcd869a5998e11d8a6cde361'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 27
impact: liveness
unfixed: third-party
action: Call stopMint to close the mint for good, or keep signer 0x87A72192 a plain account or an EIP-7702 delegation.
evidence_level: source
checks:
- id: const
  source: '0x38ca49b6dfa820bca917a60995cc07b88db7dc4d'
  file: FlyPass.sol
  line: 1490
  has: hash.recover(signature) == 0x87A7219276164F5740302c24f5D709830f4Ed91F,
  says: every mint needs an ECDSA signature from the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: key-eoa
  code: '0x87a7219276164f5740302c24f5d709830f4ed91f'
  is: empty
  says: the signer's account has no code
  for:
  - action
- id: supply
  call: '0x38ca49b6dfa820bca917a60995cc07b88db7dc4d'
  fn: getMaxSupply()(uint256)
  is: '4012'
  says: 'the sale is not stopped: maxSupply returns the current supply'
  for:
  - justification
  - what
- id: stopped-zero
  source: '0x38ca49b6dfa820bca917a60995cc07b88db7dc4d'
  file: FlyPass.sol
  line: 1353
  has: if (startingBlock > currentBlock || _stopMint) {
  says: maxSupply is zero once stopMint ran
  for:
  - action
  - justification
- id: floor
  source: '0x38ca49b6dfa820bca917a60995cc07b88db7dc4d'
  file: FlyPass.sol
  line: 1379
  has: 'return totalSupply() < currentMaxSupply ? currentMaxSupply : totalSupply();'
  says: after the schedule ends maxSupply equals totalSupply, above zero
  for:
  - what
- id: nocap
  source: '0x38ca49b6dfa820bca917a60995cc07b88db7dc4d'
  file: FlyPass.sol
  lines:
  - 1507
  - 1519
  has: _mint(msg.sender, quantity, 0, "");
  says: mint types 1 and 2 mint with no supply check
  for:
  - notes
- id: owner
  call: '0x38ca49b6dfa820bca917a60995cc07b88db7dc4d'
  fn: owner()(address)
  is: '0x665c5c08465e7c52dcd869a5998e11d8a6cde361'
  says: the owner
  for:
  - action
- id: owner-n
  nonce: '0x665c5c08465e7c52dcd869a5998e11d8a6cde361'
  is: '284'
  says: the owner is a live account
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x38ca49b6dfa820bca917a60995cc07b88db7dc4d'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: who-sends
  source: '0x38ca49b6dfa820bca917a60995cc07b88db7dc4d'
  file: 'FlyPass.sol'
  line: 1485
  has: 'keccak256(abi.encodePacked(msg.sender, mintType, rawQuantity)))'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-38ca49b6, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FLY Pass: the signed mint accepts only a constant signer (no setter, no ERC-1271); if that account
    takes real code the signed mint stops; nothing else depends on it. Re-rated MEDIUM to INFORMATIONAL, PQ-17,
    liveness. Refuter agreed with no objection.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "8de427049b8640244d7f82eb57619909554dac1fa8c1b8a8ae73a5bf0ac28acb"
related: []
---

## What happens

FLY Pass mints only with an ECDSA signature from a signer fixed in the code. The mint is not stopped at the block, though no signed mint has run since 2022. If that signer's account takes real code, every mint reverts. The contract holds no ETH. Minters can't make the key vouch.

## Evidence

- [mint](https://etherscan.io/address/0x38ca49b6dfa820bca917a60995cc07b88db7dc4d#code) requires the recovered address to equal 0x87A7219276164F5740302c24f5D709830f4Ed91F.

## Reviewer notes

### Mechanism

mint (lines 1466-1520) hashes (msg.sender, mintType, quantity), recovers it with ECDSA and requires the constant 0x87A72192. It also requires maxSupply > 0; maxSupply returns 0 only before the start or after stopMint, else at least totalSupply (line 1379). getMaxSupply is 4012 at the block, so stopMint has not run and the owner (live, nonce 284) can still close it. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address is only compared with the constant.
- Ruled out: a closed sale: getMaxSupply is 4012, not 0, and mint types 1 and 2 have no supply check.
- Ruled out: a lock: the contract holds no ETH; release pays shareholders without a signature.

### Questions

- Which transactions last called mint successfully (the reader's recovery table ends at block 14190669)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).

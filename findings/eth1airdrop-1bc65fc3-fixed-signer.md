---
id: eth1airdrop-1bc65fc3-fixed-signer
format: 2
title: ETH1 airdrop claims stop if its fixed signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the airdrop and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bc65fc37add731cdc500de059342f5fabef45dd'
  name: ETH1Airdrop
  code: verified
  code_url: https://etherscan.io/address/0x1bc65fc37add731cdc500de059342f5fabef45dd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x596e6f421c89da7f04c5fe1b0bd89d8510b02a4b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer key's account free of real code until the airdrop ends, or deploy a new airdrop with another
  signer.
evidence_level: source
checks:
- id: recover
  source: '0x1bc65fc37add731cdc500de059342f5fabef45dd'
  file: ETH1Airdrop.sol
  lines:
  - 965
  - 967
  has: require(recoverSignAddress == signAddress, "SIGN ERROR");
  says: the recovered address must equal signAddress
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x1bc65fc37add731cdc500de059342f5fabef45dd'
  file: ETH1Airdrop.sol
  line: 930
  has: address public immutable signAddress;
  says: the signer is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: start
  source: '0x1bc65fc37add731cdc500de059342f5fabef45dd'
  file: ETH1Airdrop.sol
  lines:
  - 937
  - 941
  has: endTime = startTime + 7 days;
  says: the owner starts the airdrop once, for 7 days
  for:
  - what
- id: signer
  call: '0x1bc65fc37add731cdc500de059342f5fabef45dd'
  fn: signAddress()(address)
  is: '0x27c3f53553c4122a0a82673a33385ed063b3b0a7'
  says: the signer key
  for:
  - action
  - what
- id: signercode
  code: '0x27c3f53553c4122a0a82673a33385ed063b3b0a7'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: endtime
  call: '0x1bc65fc37add731cdc500de059342f5fabef45dd'
  fn: endTime()(uint256)
  is: 0
  says: the airdrop was never started
  for:
  - what
- id: owner
  nonce: '0x596e6f421c89da7f04c5fe1b0bd89d8510b02a4b'
  is: 3
  says: the owner is a live account that has sent transactions
  for:
  - what
- id: bal
  call: '0x12eec3313f25ec213fa1a7af01e4361ad42bef42'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1bc65fc37add731cdc500de059342f5fabef45dd'
  is: 200000000000000000000000000
  says: the contract holds a token balance of 2e26 base units to pay claims
  for:
  - what
- id: "who-sends"
  source: "0x1bc65fc37add731cdc500de059342f5fabef45dd"
  file: "ETH1Airdrop.sol"
  line: 950
  has: "require(account == msg.sender, \"SENDER ERROR\");"
  says: "claim acts for its sender: claimants send it with the signature"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-1bc65fc3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ETH1 airdrop (verified): a claim pays only when the recovered address equals one signer key fixed
    at deployment, with no setter, no ERC-1271 path, no fixed gas. Re-rated from MEDIUM to INFORMATIONAL PQ-17.
    Never started (endTime 0); its live owner can still start it once. Holds an unpriced token. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs ECDSA.recover == immutable signAddress (ETH1Airdrop.sol:965-967, 930, 945); no setter, ERC-1271 or direct path; endTime 0 and 2e26 balance per node"
  claims: "6bef97ba8d586d8a660b98c3b98f79c613da56fe3cd0c986f758ebabe589bc92"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers ECDSA and requires immutable signAddress (lines 930, 965-967); airdrop never started (endTime 0), owner can start once for 7 days; signer no code; claimants lose, unfixed third-party"
  claims: "09949015b4bc8b0968df7d624288adc3bfe759752a9b09dbec86a68975a22152"
related: []
---

## What happens

This airdrop pays a claim only with an ECDSA signature by one signer key fixed at deployment. It was never started: the owner can start it once, for 7 days, and it holds the token stock. If the signer's account takes real code, claims fail. Claimants cannot make it vouch.

## Evidence

- [checkAirdrop](https://etherscan.io/address/0x1bc65fc37add731cdc500de059342f5fabef45dd#code) recovers the signature and requires it to equal the immutable signAddress.

## Reviewer notes

### Mechanism

claim (line 948) requires account == msg.sender and calls checkAirdrop, which requires endTime >= now, recovers the signer of keccak(typehash, account, amount, d) with ECDSA.recover (line 965) and requires it to equal signAddress (line 967), an immutable set in the constructor (lines 930, 945). startAirdrop (onlyOwner, line 937) sets startTime and endTime = start + 7 days once (requires endTime == 0). At the block endTime is 0, the owner is an account without code and the contract holds 2e26 of the token. endAirdrop burns the remainder to 0xdEaD after the end. Amended text: claimants need the key's signature and lose the airdrop when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: checkAirdrop has none (lines 959-976).
- Ruled out: a setter for signAddress: it is immutable, no function writes it.
- Ruled out: a path closed for good: endTime is 0 and the owner, an account with nonce 3, can still call startAirdrop.
- Ruled out: a direct claim without signature: claim always goes through checkAirdrop.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

---
id: acrocalypse-f472bfd5-rotate-signer-before-migrating
format: 2
title: Acrocalypse staking stops if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  name: Acrocalypse
  code: verified
  code_url: https://etherscan.io/address/0xb40e270c98d2f3d966a03da5f56c034303645fa0#code
  proxy_of: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb945a518d3b2ef8a1ad7d5d3bbe646c48075f4a8'
value:
  usd: 464
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSignerAddress before the current signer key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  line: 192
  has: require(ECDSAUpgradeable.recover(hash, signature) == signerAddress, "Invalid Access");
  says: stake requires the ECDSA-recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  lines:
  - 179
  - 181
  has: keccak256(abi.encodePacked(_msgSender(), stakePool, tokenIds, rewardsPerDay, pool1RewardsPerDay))
  says: the signed message covers the staker, pool, token ids and reward rates
  for:
  - evidence-1
  - what
- id: expiry
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  line: 178
  has: require(block.timestamp < allowRewardsEarningsUntil, "Staking period expired");
  says: stake reverts once allowRewardsEarningsUntil has passed
  for:
  - what
- id: until
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: allowRewardsEarningsUntil()(uint256)
  is: 1749125687
  says: the staking deadline is 2025-06-05
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time is after the deadline
  for:
  - what
- id: reopen
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  lines:
  - 477
  - 479
  has: allowRewardsEarningsUntil = newAllowRewardsEarningsUntil;
  says: the owner can set a new staking deadline
  for:
  - evidence-2
  - what
- id: setsigner
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  lines:
  - 435
  - 439
  has: signerAddress = newSignerAddress;
  says: setSignerAddress, onlyOwner, replaces the signer with a non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: signerAddress()(address)
  is: '0xa8e29a2566a9f7c485955b3267352663e6db854f'
  says: the signer key is set
  for:
  - what
- id: signercode
  code: '0xa8e29a2566a9f7c485955b3267352663e6db854f'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: owner
  call: '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  fn: owner()(address)
  is: '0x3fa9751387901323d58547cc6079388081a495e4'
  says: the owner that can replace the signer and reopen staking
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  nonce: '0x3fa9751387901323d58547cc6079388081a495e4'
  min: 12
  says: the owner is an account that has sent transactions
  for:
  - evidence-2
  - justification
- id: withdraw
  source: '0xb40e270c98d2f3d966a03da5f56c034303645fa0'
  file: contracts/Acrocalypse.sol
  lines:
  - 503
  - 507
  has: AddressUpgradeable.sendValue(payable(owner())
  says: the ETH held is withdrawn only to the owner
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf472bfd59a68e9bfa56a354dc8599611c86bd3ad'
  is: 256887670000000000
  says: the proxy holds 0.257 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f472bfd5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Acrocalypse staking proxy (implementation 0xb40e270c): staking checks a plain-ecrecover signature
    against signerAddress, replaceable by the owner with setSignerAddress; closed since June 2025 but reopenable
    by the live owner. PQ-17, INFORMATIONAL (re-rated from LOW); operator''s funds. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stake requires ECDSA recover == signerAddress (Acrocalypse.sol:192), no ERC-1271 path; live EOA owner can rotate via setSignerAddress (435-439) and reopen via line 477"
  claims: "559c425528c9e97164e6621626040187d495a21f589edbb3a6fd356206058c00"
related: []
---

## What happens

Staking an NFT needs a message from a stored signer key, checked with ECDSA, that sets its reward rates. Staking has been closed since June 2025; the owner can reopen it. If the signer's account takes real code, staking fails until the owner sets a new signer; an EIP-7702 delegation still works.

## Evidence

- [stake](https://etherscan.io/address/0xb40e270c98d2f3d966a03da5f56c034303645fa0#code) recovers the signature with ECDSA and requires it to match the stored signer address.
- The [owner](https://etherscan.io/address/0x3fa9751387901323d58547cc6079388081a495e4) can replace the signer with setSignerAddress and reopen staking with setAllowRewardsEarningUntil.

## Reviewer notes

### Mechanism

The proxy runs Acrocalypse (implementation 0xb40e270c). stake (lines 171-239) first requires block.timestamp < allowRewardsEarningsUntil (line 178), hashes the sender, pool, token ids and both reward-rate arrays into an eth-signed message (lines 179-181), and requires ECDSA recover to equal signerAddress (line 192). claimAndStakeV1NFT reaches the same check. At the block allowRewardsEarningsUntil is 1,749,125,687 (2025-06-05) and the block time is 1,794,969,479, so stake reverts today. setAllowRewardsEarningUntil (line 477, onlyOwner) reopens it; setSignerAddress (lines 435-439, onlyOwner) replaces the signer with any non-zero address. The owner is an EOA without code that has sent 12 transactions. claim, claimAndUnstake and unstakeAdmin need no signature, so stakers keep their rewards and exits if the signer key is lost. ETH in the contract leaves only through withdraw, which pays the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: stake has none (line 192 compares the ECDSA result directly).
- Ruled out: a path closed for good: allowRewardsEarningsUntil has passed, but its owner-only setter can reopen staking and the owner is a live EOA.
- Ruled out: the signer key being already a contract: signerAddress 0xa8e29a25 has no code at the block (nonce 0).
- Ruled out: a breakage with nobody migrating: the recovery goes through the library's ecrecover call with all gas forwarded, no fixed gas amount; staking is closed by its own deadline, not by the change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

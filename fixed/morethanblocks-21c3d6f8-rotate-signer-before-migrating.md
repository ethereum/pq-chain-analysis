---
id: morethanblocks-21c3d6f8-rotate-signer-before-migrating
format: 2
title: MoreThanBlocks backend key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Purchases stop if the backend key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21c3d6f83f2e59aa1d29f0212faa4e49ba5fe057'
  name: MoreThanBlocks
  code: verified
  code_url: https://etherscan.io/address/0x2766861bbe60921416f8dcd64d292035d2227041#code
  proxy_of: '0x2766861bbe60921416f8dcd64d292035d2227041'
  copies: 2
  family: d8b796834ab2737ab968dabb7f072b09
  upgradeable: 'yes'
  admin: '0x2182d757273b22c1d48874405e58c4b51309ea69'
value:
  usd: 6
  whose: operator
  basis: held
activity:
  txs_90d: 90
impact: liveness
action: Replace the backend signing key with setBackendPubkey before moving that key's account to real code.
evidence_level: source
checks:
- id: box-recover
  source: '0x2766861bbe60921416f8dcd64d292035d2227041'
  file: contracts/mtb/modules/MtbBoxesInstant.sol
  lines:
  - 122
  - 123
  has: require(signer == backendPubkey, "Invalid signature");
  says: buyBoxInstant recovers the signer with ECDSA and requires it to be the stored backend key
  for:
  - evidence-1
  - justification
  - what
- id: ticket-recover
  source: '0x2766861bbe60921416f8dcd64d292035d2227041'
  file: contracts/mtb/modules/MtbCompetitions.sol
  lines:
  - 221
  - 222
  has: require(signer == backendPubkey, "Invalid signature");
  says: buyCompetitionTicket recovers the signer with ECDSA and requires it to be the stored backend key
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2766861bbe60921416f8dcd64d292035d2227041'
  file: contracts/mtb/modules/MtbAdmin.sol
  lines:
  - 54
  - 59
  has: backendPubkey = newBackendPubkey;
  says: setBackendPubkey, callable by the owner, replaces the backend key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x21c3d6f83f2e59aa1d29f0212faa4e49ba5fe057'
  fn: owner()(address)
  is: '0x320c4c044f7FcBd217F7B5250c440F140E3aaefA'
  says: the owner at the block is a live contract account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-safe
  call: '0x320c4c044f7fcbd217f7b5250c440f140e3aaefa'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs two signatures
  for:
  - action
  - justification
  - what
- id: backend
  call: '0x21c3d6f83f2e59aa1d29f0212faa4e49ba5fe057'
  fn: backendPubkey()(address)
  is: '0x28dbA8FDC47D67dF39F1e47e0a9dF76610Dc6Fe1'
  says: the backend key is set
  for:
  - what
- id: backend-code
  code: '0x28dba8fdc47d67df39f1e47e0a9df76610dc6fe1'
  is: empty
  says: the backend key's account has no code at the block
  for:
  - what
- id: not-paused
  call: '0x21c3d6f83f2e59aa1d29f0212faa4e49ba5fe057'
  fn: paused()(bool)
  is: 'false'
  says: purchases are not paused at the block
  for:
  - what
- id: tx-ticket
  tx: '0xf80b28bc73bf5b51ea0fcfb71a93ac619d207747a3a2dbb15c4bf8db7e161beb'
  to: '0x21c3d6f83f2e59aa1d29f0212faa4e49ba5fe057'
  ok: true
  says: a buyCompetitionTicket call (selector 0xb4b35983) to this proxy succeeded; its recovery returned the backend
    key
  for:
  - evidence-3
- id: withdraw-usdc
  source: '0x2766861bbe60921416f8dcd64d292035d2227041'
  file: contracts/mtb/modules/MtbAdmin.sol
  lines:
  - 68
  - 75
  has: uint256 amount = usdcBalance - totalBlocked;
  says: the owner can withdraw all USDC above the rewards owed to recent buyers
  for:
  - whose
- id: blocked
  call: '0x21c3d6f83f2e59aa1d29f0212faa4e49ba5fe057'
  fn: getBlockedRewardAmount()(uint256)
  is: '0'
  says: no reward is owed to buyers at the block, so the USDC held is the operator's
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-21c3d6f8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-17: MoreThanBlocks sells only on the stored backend key''s signature,
    and the owner Safe can replace it with setBackendPubkey. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyBoxInstant and buyCompetitionTicket require ECDSA.recover == backendPubkey (MtbBoxesInstant.sol:122-123, MtbCompetitions.sol:221-222); onlyOwner setBackendPubkey and a live 2-of-n Safe owner allow rotation"
  claims: "fc2f76eaee649457fad88ca55da6b50513179ba99bfd0370e2bda5d84fa9bbbe"
related: []
---

## What happens

MoreThanBlocks sells instant boxes and competition tickets only with a purchase approval that its backend key signs with ECDSA. If that key's account takes real code, no purchase passes; an EIP-7702 delegation keeps working. The owner, a Safe needing two signatures, can set a new key.

## Evidence

- [buyBoxInstant and buyCompetitionTicket](https://etherscan.io/address/0x2766861bbe60921416f8dcd64d292035d2227041#code) recover the signer and require it to equal backendPubkey.
- [setBackendPubkey](https://etherscan.io/address/0x2766861bbe60921416f8dcd64d292035d2227041#code) lets the owner replace the backend key at any time.
- [A ticket purchase](https://etherscan.io/tx/0xf80b28bc73bf5b51ea0fcfb71a93ac619d207747a3a2dbb15c4bf8db7e161beb) approved by the backend key succeeded.

## Reviewer notes

### Mechanism

The proxy runs MoreThanBlocks (EIP-1967 implementation 0x2766861b). buyBoxInstant (MtbBoxesInstant.sol 107-123) and buyCompetitionTicket (MtbCompetitions.sol 206-222) hash the request with chain id and contract address, apply the eth-signed prefix, recover with OpenZeppelin ECDSA.recover and require the result to equal the stored backendPubkey (0x28dba8fd, an account with no code and nonce 0 at the block). Both are whenNotPaused; paused() is false. setBackendPubkey (MtbAdmin.sol 54-59) is onlyOwner; owner() is 0x320c4c04, a Safe 1.4.1 with threshold 2 of 3 owners. The proxy admin 0x2182d757 can also upgrade the implementation. withdrawUsdc lets the owner take all USDC above the blocked reward amount, which is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for the backend key: both functions call only ECDSA.recover and compare with backendPubkey (lines cited).
- Ruled out: a direct purchase path without a signature: the only other box and competition functions are owner or config-manager admin functions and claims of draws already bought.
- Ruled out: the key being unset or already a contract: backendPubkey is 0x28dba8fd, which has no code at the block, and the latest traced purchase recovered that address.
- Ruled out: the path being closed: paused() is false and the contract was called 90 times in the 90 days to the block.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls the precompile through Solidity's ecrecover, which forwards all available gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

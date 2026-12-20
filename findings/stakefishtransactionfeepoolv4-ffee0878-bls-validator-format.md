---
id: stakefishtransactionfeepoolv4-ffee0878-bls-validator-format
format: 2
title: Stakefish fee pool cannot update validator shares once keys turn post-quantum
status: confirmed
severity: LOW
justification: Share updates by proof stop at the fork; the pool is an upgradeable proxy its admin controls.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xffee087852cb4898e6c3532e776e68bc68b1143b"
  name: "StakefishTransactionFeePoolV4"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xffee087852cb4898e6c3532e776e68bc68b1143b#code
  proxy_of: "0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb"
  copies: 2
  family: '0xde56853c234282396a970ff2899f072df1a6085f300144c7debb0a77d477d351'
  upgradeable: "yes"
  admin:
value:
  usd: 1620339
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade the pool to prove nine-field validator records and to key validators by their XMSS keys.
evidence_level: source
checks:
- id: eight-fields
  source: '0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb'
  file: contracts/BeaconStateProofs.sol
  line: 13
  has: uint256 internal constant VALIDATOR_FIELDS_LENGTH = 8;
  says: a validator proof must carry exactly eight fields
  for:
  - what
  - evidence-1
- id: bls-hash
  source: '0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb'
  file: contracts/BeaconStateProofs.sol
  line: 115
  has: return sha256(abi.encodePacked(pubkey, bytes16(0)));
  says: validators are keyed by the hash of a 48-byte BLS key
  for:
  - what
  - evidence-2
- id: lookup
  source: '0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb'
  file: contracts/StakefishTransactionFeePoolV4.sol
  line: 661
  has: 'require(depositor != address(0), "Pubkey does not exist");'
  says: a share update looks the proven key up among stored key hashes
  for:
  - what
  - evidence-2
- id: upgrade
  source: '0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb'
  file: contracts/StakefishTransactionFeePoolV4.sol
  line: 78
  has: function _authorizeUpgrade(address) internal override adminOnly {}
  says: 'the pool''s admin can upgrade it'
  for:
  - justification
  - action
- id: collect-without-proof
  source: '0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb'
  file: contracts/StakefishTransactionFeePoolV4.sol
  line: 443
  has: function collectReward(address payable beneficiary, uint256 amountRequested) external override nonReentrant onlyOpenForWithdrawal {
  says: depositors collect rewards without a validator proof
  for:
  - notes
- id: join-by-calldata
  source: '0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb'
  file: contracts/StakefishTransactionFeePoolV4.sol
  line: 244
  has: uint256 effectiveBalance
  says: the operator's joinPool takes a validator's effective balance as an argument
  for:
  - notes
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields
  for:
  - evidence-3
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257ad, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Share updates need 8 validator fields (BeaconStateProofs.sol:46) and a stored sha256 BLS key hash (StakefishTransactionFeePoolV4.sol:659-661); EIP-8530 changes both"
  claims: "705fc32d76b37bbadec07bd2bca9ea45fdd6e6e8d34bd14e58583a356d25b52c"
- who: "T-01a291f8-0423-71c9-ada6-7ab690428239, Z.ai GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The share-update claims hold at the block (pool source re-read: the eight-field proof and the stored BLS hash); the proxy_of and upgradeable re-read unchanged."
  claims: "ed1bc7789687dff11b333c9a5463486f6dd9d77ccda2d915db52854a52791d29"
related: []
---

## What happens

This pool shares execution-layer rewards among Stakefish depositors by stake. Anyone can update a validator's share with a proof of its record, which needs eight fields and a key whose BLS hash the pool stored. EIP-8530 gives every validator nine fields and a new key, so no update verifies.

## Evidence

- The [pool](https://etherscan.io/address/0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb#code) accepts a validator proof only with exactly eight fields.
- The [pool](https://etherscan.io/address/0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb#code) keys validators by sha256 of a 48-byte BLS key and rejects a proven key it did not store.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) the record has nine fields and every validator takes a new 32-byte XMSS key at the fork.

## Reviewer notes

### Mechanism

updateValidatorShares reads the EIP-4788 root and calls _processValidatorShares, which takes validatorFields[0] as the stored key hash (line 659), requires it to be known (line 661), and verifies the fields with BeaconStateProofs.verifyValidatorProofs, which requires eight fields (line 13, used at line 46). joinPool stores sha256(pubkey ++ bytes16(0)) of a 48-byte key (lines 113-115). After the fork the record's first leaf is the 32-byte XMSS key, so the lookup fails and the record has nine fields. The operator's joinPool and partPool take keys as calldata and keep working. Depositors lose no access: collectReward pays by stored shares without a proof (line 443). What stops is the proof-based share update (lines 650-682), so each validator's share stays at its last proven effective balance and rewards are split by those stale shares, until the pool is upgraded or the operator sets the shares again with partPool and joinPool, which take the effective balance as an argument (lines 241-245).

### Checks

- eth_getCode at block 26,588,000: 696 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xffee087852cb4898e6c3532e776e68bc68b1143b: verified, name ERC1967ProxyWithReceive
- Sourcify/Blockscout for 0xbf5e08b0af0dabe1c7c1c66fa9e43429182e9ddb: verified, name StakefishTransactionFeePoolV4
- value at block 26,588,000: 1,128.22 ETH + 1 priced token = $1,620,339
- Read the implementation's verified source on Sourcify; proxy and admin facts are the scaffold's, at block 26,588,000. BEACON_STATE_TREE_HEIGHT_PECTRA = 6 also changes at Gloas; this entry is only about the record format and keys.
- Found from XATU traces: this address called the EIP-4788 beacon roots contract between blocks 25,900,000 and 26,588,289. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-08: judgment written for issue #206.
- 2026-12-09: CPerezz:01a257ad (task #674) answered the open question from the pool's verified source; confirmed
  (rating unchanged, LOW: an upgrade by the pool's admin).

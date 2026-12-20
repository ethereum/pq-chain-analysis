---
id: compoundingstakingstrategy-25e1d468-bls-validator-format
format: 2
title: 'Origin''s staking strategy cannot verify validators once keys turn post-quantum'
status: confirmed
severity: LOW
justification: New validators cannot be verified after the fork; the strategy is an upgradeable proxy its governor controls.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x25e1d468b14005716111d5e8464573e5135275f4"
  name: "CompoundingStakingStrategy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x25e1d468b14005716111d5e8464573e5135275f4#code
  proxy_of: "0x689dd7a91cc353de2b8b1b09cd9dbd57f7546dce"
  copies: 2
  family: '0xeca38593833441391b2b7fbaad10611d8019e395fa729083424a8a419ae1f83b'
  upgradeable:
  admin:
value:
  usd: 2892
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade the strategy to a proof library for the nine-field record (height 4) and to key validators by their XMSS keys.
evidence_level: source
checks:
- id: height
  source: '0xc4444c5d9e7c1a5a0a01c5e4b11692d589dcaf22'
  file: contracts/beacon/BeaconProofsLib.sol
  line: 65
  has: uint256 internal constant VALIDATOR_CONTAINER_HEIGHT = 3;
  says: 'the proof library fixes the validator record''s tree height at 3, eight fields'
  for:
  - what
  - evidence-1
- id: withdrawable
  source: '0xc4444c5d9e7c1a5a0a01c5e4b11692d589dcaf22'
  file: contracts/beacon/BeaconProofsLib.sol
  line: 72
  has: uint256 internal constant VALIDATOR_WITHDRAWABLE_EPOCH_INDEX = 7;
  says: the withdrawable epoch is taken as the eighth field
  for:
  - what
  - evidence-1
- id: wc-sibling
  source: '0xc4444c5d9e7c1a5a0a01c5e4b11692d589dcaf22'
  file: contracts/beacon/BeaconProofsLib.sol
  line: 106
  has: 'bytes32 withdrawalCredentialsFromProof = bytes32(proof[:32]);'
  says: 'the key''s sibling in the proof is read as the withdrawal credentials'
  for:
  - what
  - evidence-2
- id: bls-hash
  source: '0x689dd7a91cc353de2b8b1b09cd9dbd57f7546dce'
  file: contracts/strategies/NativeStaking/CompoundingStakingStrategy.sol
  line: 1213
  has: return sha256(abi.encodePacked(pubKey, bytes16(0)));
  says: the strategy keys validators by the hash of a 48-byte BLS key
  for:
  - what
  - evidence-2
- id: proofs
  call: '0x25e1d468b14005716111d5e8464573e5135275f4'
  fn: BEACON_PROOFS()(address)
  is: '0xc4444c5d9e7c1a5a0a01c5e4b11692d589dcaf22'
  says: the strategy uses this proof library
  for:
  - notes
- id: impl
  call: '0x25e1d468b14005716111d5e8464573e5135275f4'
  fn: implementation()(address)
  is: '0x689dd7a91cc353de2b8b1b09cd9dbd57f7546dce'
  says: the strategy is a proxy whose implementation can be replaced
  for:
  - justification
  - action
- id: governor
  call: '0x25e1d468b14005716111d5e8464573e5135275f4'
  fn: governor()(address)
  is: '0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f'
  says: 'the proxy''s governor, who can upgrade it'
  for:
  - justification
  - action
- id: governor-code
  code: '0x35918cde7233f2dd33fa41ae3cb6ae0e42e0e69f'
  is: contract
  says: the governor is a contract
  for:
  - notes
- id: deposit-withdrawable
  source: '0x689dd7a91cc353de2b8b1b09cd9dbd57f7546dce'
  file: contracts/strategies/NativeStaking/CompoundingStakingStrategy.sol
  line: 763
  has: IBeaconProofs(BEACON_PROOFS).verifyValidatorWithdrawable(
  says: verifyDeposit proves the deposit's validator from its record (the withdrawable epoch)
  for:
  - notes
- id: balances-by-index
  source: '0x689dd7a91cc353de2b8b1b09cd9dbd57f7546dce'
  file: contracts/strategies/NativeStaking/CompoundingStakingStrategy.sol
  line: 1051
  has: .verifyValidatorBalance(
  says: verifyBalances proves each verified validator's balance in the balances list, not from its record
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
  note: "tools/verify_card.py, another model, from --prepare: Validator record height 3, field 7, key sibling as credentials (BeaconProofsLib.sol:65,72,106) and BLS key hash (strategy:1213) all read as claimed; governor-controlled proxy"
  claims: "de4cee45eb0d9ffd9d369e3cdb39f7ce7a6481c97d40a58ba95ea48716941b91"
- who: "T-01a291f8-0423-71c9-ada6-7ab690428239, Z.ai GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proof-library and validator-verification claims hold at the block (library source and the strategy's reads re-read); the proxy_of re-read unchanged."
  claims: "7c2ca4e31844948a2251f7451b473c4cbaf83190c7d39fbb2d179c7e035b25ca"
related: []
---

## What happens

This strategy stakes OETH's ETH in its own validators and verifies them against beacon block roots. Its proofs assume an eight-field validator record with the withdrawal credentials next to the key, and it keys validators by their BLS key hash. EIP-8530 changes both, so no validator can be verified.

## Evidence

- The strategy's [proof library](https://etherscan.io/address/0xc4444c5d9e7c1a5a0a01c5e4b11692d589dcaf22#code) fixes the validator record at height 3 and the withdrawable epoch at field 7.
- The [library](https://etherscan.io/address/0xc4444c5d9e7c1a5a0a01c5e4b11692d589dcaf22#code) reads the key's sibling as the withdrawal credentials, and the [strategy](https://etherscan.io/address/0x689dd7a91cc353de2b8b1b09cd9dbd57f7546dce#code) hashes a 48-byte BLS key.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) the record has nine fields, vrf_root sits next to the key, and every validator takes a new key.

## Reviewer notes

### Mechanism

verifyValidator (strategy lines 585-617) reads the EIP-4788 root and calls BeaconProofs.verifyValidator, which proves the key leaf at VALIDATOR_CONTAINER_HEIGHT 3, index 0 (lines 83-110) and takes proof[:32], the key's sibling, as the withdrawal credentials (line 106). verifyValidatorWithdrawable uses index 7 (line 72). The strategy stores validators under sha256(pubKey ++ bytes16(0)) (line 1213). In the pq Validator container the key is a 32-byte XMSS key whose leaf is the key itself, its sibling is vrf_root, and the record has nine fields, so these proofs fail. Balances of validators already verified keep verifying: verifyBalances (lines 1005-1060) proves each one by index in the state's balances list (line 1051), which EIP-8530 does not change. What stops is verifyValidator for new validators, and verifyDeposit, which proves its validator is not withdrawable from field 7 of the record (line 763), so no new deposit can be verified. validatorWithdrawal (line 513) takes no proof and is not judged here.

### Checks

- eth_getCode at block 26,588,000: 2,409 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x689dd7a91cc353de2b8b1b09cd9dbd57f7546dce
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify/Blockscout for 0x25e1d468b14005716111d5e8464573e5135275f4: verified, name InitializeGovernedUpgradeabilityProxy
- Sourcify/Blockscout for 0x689dd7a91cc353de2b8b1b09cd9dbd57f7546dce: verified, name CompoundingStakingStrategy
- value at block 26,588,000: 2.01 ETH + 0 priced tokens = $2,892
- Read the verified sources of the implementation and the proof library on Sourcify; BEACON_PROOFS read at block 26,588,000. Gloas also moves state indices (VALIDATORS_CONTAINER_GENERALIZED_INDEX 715); this entry is only about the record format and keys.
- Found from XATU traces: this address called the EIP-4788 beacon roots contract between blocks 25,900,000 and 26,588,289. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-08: judgment written for issue #206.
- 2026-12-09: CPerezz:01a257ad (task #674) answered the open question from the strategy's verified source;
  confirmed (rating unchanged, LOW: an upgrade by the proxy's governor).

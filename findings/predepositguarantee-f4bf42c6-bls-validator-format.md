---
id: predepositguarantee-f4bf42c6-bls-validator-format
format: 2
title: Lido's predeposit guarantee cannot prove validators once keys turn post-quantum
status: confirmed
severity: LOW
justification: Predeposited validators cannot be proven or activated after the fork; Lido's Agent can upgrade the proxy.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf4bf42c6d6a0e38825785048124dbad6c9eaaac3"
  name: "PredepositGuarantee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf4bf42c6d6a0e38825785048124dbad6c9eaaac3#code
  proxy_of: "0xe78717192c45736df0e4be55c0219ee7f9addd0d"
  copies: 2
  family: '0xa0d7dc31a656464aa53546031b0c232662c1784bba8c546311efce16dbd281ac'
  upgradeable: "yes"
  admin: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
value:
  usd: 4498
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Upgrade the guarantee to prove the nine-field validator record, where the key and the withdrawal credentials are not siblings.
evidence_level: source
checks:
- id: pubkey-wc-parent
  source: '0xe78717192c45736df0e4be55c0219ee7f9addd0d'
  file: contracts/0.8.25/vaults/predeposit_guarantee/CLProofVerifier.sol
  line: 160
  has: bytes32 leaf = BLS12_381.sha256Pair(BLS12_381.pubkeyRoot(_witness.pubkey), _withdrawalCredentials);
  says: the proven leaf is the parent of the key and the withdrawal credentials, the record's first two fields
  for:
  - what
  - evidence-1
- id: parent-depth
  source: '0xe78717192c45736df0e4be55c0219ee7f9addd0d'
  file: contracts/0.8.25/vaults/predeposit_guarantee/CLProofVerifier.sol
  line: 58
  has: uint8 private constant WC_PUBKEY_PARENT_DEPTH = 2;
  says: that parent sits two levels below the record root, as in an eight-field record
  for:
  - what
  - evidence-1
- id: parent-gindex
  call: '0xf4bf42c6d6a0e38825785048124dbad6c9eaaac3'
  fn: GI_PUBKEY_WC_PARENT()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000402'
  says: the deployed generalized index of that parent is 4 at depth 2
  for:
  - what
- id: bls-key
  source: '0xe78717192c45736df0e4be55c0219ee7f9addd0d'
  file: contracts/common/lib/BLS.sol
  line: 539
  has: if (pubkey.length != 48) revert InvalidPubkeyLength();
  says: the key leaf is built only from a 48-byte BLS key
  for:
  - what
  - evidence-1
- id: beacon-roots
  source: '0xe78717192c45736df0e4be55c0219ee7f9addd0d'
  file: contracts/0.8.25/vaults/predeposit_guarantee/CLProofVerifier.sol
  line: 124
  has: address public constant BEACON_ROOTS = 0x000F3df6D732807Ef1319fB7B8bB8522d0Beac02;
  says: proofs are checked against EIP-4788 beacon block roots
  for:
  - what
- id: prove-unlocks
  source: '0xe78717192c45736df0e4be55c0219ee7f9addd0d'
  file: contracts/0.8.25/vaults/predeposit_guarantee/PredepositGuarantee.sol
  line: 725
  has: balance.locked -= PREDEPOSIT_AMOUNT;
  says: a passing proof releases the node operator's locked guarantee
  for:
  - what
  - evidence-2
  - whose
- id: prove-activates
  source: '0xe78717192c45736df0e4be55c0219ee7f9addd0d'
  file: contracts/0.8.25/vaults/predeposit_guarantee/PredepositGuarantee.sol
  line: 463
  has: function proveWCAndActivate(ValidatorWitness calldata _witness) external whenResumed {
  says: proving the validator is the step that activates a predeposited validator
  for:
  - what
  - evidence-2
- id: predeposit-amount
  call: '0xf4bf42c6d6a0e38825785048124dbad6c9eaaac3'
  fn: PREDEPOSIT_AMOUNT()(uint256)
  is: 1000000000000000000
  says: the predeposit and the guarantee it locks are 1 ETH per validator
  for:
  - what
  - notes
- id: locator
  call: '0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb'
  fn: predepositGuarantee()(address)
  is: '0xf4bf42c6d6a0e38825785048124dbad6c9eaaac3'
  says: Lido's locator names this proxy as its predeposit guarantee
  for:
  - what
- id: proxy-admin
  call: '0xf4bf42c6d6a0e38825785048124dbad6c9eaaac3'
  fn: proxy__getAdmin()(address)
  is: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
  says: 'Lido''s Agent is the proxy''s admin and can upgrade the implementation'
  for:
  - justification
  - action
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields
  for:
  - evidence-3
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28e7b-2be0-72dd-9716-1233215a3dcb, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the verified CLProofVerifier proves sha256(pubkeyRoot(48-byte key), withdrawal credentials) at depth-2 gindex 0x402 under an EIP-4788 parent block root, pubkeyRoot reverts for anything but 48 bytes, and proveWCAndActivate releases the operator's 1 ETH lock only through that proof; the locator names this proxy and proxy__getAdmin returns Lido's Agent, which can upgrade the implementation; the pinned pq spec puts the withdrawal credentials third behind a 32-byte XMSS key and vrf_root, so the sibling layout is gone at the fork. The PQ-6 card on the same address covers the deposit signature a quantum attacker can forge, not this format change. The whose judgment is users: the balance is operators' guarantee deposits, released by the proof."
  claims: "6826cf4360b84c7801ae4f16af39c4f682a76ca79401551ffbf6eaadd3d3e5f4"
- who: "T-01a291f8-0423-71c9-ada6-7ab690428239, Z.ai GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proof-path claims hold at the block (CLProofVerifier source and the generalized-index read re-read); the locator and proxy admin re-read unchanged."
  claims: "32f70c1e0a235e372fda8d38130c26421807be90eefc5923c055138b2ee862ac"
related:
- predepositguarantee-f4bf42c6-predeposit-bls12-381
- predepositguarantee-7b49b203-eip2537-preconf
---

## What happens

Lido's stVaults predeposit 1 ETH per validator here, then prove the validator's key and withdrawal credentials to activate it and free the operator's guarantee. The proof takes them as sibling first fields of an eight-field record with a 48-byte key. EIP-8530 removes that layout.

## Evidence

- The [verifier](https://etherscan.io/address/0xe78717192c45736df0e4be55c0219ee7f9addd0d#code) proves the parent of a 48-byte key and the withdrawal credentials, two levels below the record root.
- The [guarantee](https://etherscan.io/address/0xe78717192c45736df0e4be55c0219ee7f9addd0d#code) activates a predeposited validator and unlocks its guarantee only after that proof.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) a validator holds a 32-byte XMSS key and a new second field, so the withdrawal credentials move to the third.

## Reviewer notes

### Mechanism

The proxy (Lido's locator names it as the predeposit guarantee) runs PredepositGuarantee 0xe7871719, which inherits CLProofVerifier. _validatePubKeyWCProof (CLProofVerifier.sol 150-175) hashes sha256(pubkeyRoot(48-byte key), withdrawal credentials) (line 160) and proves it at GI_PUBKEY_WC_PARENT, depth 2 position 0 (lines 58-63; 0x402 on chain), under the validator's gindex and the state root of an EIP-4788 parent block root (line 124). proveWCAndActivate (line 463) goes through it via _proveWC, which releases the node operator's 1 ETH predeposit lock (line 725). Under the pq feature the Validator's first three fields are a 32-byte XMSS key, vrf_root and the withdrawal credentials in a nine-field record, so the key and the credentials are no longer siblings and pubkeyRoot refuses anything but 48 bytes (BLS.sol 539). Validators predeposited before the fork can then neither be proven nor activated, and their operators' guarantees stay locked, until Lido's Agent upgrades the proxy. The deposit-signature check of the same contract is a separate card.

### Checks

- eth_getCode at block 26,660,000: 2,497 bytes
- EIP-1967 implementation slot at block 26,660,000: 0xe78717192c45736df0e4be55c0219ee7f9addd0d
- EIP-1967 admin slot at block 26,660,000: 0x3e40d73eb977dc6a537af587d48316fee66e9c8c
- Sourcify/Blockscout/Routescan for 0xf4bf42c6d6a0e38825785048124dbad6c9eaaac3: verified, name OssifiableProxy
- Sourcify/Blockscout/Routescan for 0xe78717192c45736df0e4be55c0219ee7f9addd0d: verified, name PredepositGuarantee
- value at block 26,660,000: 3.00 ETH + 0 priced tokens = $4,498; whose is users: the balance is node operators' guarantee deposits, credited by predeposit's msg.value and taken back when a proof releases them.
- Read the verified source on Etherscan. XATU traces show 238 delegatecalls into this implementation from this proxy, the last at block 26,657,248.
- Found from the scan for code that pushes the beacon-roots address. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judgment written for issue #3678.
- 2026-12-19: confirmed for issue #3699; every check re-read at block 26,660,000, the proof path re-read in the verified source, and whose read as users from the guarantee's deposit and release paths.

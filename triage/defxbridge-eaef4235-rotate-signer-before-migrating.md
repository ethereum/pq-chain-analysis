---
id: defxbridge-eaef4235-rotate-signer-before-migrating
format: 2
title: "DefX bridge's withdrawals lock if one hot validator key takes real code"
status: confirmed
severity: HIGH
justification: "Users can't make a hot key vouch; if one and a cold key move, their deposits stay unless the live owner upgrades."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  name: DefxBridge
  code: verified
  code_url: https://etherscan.io/address/0xca88d12919ecfe0eaf91326a1d9daedf4517b794#code
  proxy_of: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  copies: 1
  upgradeable: 'yes'
  admin: '0x390c1bd56c94e9cc7224f6407446650be64949ad'
value:
  usd: 19
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Replace a validator's hot or cold key through proposeValidatorSet before moving that key's account to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/library/ValidatorLibrary.sol
  line: 108
  has: signers[i] = SignatureLibrary.recoverSigner(
  says: each signature is recovered
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/library/SignatureLibrary.sol
  line: 43
  has: return ECDSA.recover(digest, signature);
  says: recovery is plain ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/library/ValidatorLibrary.sol
  line: 121
  has: signers[i] == validatorsForVerification.validators[j]
  says: the recovered address must equal a stored validator key
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/library/ValidatorLibrary.sol
  line: 147
  has: return 3 * accumulatedPower > 2 * cumulativeValidatorPower;
  says: the matched keys need more than two thirds of the total power
  for:
  - evidence-1
  - what
- id: hot-withdraw
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/DefxBridge.sol
  lines:
  - 569
  - 575
  has: validatorsHotWallets
  says: withdrawal requests are checked against the hot keys
  for:
  - what
- id: propose-fn
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/DefxBridge.sol
  line: 707
  has: function proposeValidatorSet(
  says: proposeValidatorSet proposes a new validator set
  for:
  - action
  - evidence-2
- id: propose-cold
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/DefxBridge.sol
  lines:
  - 735
  - 741
  has: validatorsColdWallets
  says: a proposal is checked against the cold keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: finalize
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/DefxBridge.sol
  lines:
  - 786
  - 791
  has: _updateValidatorSet(
  says: finalizeValidatorSetUpdate installs the proposed hot and cold keys
  for:
  - action
  - evidence-2
  - justification
- id: upgrade
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/DefxBridge.sol
  lines:
  - 87
  - 89
  has: internal override onlyOwner {}
  says: the owner can upgrade the code
  for:
  - admin
  - evidence-2
  - upgradeable
- id: deposit
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/DefxBridge.sol
  lines:
  - 506
  - 510
  has: deposits[i].user,
  says: deposits take tokens from users
  for:
  - whose
- id: payout
  source: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  file: contracts/DefxBridge.sol
  lines:
  - 696
  - 699
  has: requestedWithdrawals[message].user,
  says: withdrawals pay tokens to users
  for:
  - whose
- id: hot-powers
  storage: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  slot: '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0d3f'
  is: '0x0000000000000000000000000000000100000000000000010000000000000001'
  says: the three hot keys have power 1 each
  for:
  - evidence-1
  - what
- id: cold-powers
  storage: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  slot: '0xf3f7a9fe364faab93b216da50a3214154f22a0a2b415b23a84c8169e8b636ee3'
  is: '0x0000000000000000000000000000000100000000000000010000000000000001'
  says: the three cold keys have power 1 each
  for:
  - evidence-1
  - what
- id: hot-len
  storage: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the hot set has three keys
  for:
  - notes
- id: cold-len
  storage: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the cold set has three keys
  for:
  - notes
- id: total
  call: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  fn: cumulativeValidatorPower()(uint64)
  is: '3'
  says: the total power is 3, so all three keys of a set must sign
  for:
  - evidence-1
  - what
- id: cold0
  storage: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  slot: '0xa66cc928b5edb82af9bd49922954155ab7b0942694bea4ce44661d9a8736c688'
  is: '0x000000000000000000000000fd83fbceda734a1c0b897337574c19ea87309e45'
  says: cold key 1
  for:
  - notes
- id: cold1
  storage: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  slot: '0xa66cc928b5edb82af9bd49922954155ab7b0942694bea4ce44661d9a8736c689'
  is: '0x00000000000000000000000007419d31685136a17df54c57129b377f5fad0a1f'
  says: cold key 2
  for:
  - notes
- id: cold2
  storage: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  slot: '0xa66cc928b5edb82af9bd49922954155ab7b0942694bea4ce44661d9a8736c68a'
  is: '0x000000000000000000000000889c0611cb3ff1b16c8708de611865ba26649fbe'
  says: cold key 3
  for:
  - notes
- id: hot0
  storage: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  slot: '0x036b6384b5eca791c62761152d0c79bb0604c104a5fb6f4eb0703f3154bb3db0'
  is: '0x0000000000000000000000005c00857721d34d25d3ebea3178da1e24ee58018a'
  says: hot key 1
  for:
  - notes
- id: hot0-code
  code: '0x5c00857721d34d25d3ebea3178da1e24ee58018a'
  is: empty
  says: hot key 1 has no code
  for:
  - notes
- id: cold1-code
  code: '0x07419d31685136a17df54c57129b377f5fad0a1f'
  is: empty
  says: cold key 2 has no code
  for:
  - notes
- id: pending
  storage: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  slot: '0xa'
  is: '0x000000000000000000000000014d34d800000000000000000000000000000000'
  says: no validator update is pending (its timestamps are 0), so a new proposal is accepted
  for:
  - action
- id: paused
  call: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - notes
- id: locker-threshold
  call: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  fn: lockerThreshold()(uint64)
  is: '2'
  says: two lockers can pause it
  for:
  - notes
- id: impl-slot
  storage: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ca88d12919ecfe0eaf91326a1d9daedf4517b794'
  says: the EIP-1967 implementation slot points to DefxBridge 0xca88d129
  for:
  - proxy_of
  - upgradeable
- id: owner
  call: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  fn: owner()(address)
  is: '0x390c1bd56c94e9cc7224f6407446650be64949ad'
  says: the owner, which can upgrade, is 0x390c1bd5
  for:
  - admin
  - evidence-2
  - upgradeable
- id: owner-slot
  storage: '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  slot: '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300'
  is: '0x000000000000000000000000390c1bd56c94e9cc7224f6407446650be64949ad'
  says: the Ownable storage slot holds the owner 0x390c1bd5
  for:
  - admin
- id: safe-threshold
  call: '0x390c1bd56c94e9cc7224f6407446650be64949ad'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 signatures
  for:
  - evidence-2
- id: safe-owners
  call: '0x390c1bd56c94e9cc7224f6407446650be64949ad'
  fn: getOwners()(address[])
  is:
  - '0x07419d31685136a17df54c57129b377f5fad0a1f'
  - '0xfd83fbceda734a1c0b897337574c19ea87309e45'
  - '0x889c0611cb3ff1b16c8708de611865ba26649fbe'
  says: the Safe's owners are the three cold keys
  for:
  - evidence-2
- id: no1271a
  bytecode: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) call
  for:
  - what
- id: no1271b
  bytecode: '0xca88d12919ecfe0eaf91326a1d9daedf4517b794'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) call
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeaef42356f5893e1043b38b050d6ed6a0231e8b0'
  is: '694543'
  says: the bridge holds 0.69 USDC of deposits
  for:
  - whose
- id: "users-paid"
  source: "0xca88d12919ecfe0eaf91326a1d9daedf4517b794"
  file: "contracts/DefxBridge.sol"
  line: 559
  has: "withdrawals[i].user,"
  says: "the signed request names the user who is to be paid"
  for: [what, justification, notes]
- id: "upgrade-run"
  call: "0xeaef42356f5893e1043b38b050d6ed6a0231e8b0"
  data: "0x4f1ef286000000000000000000000000ca88d12919ecfe0eaf91326a1d9daedf4517b79400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x390c1bd56c94e9cc7224f6407446650be64949ad"
  is: "0x"
  says: "the owner Safe can change the bridge's code"
  for: [justification, action, evidence-2, notes]
- id: "upgrade-other"
  call: "0xeaef42356f5893e1043b38b050d6ed6a0231e8b0"
  data: "0x4f1ef286000000000000000000000000ca88d12919ecfe0eaf91326a1d9daedf4517b79400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0x118cdaa7"
  says: "another account cannot"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r46-eaef4235, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DefxBridge proxy (copy in use of 0xca88d129): withdrawals need all three hot validators'' ECDSA
    signatures, no ERC-1271; the cold set can replace them and the cold-key Safe can upgrade. PQ-17 migration notice,
    INFORMATIONAL. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawals need all three hot keys, settings all three cold keys, ECDSA only; proposeValidatorSet/finalize rotate the sets"
  claims: "2b63f54fbaec8208db1e8c5da64cf2e1cc6ab341e3f7302ad1f5bb276d9db87e"
related:
- defxbridge-eaef4235-validator-signatures
---

## What happens

This bridge pays a user's withdrawal only when all three hot validator keys sign it with ECDSA, and all three cold keys must sign to change a key. If a hot and a cold key take real code, users' deposits stay until the owner upgrades. Users can't make a key vouch.

## Evidence

- [verifyValidatorQuorom](https://etherscan.io/address/0xca88d12919ecfe0eaf91326a1d9daedf4517b794#code) recovers each signature with ECDSA and needs over two thirds of the power, which is all three keys today.
- [The bridge](https://etherscan.io/address/0xeaef42356f5893e1043b38b050d6ed6a0231e8b0#code) can be upgraded by its owner, a 2-of-3 Safe; another account is refused.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of DefxBridge (UUPS; _authorizeUpgrade is onlyOwner). verifyValidatorQuorom (ValidatorLibrary lines 89-141) recovers every signature with ECDSA.recover, adds the power of each distinct stored key it matches and requires 3 x power > 2 x total. The hot and cold sets each hold three keys of power 1, so all three of a set must sign. batchRequestWithdrawals (DefxBridge 569-575) checks the hot set; proposeValidatorSet checks the cold set and can replace both after a 60-second dispute period. One hot key on real code stops withdrawals; the cold keys can replace it while all three still sign.

Who loses: the users named in the requests. Whether they or an operator send the request, neither can make a key vouch, and no direct call replaces a key: unfixed third-party (patterns.md, PQ-17). The bridge held about $19 of priced tokens at the block; the amount doesn't set the rating.

Rated HIGH: users' deposits would lock for good, and an upgrade by a live owner prevents it. The owner is a 2-of-3 Safe of the three cold keys, so its owners' keys migrate with them. The census is asked on #6005 whether a simple upgrade makes such a card LOW.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: neither selector is in the implementation's code.
- Ruled out: a key already with code: all six stored keys have empty code at the block.
- Ruled out: another way out: the source has no withdrawal that skips the hot keys. Two lockers can pause the bridge, not empty it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: users lose and can't make a signer vouch (#6011).

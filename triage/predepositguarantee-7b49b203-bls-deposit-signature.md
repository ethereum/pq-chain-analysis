---
id: predepositguarantee-7b49b203-bls-deposit-signature
format: 2
title: A second Lido PredepositGuarantee gates predeposits on BLS deposit signatures
status: candidate
severity: LOW
justification: The predeposit path checks a BLS deposit signature; at the post-quantum fork deposits stop being
  signed. Lido upgrades.
category: breaks-at-activation
pattern: PQ-25
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x7b49b203a100e326b84886dcc0e2c426f9b8cbbd'
  name:
  project: lido
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x7b49b203a100e326b84886dcc0e2c426f9b8cbbd#code
  proxy_of: '0x85cbc70d06cfd02d176c7e8474636cf9fca414ea'
  copies: 2
  family: '0x5f27e62102bd194d1852e8947792701833cede30fcbf1055d5ed7d520253f9d8'
  upgradeable: 'yes'
  admin: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Ship a post-quantum predeposit path before the fork, or retire this deployment if Lido no longer uses it.
evidence_level: bytecode
checks:
- id: deposit-sig
  source: '0xda24b1fa8a453f5b720c15891dbfbd3b1402592c'
  file: PredepositGuarantee.sol
  line: 274
  has: BLS12_381.verifyDepositMessage(
  says: the predeposit path checks the deposit message's BLS12-381 signature
  for:
  - what
  - evidence-1
  - justification
  - action
- id: avoid-burn
  source: '0xda24b1fa8a453f5b720c15891dbfbd3b1402592c'
  file: PredepositGuarantee.sol
  line: 436
  has: // checking BLS signature to avoid burning the predeposit
  says: predeposit runs that check before it sends the 1-ETH predeposit
  for:
  - what
  - notes
- id: domain
  source: '0xda24b1fa8a453f5b720c15891dbfbd3b1402592c'
  file: PredepositGuarantee.sol
  line: 159
  has: DEPOSIT_DOMAIN = BLS12_381.computeDepositDomain(_genesisForkVersion);
  says: the signature domain is the consensus layer's BLS deposit domain
  for:
  - what
  - evidence-2
- id: pairing-precompile
  source: '0xda24b1fa8a453f5b720c15891dbfbd3b1402592c'
  file: BLS.sol
  line: 92
  has: address internal constant BLS12_PAIRING_CHECK = 0x000000000000000000000000000000000000000F;
  says: the signature check runs on the EIP-2537 pairing precompile 0x0f
  for:
  - what
  - evidence-1
- id: predeposit-fn
  source: '0xda24b1fa8a453f5b720c15891dbfbd3b1402592c'
  file: PredepositGuarantee.sol
  line: 396
  has: function predeposit(
  says: predeposit is the function that runs the signature check
  for:
  - notes
- id: team
  source: '0xda24b1fa8a453f5b720c15891dbfbd3b1402592c'
  file: PredepositGuarantee.sol
  line: 1
  has: 'SPDX-FileCopyrightText: 2025 Lido'
  says: the source carries Lido's copyright
  for:
  - project
- id: proxy-admin
  call: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
  fn: implementation()(address)
  is: '0x3A93C17FC82CC33420d1809dDA9Fb715cc89dd37'
  says: the proxy's admin is itself an upgradeable Lido app proxy, the same admin as the carded PredepositGuarantee
    0xd38500c1
  for:
  - justification
  - action
  - notes
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b49b203a100e326b84886dcc0e2c426f9b8cbbd'
  is: '0'
  says: it holds no ETH at the block
  for:
  - whose
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000085cbc70d06cfd02d176c7e8474636cf9fca414ea"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x5f27e62102bd194d1852e8947792701833cede30fcbf1055d5ed7d520253f9d8"
  says: "the implementation's code hashes to this"
  for: [action, evidence-1, evidence-2, justification, notes, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000da24b1fa8a453f5b720c15891dbfbd3b1402592c"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x5f27e62102bd194d1852e8947792701833cede30fcbf1055d5ed7d520253f9d8"
  says: "so does the code of the contract the source lines are read at"
  for: [action, evidence-1, evidence-2, justification, notes, what]
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- predepositguarantee-d38500c1-bls-deposit-signature
- predepositguarantee-7b49b203-eip2537-preconf
---

## What happens

This Lido stVaults PredepositGuarantee sends a validator's 1-ETH predeposit to the beacon chain only after it checks the deposit message's BLS12-381 signature with the EIP-2537 precompiles. At the post-quantum fork deposits stop being signed and the path stops, until Lido upgrades.

## Evidence

- [predeposit](https://etherscan.io/address/0xda24b1fa8a453f5b720c15891dbfbd3b1402592c#code) checks the deposit message's BLS12-381 signature through the pairing precompile before it predeposits.
- The signature [domain](https://etherscan.io/address/0xda24b1fa8a453f5b720c15891dbfbd3b1402592c#code) is the consensus layer's deposit domain, computed from the genesis fork version.

## Reviewer notes

### Mechanism

predeposit checks each validator's deposit signature with the EIP-2537 pairing precompile (`deposit-sig`, `pairing-precompile`), under the deposit domain computed from the genesis fork version (`domain`), before it sends the 1-ETH predeposit (`predeposit-fn`). EIP-8530 replaces BLS with XMSS and drops deposit signatures, so on its fork day the check fails and predeposits stop. The proxy's admin can upgrade it (`proxy-admin`). The card predepositguarantee-d38500c1-bls-deposit-signature, a contract that runs the same code, gives the full path and the same judgment.

### Checks

- Etherscan shows source for 0x85cbc70d06cfd02d176c7e8474636cf9fca414ea only as a Similar Match of 0xda24b1fa8a453f5b720c15891dbfbd3b1402592c, which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- Every other check of the card predepositguarantee-d38500c1-bls-deposit-signature was asked here at block 26,660,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (no-eth) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-20: first written by tools/copies.py from predepositguarantee-d38500c1-bls-deposit-signature.
- 2026-12-27: code facts corrected (#5760): the implementation has no verified source of its own. Nothing else changes.
- 2026-12-27: a card of its own (#5760): predepositguarantee-d38500c1-bls-deposit-signature is verified at its own address and this one isn't, so it can't repeat that card's facts. Still to be confirmed by a reader.
- 2026-12-30: the text beside the proxy-admin check named this card's own address as the other contract; corrected (#209).

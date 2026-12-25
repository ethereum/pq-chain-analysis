---
id: predepositguarantee-d38500c1-bls-deposit-signature
format: 2
title: A second Lido PredepositGuarantee gates predeposits on BLS deposit signatures
status: confirmed
severity: LOW
justification: 'The predeposit path checks a BLS deposit signature; at the post-quantum fork deposits stop being signed. Lido upgrades.'
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd38500c184a15fef3c82a321587cf0051e243999"
  name: "PredepositGuarantee"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd38500c184a15fef3c82a321587cf0051e243999#code
  proxy_of: "0xda24b1fa8a453f5b720c15891dbfbd3b1402592c"
  copies: 2
  family: '0x5f27e62102bd194d1852e8947792701833cede30fcbf1055d5ed7d520253f9d8'
  upgradeable: "yes"
  admin: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Ship a post-quantum predeposit path before the fork, or retire this deployment if Lido no longer uses it.
evidence_level: source
checks:
- id: deposit-sig
  source: "0xda24b1fa8a453f5b720c15891dbfbd3b1402592c"
  file: PredepositGuarantee.sol
  line: 274
  has: BLS12_381.verifyDepositMessage(
  says: the predeposit path checks the deposit message's BLS12-381 signature
  for: [what, evidence-1, justification, action]
- id: avoid-burn
  source: "0xda24b1fa8a453f5b720c15891dbfbd3b1402592c"
  file: PredepositGuarantee.sol
  line: 436
  has: // checking BLS signature to avoid burning the predeposit
  says: predeposit runs that check before it sends the 1-ETH predeposit
  for: [what, notes]
- id: domain
  source: "0xda24b1fa8a453f5b720c15891dbfbd3b1402592c"
  file: PredepositGuarantee.sol
  line: 159
  has: DEPOSIT_DOMAIN = BLS12_381.computeDepositDomain(_genesisForkVersion);
  says: the signature domain is the consensus layer's BLS deposit domain
  for: [what, evidence-2]
- id: pairing-precompile
  source: "0xda24b1fa8a453f5b720c15891dbfbd3b1402592c"
  file: BLS.sol
  line: 92
  has: address internal constant BLS12_PAIRING_CHECK = 0x000000000000000000000000000000000000000F;
  says: the signature check runs on the EIP-2537 pairing precompile 0x0f
  for: [what, evidence-1]
- id: predeposit-fn
  source: "0xda24b1fa8a453f5b720c15891dbfbd3b1402592c"
  file: PredepositGuarantee.sol
  line: 396
  has: function predeposit(
  says: predeposit is the function that runs the signature check
  for: [notes]
- id: team
  source: "0xda24b1fa8a453f5b720c15891dbfbd3b1402592c"
  file: PredepositGuarantee.sol
  line: 1
  has: 'SPDX-FileCopyrightText: 2025 Lido'
  says: the source carries Lido's copyright
  for: [project]
- id: proxy-admin
  call: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
  fn: implementation()(address)
  is: "0x3A93C17FC82CC33420d1809dDA9Fb715cc89dd37"
  says: the proxy's admin is itself an upgradeable Lido app proxy, the same admin as the carded PredepositGuarantee 0x7b49b203
  for: [justification, action, notes]
- id: no-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xd38500c184a15fef3c82a321587cf0051e243999"
  is: "0"
  says: the proxy holds no ETH at the block
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "T-01a290a0-31fd-73bc-9be8-127936ba87ff, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: predeposit checks the BLS12-381 deposit signature via EIP-2537 (lines 274, 437) before the vault's 1-ETH deposit; the proxy's admin 0x3e40d73e is Lido's upgradeable app proxy, so an upgrade can replace the check."
  claims: "2986037299bc869f2e32529d34bc035a1bea0abbd7cec36141a9d4ae5c67e6e1"
- who: "T-01a291f8-0423-71c9-ada6-7ab690428239, Z.ai GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The deposit-signature path claims hold at the block (source, domain and pairing checks re-read); the proxy admin re-read unchanged."
  claims: "872fb651f857d2417689ff7d2ea53170137aa9094593e367d1444d4c358322d2"
- who: "skylenet:T-01a291f8-0423-71c9-ada6-7ab690428239, Z.ai GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The deposit-signature path claims hold at the block (source, domain and pairing checks re-read); the proxy admin re-read unchanged."
  claims: "6d9f7bacb377c7f997fb5ceec6e3d3ab12eaccd8df98b7d121c4f21c4fa330d7"
related:
- predepositguarantee-7b49b203-eip2537-preconf
- predepositguarantee-f4bf42c6-bls-validator-format
---

## What happens

This Lido stVaults PredepositGuarantee sends a validator's 1-ETH predeposit to the beacon chain only after it checks the deposit message's BLS12-381 signature with the EIP-2537 precompiles. At the post-quantum fork deposits stop being signed and the path stops, until Lido upgrades.

## Evidence

- [predeposit](https://etherscan.io/address/0xda24b1fa8a453f5b720c15891dbfbd3b1402592c#code) checks the deposit message's BLS12-381 signature through the pairing precompile before it predeposits.
- The signature [domain](https://etherscan.io/address/0xda24b1fa8a453f5b720c15891dbfbd3b1402592c#code) is the consensus layer's deposit domain, computed from the genesis fork version.

## Reviewer notes

### Mechanism

`predeposit` (line 396) locks the node operator's guarantee, then for each validator checks the deposit signature (`verifyDepositMessage`, line 274, through `BLS12_381.verifyDepositMessage` in BLS.sol, which runs the EIP-2537 pairing precompile 0x0f, line 92) with the domain from `computeDepositDomain(genesisForkVersion)` (line 159), before sending the predeposit (line 436). EIP-8530 replaces BLS with XMSS and drops deposit signatures, so on its fork day the check fails and predeposits stop. The proxy is an OssifiableProxy whose admin, 0x3e40d73e, is a live Lido app proxy, so Lido can upgrade it (LOW). It holds no ETH at the block: operators' guarantees pass through it only while a vault uses it.

### Checks

- Header facts: this address alone, at block 26,660,000; an OssifiableProxy of PredepositGuarantee 0xda24b1fa, the same source lines as the carded proxy 0x7b49b203 (implementation 0x85cbc70d) and 0xf4bf42c6.
- Scan: runtime code deployed since Pectra that calls the EIP-2537 precompiles (#3762); not a row of review/ and no card or entry names this proxy (tools/find.py). Found from Upgraded(0xda24b1fa) logs.
- Ruled out: an operator set's own committee: the keys checked are Ethereum validators' deposit keys (PQ-25, not PQ-6).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3762.
- 2026-12-19: confirmed for task #3822: every check re-run at block 26,660,000; LOW re-judged: the proxy's admin is Lido's upgradeable app proxy, so an upgrade can replace the BLS deposit check; the predeposit path is live at the block.

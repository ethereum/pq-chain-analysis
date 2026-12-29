---
id: drandquicknet-f7f785d0-drand-beacon
format: 2
title: DrandQuicknet checks drand rounds with a BLS key a quantum computer can recover
status: confirmed
severity: MEDIUM
justification: "The verifier is public to any consumer and its key cannot change (no owner, no proxy): consumers must move."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-28
block: 26731353
contract:
  address: "0xf7f785d0f234d79c83bded8d624f6cd326182194"
  name: "DrandQuicknet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf7f785d0f234d79c83bded8d624f6cd326182194#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Contracts that read rounds from it move to a post-quantum randomness source; this code cannot change."
evidence_level: source
checks:
- id: pairing
  source: "0xf7f785d0f234d79c83bded8d624f6cd326182194"
  file: DrandQuicknet.sol
  lines: [92, 95]
  has: "bytes memory input = abi.encodePacked(h, PK, signature, NEG_G2); (bool ok, bytes memory out) = PAIRING.staticcall(input); if (!ok || out.length != 32) revert PrecompileFailed(PAIRING); return uint256(bytes32(out)) == 1;"
  says: verify accepts a round only when the BLS12-381 pairing of its signature against the key PK holds
  for: [what, evidence-1]
- id: pairing-precompile
  source: "0xf7f785d0f234d79c83bded8d624f6cd326182194"
  file: DrandQuicknet.sol
  line: 39
  has: "address private constant PAIRING = address(0x0f);"
  says: the pairing is the BLS12-381 pairing precompile of EIP-2537
  for: [what]
- id: key-constant
  source: "0xf7f785d0f234d79c83bded8d624f6cd326182194"
  file: DrandQuicknet.sol
  line: 53
  has: "bytes private constant PK ="
  says: the drand public key is a constant of the code
  for: [what, evidence-1, justification, action]
- id: no-proxy
  storage: "0xf7f785d0f234d79c83bded8d624f6cd326182194"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [justification, notes]
- id: consumer
  call: "0x5bf75ada6a2b9a73d12342b08cf128913a76f3a9"
  fn: "DRAND()(address)"
  is: "0xf7f785d0f234d79c83bded8d624f6cd326182194"
  says: the raffle account that runs UGPWinners reads its rounds from this verifier
  for: [notes]
sources:
- who: "skylenet:T-01a2be7e-376b-747c-abad-0806d1f6d783, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (DrandQuicknet.sol:86-96) runs one BLS12-381 pairing (0x0f) against the constant drand quicknet PK (line 53); no owner, setter or proxy slot, and the raffle account's DRAND() names it"
  claims: "c98a817952dfca8e759c5c5afe7116a02d3a361b35f392b02755f10eb8adb257"
related:
- drandquicknet-9ab9cbee-drand-beacon
- contract-5bf75ada-drand-round
---

## What happens

DrandQuicknet checks drand quicknet rounds with a BLS12-381 pairing against drand's key, fixed in code. A quantum computer recovers drand's secret key and computes every round in advance; BLS signatures are unique, so it learns rounds early but cannot choose them.

## Evidence

- In the [verified source](https://etherscan.io/address/0xf7f785d0f234d79c83bded8d624f6cd326182194#code), verify checks a round's signature with the BLS12-381 pairing precompile against a public key fixed in code.

## Reviewer notes

### Mechanism

verify(round, signature) (DrandQuicknet.sol 86-96) hashes the round to G1 (map 0x10, add 0x0b) and runs one pairing check (0x0f) against the constant PK. It is a public view function, so any contract can rely on it. No owner, no proxy, no setter: nothing can change the key or the check. A separate deployment from DrandQuicknet at 0x9ab9cbee, with different code. One consumer: the account 0x5bf75ada, which runs UGPWinners through an EIP-7702 delegation and draws raffle winners from a round's signature (its own card).

### Checks

- eth_getCode at block 26,731,353: 3,579 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,731,353: no answer
- Sourcify for 0xf7f785d0f234d79c83bded8d624f6cd326182194: verified, name DrandQuicknet
- value at block 26,731,353: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26731353.
- 2026-12-28: filed for #6226; created at block 26,727,727, read beside the confirmed card on 0x9ab9cbee.
- 2026-12-29: confirmed for #6268 by a reader outside skylenet; the only contract found that reads it is the raffle account.

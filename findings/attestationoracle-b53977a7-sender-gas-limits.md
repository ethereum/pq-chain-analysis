---
id: attestationoracle-b53977a7-sender-gas-limits
format: 2
title: Forest Road attestations sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: A real attestation fails at its sender's gas limit under the change; the code fixes no gas amount.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb53977a70d755a56d3ce26926acb4c33f7861c61'
  name: AttestationOracle
  project: forest-road
  code: verified
  code_url: https://etherscan.io/address/0x870deb459512099e70e9a640cf3140a0d969fc18#code
  proxy_of: '0x870deb459512099e70e9a640cf3140a0d969fc18'
  copies: 2
  family: 1268274390bb20ff5e70a60c6ceef038
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 209
impact: liveness
action: Re-estimate the gas limit of attest transactions for EIP-8151's dearer signature checks before activation.
evidence_level: executed
checks:
- id: rec
  source: '0x870deb459512099e70e9a640cf3140a0d969fc18'
  file: src/AttestationOracle.sol
  line: 227
  has: address signer = ECDSA.recover(digest, signatures[i]);
  says: attest recovers each signature with OpenZeppelin ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role
  source: '0x870deb459512099e70e9a640cf3140a0d969fc18'
  file: src/AttestationOracle.sol
  line: 229
  has: if (!hasRole(Roles.ATTESTER_ROLE, signer)) revert Oracle_NotAttester(signer);
  says: each recovered signer must hold the attester role
  for:
  - what
- id: oz
  source: '0x870deb459512099e70e9a640cf3140a0d969fc18'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses Solidity's ecrecover, which forwards all remaining gas
  for:
  - evidence-2
  - justification
  - what
- id: dc
  source: '0xb53977a70d755a56d3ce26926acb4c33f7861c61'
  file: '@openzeppelin/contracts/proxy/Proxy.sol'
  line: 31
  has: delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy forwards all gas to the implementation
  for:
  - evidence-2
  - what
- id: team
  source: '0x870deb459512099e70e9a640cf3140a0d969fc18'
  file: src/AttestationOracle.sol
  line: 101
  has: __EIP712_init("ForestRoadAttestationOracle", "1");
  says: the verified source names Forest Road as the oracle's team
  for:
  - project
- id: tx
  tx: '0x19c8dba05ec254f0cbd1ef66ac5b77795aa5f2e45fb660544e367f0c547d7182'
  to: '0xb53977a70d755a56d3ce26926acb4c33f7861c61'
  ok: true
  says: a real attestation sent to this oracle succeeded
  for:
  - action
  - evidence-1
- id: r-today
  replay: '0x19c8dba05ec254f0cbd1ef66ac5b77795aa5f2e45fb660544e367f0c547d7182'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - evidence-1
  - what
- id: r-8151
  replay: '0x19c8dba05ec254f0cbd1ef66ac5b77795aa5f2e45fb660544e367f0c547d7182'
  run: eip8151
  ok: false
  says: under EIP-8151 the same transaction, with its own gas limit, reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx2
  tx: '0x206a83787caf23aea9ffcbb0425c269da0355865f46f4db86120fafe7c0b1f90'
  to: '0xb53977a70d755a56d3ce26926acb4c33f7861c61'
  ok: true
  says: another real attestation sent to this oracle succeeded
  for:
  - evidence-3
- id: r2-today
  replay: '0x206a83787caf23aea9ffcbb0425c269da0355865f46f4db86120fafe7c0b1f90'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - evidence-3
  - what
- id: r2-8151
  replay: '0x206a83787caf23aea9ffcbb0425c269da0355865f46f4db86120fafe7c0b1f90'
  run: eip8151
  ok: true
  says: under EIP-8151 this attestation still succeeds
  for:
  - evidence-3
  - what
- id: paused
  call: '0xb53977a70d755a56d3ce26926acb4c33f7861c61'
  fn: paused()(bool)
  is: 'false'
  says: submissions are not paused at the block
  for:
  - notes
- id: att1
  call: '0xb53977a70d755a56d3ce26926acb4c33f7861c61'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9'
  - '0x759c2cd90594fdb114c5d37c5c3ea78a0033ed35'
  is: 'true'
  says: the first recovered signer holds the attester role
  for:
  - notes
- id: att2
  call: '0xb53977a70d755a56d3ce26926acb4c33f7861c61'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9'
  - '0xe2e544eded1189b8a5bda86a6f474011a397efb0'
  is: 'true'
  says: the second recovered signer holds the attester role
  for:
  - notes
- id: thr
  call: '0xb53977a70d755a56d3ce26926acb4c33f7861c61'
  fn: threshold(uint8)(uint8)
  args:
  - '2'
  is: '2'
  says: credit-issued attestations need two attester signatures
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b53977a7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Forest Road attestation oracle (verified): a real attestation (gas limit 157,875, 2,401 spare) reverts
    in the EIP-8151 replay because two recoveries cost about 6,200 more; ecrecover and the proxy''s delegatecall
    forward all remaining gas, so a higher sender limit fixes it. PQ-18, LOW, candidate (no more-gas replay). Refuter
    agrees. The attester-with-code replay is a separate migration notice.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Receipt of 0x19c8dba0: limit 157,875, used 155,474, two signatures; 2,401 margin is below EIP-8151's extra recovery cost, and attest forwards all gas (ECDSA.sol:148)."
  claims: "04785dcc732fce97a31284db8a39f4962bee4f24ca5b13bedac8ca4f50d9e9c7"
related: []
---

## What happens

This oracle records a fact when enough registered attesters sign it, and recovers each signature with ECDSA using all remaining gas. Under EIP-8151 a real attestation sent with a tight gas limit reverts, while another sent to it passes.

## Evidence

- [This attestation](https://etherscan.io/tx/0x19c8dba05ec254f0cbd1ef66ac5b77795aa5f2e45fb660544e367f0c547d7182) succeeded; replayed under EIP-8151 as sent, it reverts.
- [attest](https://etherscan.io/address/0x870deb459512099e70e9a640cf3140a0d969fc18#code) recovers each signature with OpenZeppelin ECDSA, which calls the precompile with all remaining gas.
- [Another attestation](https://etherscan.io/tx/0x206a83787caf23aea9ffcbb0425c269da0355865f46f4db86120fafe7c0b1f90) to this oracle succeeds when replayed under EIP-8151.

## Reviewer notes

### Mechanism

The proxy delegatecalls its implementation with gas() (Proxy.sol line 31). attest (AttestationOracle.sol lines 130-272) checks expiry, asOf, the kind's threshold and the digest, then recovers each signature with OpenZeppelin ECDSA.recover (line 227), whose ecrecover call forwards all remaining gas (ECDSA.sol line 148), and requires ATTESTER_ROLE for each ascending signer (line 229). No gas amount is fixed in code. Transaction 0x19c8dba0 (block 26,339,696, gas limit 157,875, two signatures, kind CreditIssued, threshold 2) used 155,474 gas today; under EIP-8151 the replay reverts after 155,921, consistent with running out of gas inside the delegatecall and the proxy bubbling the failure with the 1/64 it kept. Transaction 0x206a8378 (another sender, gas limit 500,000, two signatures) used 103,576 today and 109,776 under EIP-8151 and succeeds: 6,200 more. The oracle is not paused at the block, and both recovered attesters hold ATTESTER_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: ECDSA.recover forwards all gas to the precompile (ECDSA.sol line 148) and the proxy forwards gas() (Proxy.sol line 31).
- Ruled out: a paused oracle: paused() is false at the block.
- Ruled out: a separate migration notice on the same contract: replay 0x206a8378 fails under EIP-8151 when the attester's account has real code (run eip8151_signer_code) and passes with an EIP-7702 delegation; attesters are a stored role the admin can replace. That is a notice of its own, not folded here.

### Questions

- Does transaction 0x19c8dba05ec254f0cbd1ef66ac5b77795aa5f2e45fb660544e367f0c547d7182 succeed under EIP-8151 with a higher gas limit? The dossier lists no eip8151_more_gas run for it; that more gas fixes it rests on the code forwarding all gas and on 0x206a8378 passing under EIP-8151 with a 500,000 limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: registry-cafea2c5-rotate-signer-before-migrating
format: 2
title: 'Registry: replace a signer before its account moves to real code'
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcafea2c575550512582090aa06d0a069e7236b9e'
  name: Registry
  code: verified
  code_url: https://etherscan.io/address/0xcafeac64cbe73e6e8973b52cdae8982de6fb500e#code
  proxy_of: '0xcafeac64cbe73e6e8973b52cdae8982de6fb500e'
  copies: 2
  family: 0972218b464c483401b1ff1c68664a14
  upgradeable: 'yes'
  admin: '0xcafea6063d4ec6b045d9676e58897c1f0882ca32'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3163
impact: liveness
action: Before the KYC signer's account moves to real code, have the governor name another key with setKycAuthAddress.
evidence_level: source
checks:
- id: recover
  source: '0xcafeac64cbe73e6e8973b52cdae8982de6fb500e'
  file: contracts/modules/governance/Registry.sol
  line: 132
  has: address signer = recoverSigner(message, signature);
  says: join recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcafeac64cbe73e6e8973b52cdae8982de6fb500e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcafeac64cbe73e6e8973b52cdae8982de6fb500e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xcafeac64cbe73e6e8973b52cdae8982de6fb500e'
  file: contracts/modules/governance/Registry.sol
  line: 133
  has: require(membersMeta.kycAuthAddress == signer, InvalidSignature());
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xcafeac64cbe73e6e8973b52cdae8982de6fb500e'
  file: contracts/modules/governance/Registry.sol
  lines: [184, 185]
  has: 'membersMeta.kycAuthAddress = _kycAuthAddress;'
  says: setKycAuthAddress, governor only, writes the signer join checks
  for:
  - action
  - justification
  - what
- id: holder-rotates
  call: '0xcafea2c575550512582090aa06d0a069e7236b9e'
  data: '0x549a65f40000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11'
  from: '0xcafea6063d4ec6b045d9676e58897c1f0882ca32'
  is: '0x'
  says: the governor's direct call names a new signer at the block
  for:
  - action
  - justification
- id: stranger-refused
  call: '0xcafea2c575550512582090aa06d0a069e7236b9e'
  data: '0x549a65f40000000000000000000000005a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11'
  from: '0x7777777777777777777777777777777777777713'
  reverts_with: '0xe0a8b920'
  says: another account's call is refused
  for:
  - action
  - justification
- id: signer-code
  code: '0x176c27973e0229501d049de626d50918dda24656'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0xe3ce7176ae739040e87ec68e4f6b522faf3c619bf9ac897823b39cf2404542a3'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: still-runs
  call: '0xcafea2c575550512582090aa06d0a069e7236b9e'
  data: '0xd8d527130000000000000000000000007e57000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 2000000000000000
  reverts_with: '0x8baa579f'
  says: 'a join that pays the fee with a wrong signature passes every other test and stops at the signature (InvalidSignature)'
  for: [notes]
- id: not-paused
  call: '0xcafea2c575550512582090aa06d0a069e7236b9e'
  fn: getPauseConfig()(uint256)
  is: '0'
  says: 'no function is paused'
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Registry accepts a call to join only with an ECDSA signature of an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. The governor names another signer with setKycAuthAddress.

## Evidence

- [join](https://etherscan.io/address/0xcafeac64cbe73e6e8973b52cdae8982de6fb500e#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setKycAuthAddress](https://etherscan.io/address/0xcafeac64cbe73e6e8973b52cdae8982de6fb500e#code) lets the governor name another signer by a direct call.
- Its latest signed [transaction](https://etherscan.io/tx/0xe3ce7176ae739040e87ec68e4f6b522faf3c619bf9ac897823b39cf2404542a3) on record recovered [0x176c…4656](https://etherscan.io/address/0x176c27973e0229501d049de626d50918dda24656), an account without code.

## Reviewer notes

### Mechanism

join (contracts/modules/governance/Registry.sol, line 123) recovers a signer on line 132 and tests it on line 133 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setKycAuthAddress (lines 184-185, onlyGovernor) writes it; the governor's direct call succeeds at the block and another account's is refused. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: join has no window or cap, and nothing is paused (checks `still-runs`, `not-paused`). It last recovered a signature on record on 2026-11-13, recovering 0x176c…4656; 3,163 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): its action names a function that checks the signature, not one that replaces the signer.
- 2026-12-28: re-read: the action named the mint, not the setter; the governor's setKycAuthAddress replaces the signer by a direct call, so the card is covered and returns to fixed/.

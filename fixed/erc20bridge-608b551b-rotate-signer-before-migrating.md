---
id: erc20bridge-608b551b-rotate-signer-before-migrating
format: 2
title: Erc20Bridge relayer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Withdrawals need the relayer's signature; the owner can replace the relayer before its account takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x608b551be965f4274a4bf605a23e4a755d8fcb12'
  name: Erc20Bridge
  code: verified
  code_url: https://etherscan.io/address/0x1178fc99d9aed87673029b6a2de09783a4db5101#code
  proxy_of: '0x1178fc99d9aed87673029b6a2de09783a4db5101'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2d927074bc0d778cc604ca7a9c3ca3301143b6db'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the relayer with setRelayer before moving the relayer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x1178fc99d9aed87673029b6a2de09783a4db5101'
  file: Erc20Bridge.sol
  line: 720
  has: contract Erc20Bridge is OwnableUpgradeable
  says: the contract is named Erc20Bridge
  for:
  - name
- id: implslot
  storage: '0x608b551be965f4274a4bf605a23e4a755d8fcb12'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001178fc99d9aed87673029b6a2de09783a4db5101'
  says: the EIP-1967 implementation slot names the implementation
  for:
  - proxy_of
  - upgradeable
- id: adminslot
  storage: '0x608b551be965f4274a4bf605a23e4a755d8fcb12'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000002d927074bc0d778cc604ca7a9c3ca3301143b6db'
  says: the EIP-1967 admin slot names the proxy admin
  for:
  - admin
  - upgradeable
- id: recover
  source: '0x1178fc99d9aed87673029b6a2de09783a4db5101'
  file: Erc20Bridge.sol
  lines:
  - 925
  - 983
  has: address recoveredAddress = digest.recover(signature);
  says: withdraw recovers the signer of its digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1178fc99d9aed87673029b6a2de09783a4db5101'
  file: Erc20Bridge.sol
  line: 966
  has: 'require(recoveredAddress == relayer, "Erc20Bridge: invalid signature");'
  says: the recovered address must equal the stored relayer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x1178fc99d9aed87673029b6a2de09783a4db5101'
  file: Erc20Bridge.sol
  lines:
  - 831
  - 833
  has: function setRelayer(address _relayer) external onlyOwner
  says: setRelayer replaces the relayer and is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x1178fc99d9aed87673029b6a2de09783a4db5101'
  file: Erc20Bridge.sol
  lines:
  - 570
  - 572
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the owner
  for:
  - action
  - evidence-2
  - what
- id: relayer
  call: '0x608b551be965f4274a4bf605a23e4a755d8fcb12'
  fn: relayer()(address)
  is: '0xd63FA7aaFE97728950CfC3a784A3E42ff3906373'
  says: the proxy's stored relayer
  for:
  - what
- id: rcode
  code: '0xd63fa7aafe97728950cfc3a784a3e42ff3906373'
  is: empty
  says: the relayer account holds no code
  for:
  - what
- id: rnonce
  nonce: '0xd63fa7aafe97728950cfc3a784a3e42ff3906373'
  is: 0
  says: the relayer account has sent no transaction
  for:
  - what
- id: owner
  call: '0x608b551be965f4274a4bf605a23e4a755d8fcb12'
  fn: owner()(address)
  is: '0x270ee0BA3E345b582eb3880523bad58570BD95be'
  says: the proxy's stored owner
  for:
  - action
  - justification
  - what
- id: ocode
  code: '0x270ee0ba3e345b582eb3880523bad58570bd95be'
  is: empty
  says: the owner account holds no code
  for:
  - notes
- id: ononce
  nonce: '0x270ee0ba3e345b582eb3880523bad58570bd95be'
  is: 29
  says: the owner account has sent 29 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x608b551b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Withdrawals need the relayer''s signature; the owner can replace the relayer
    before its account takes real code.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers via digest.recover and requires == relayer (Erc20Bridge.sol:966); setRelayer onlyOwner (831-833); relayer has no code, nonce 0 at block"
  claims: "07920611eece53075b309ed609e171b958c62478276cb066f8772320e35ba2c7"
related: []
---

## What happens

Erc20Bridge withdraw requires the signature to recover to the stored relayer. The relayer account holds no code and its nonce is 0; the owner can replace it with setRelayer. A relayer that moves its account to real code stops being accepted.

## Evidence

- [withdraw](https://etherscan.io/address/0x1178fc99d9aed87673029b6a2de09783a4db5101#code) recovers the signature and requires it to equal the relayer.
- [setRelayer](https://etherscan.io/address/0x1178fc99d9aed87673029b6a2de09783a4db5101#code) is restricted to the owner.

## Reviewer notes

### Mechanism

recover and compare: withdraw recovers the signature of its digest and requires the result to equal the stored relayer. setter and guard: setRelayer is owner-only. relayer, rcode, rnonce: the relayer read through the proxy, its code and nonce. owner, ocode, ononce: the owner read through the proxy, its code and nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: name, implslot, adminslot show the proxy facts. recover shows the whole withdraw function; it holds the recovery and the compare to the relayer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

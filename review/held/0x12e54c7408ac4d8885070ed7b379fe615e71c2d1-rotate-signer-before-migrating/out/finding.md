---
id: foreignswap-12e54c74-rotate-signer-before-migrating
format: 2
title: Claim key signatures stop counting once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims signed by the stored key stop counting if its account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12e54c7408ac4d8885070ed7b379fe615e71c2d1'
  name: ForeignSwap
  code: verified
  code_url: https://etherscan.io/address/0x3e6aea7bf4eff3dbab596c19101a336063c5ea54#code
  proxy_of: '0x3e6aea7bf4eff3dbab596c19101a336063c5ea54'
  copies: 2
  family: a461edd362dd13300da8abd1064facb2
  upgradeable: 'yes'
  admin: '0x8541e85fe86c6340682cfe135d6fce3cb5bddc65'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Stop relying on the stored key for claims before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x3e6aea7bf4eff3dbab596c19101a336063c5ea54'
  file: /home/imkrish/axion/axion-contracts-old/contracts/ForeignSwap.sol
  line: 17
  has: contract ForeignSwap is IForeignSwap, Initializable, AccessControlUpgradeable {
  says: the contract is named ForeignSwap
  for:
  - name
- id: ecdsa
  source: '0x3e6aea7bf4eff3dbab596c19101a336063c5ea54'
  file: /home/imkrish/axion/axion-contracts-old/contracts/ForeignSwap.sol
  lines:
  - 153
  - 160
  has: return ECDSAUpgradeable.recover(messageHash, signature) == signerAddress;
  says: check recovers the signature with ECDSA and compares it with signerAddress
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x3e6aea7bf4eff3dbab596c19101a336063c5ea54'
  file: /home/imkrish/axion/axion-contracts-old/contracts/ForeignSwap.sol
  lines:
  - 187
  - 190
  has: check(amount, signature),
  says: claimFromForeign requires check to pass
  for:
  - justification
  - what
- id: signer
  call: '0x12e54c7408ac4d8885070ed7b379fe615e71c2d1'
  fn: signerAddress()(address)
  is: '0x849d89FfA8F91fF433A3A1D23865d15C8495Cc7B'
  says: the stored signer address
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b'
  is: empty
  says: the signer's account holds no code
  for:
  - action
  - justification
  - what
- id: signernonce
  nonce: '0x849d89ffa8f91ff433a3a1d23865d15c8495cc7b'
  is: 44
  says: the signer has sent 44 transactions
  for:
  - what
- id: implslot
  storage: '0x12e54c7408ac4d8885070ed7b379fe615e71c2d1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003e6aea7bf4eff3dbab596c19101a336063c5ea54'
  says: the proxy's implementation slot names the implementation
  for:
  - proxy_of
- id: adminslot
  storage: '0x12e54c7408ac4d8885070ed7b379fe615e71c2d1'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008541e85fe86c6340682cfe135d6fce3cb5bddc65'
  says: the proxy's admin slot names its admin
  for:
  - admin
- id: upgrade
  source: '0x12e54c7408ac4d8885070ed7b379fe615e71c2d1'
  file: contracts/proxy/AdminUpgradeabilityProxy.sol
  line: 88
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy's upgradeTo is restricted by ifAdmin
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews: []
related: []
---

## What happens

claimFromForeign requires a signature that ECDSA recovers to the stored signer address. That signer's account holds no code and has sent 44 transactions.

## Evidence

- [check](https://etherscan.io/address/0x3e6aea7bf4eff3dbab596c19101a336063c5ea54#code) compares the ECDSA-recovered address with signerAddress.

## Reviewer notes

### Mechanism

ecdsa and claim show claimFromForeign requires check(), which compares the recovered address with signerAddress. signer, signercode and signernonce read the current signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for a signer with code: the ecdsa check covers the whole check function and it has no such branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

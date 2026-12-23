---
id: noerrakmsapplicationfactory-318771ec-fixed-signer
format: 2
title: 'No new agent application can be created once the approver key takes real code'
status: confirmed
severity: 'INFORMATIONAL'
justification: 'Works until the approver''s account takes real code; the approver is immutable and applicants cannot make it vouch.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x318771ec561b8cf5cb67130314cd89078aadc0d7"
  name: "NoerraKmsApplicationFactory"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x318771ec561b8cf5cb67130314cd89078aadc0d7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: 'Deploy a factory with a new approver, and point applicants to it, before the approver''s account takes real code.'
evidence_level: source
checks:
- id: compare
  source: '0x318771ec561b8cf5cb67130314cd89078aadc0d7'
  file: src/agents/NoerraKmsApplicationPolicy.sol
  lines:
  - 64
  - 65
  has: approval) == approver
  says: the recovered signer must equal approver
  for:
  - what
  - evidence-1
  - justification
  - action
- id: immutable
  source: '0x318771ec561b8cf5cb67130314cd89078aadc0d7'
  file: src/agents/NoerraKmsApplicationPolicy.sol
  line: 42
  has: address public immutable approver;
  says: approver is an immutable, set only in the constructor
  for:
  - what
  - evidence-1
  - justification
  - action
- id: open
  source: '0x318771ec561b8cf5cb67130314cd89078aadc0d7'
  file: src/agents/NoerraKmsApplicationPolicy.sol
  line: 39
  has: anyone can pay to create them
  says: the source says anyone may create an application
  for:
  - what
  - notes
- id: sample
  tx: '0x6a5d7e5172a2ee36f7b0d7f0115ffdca27893df77b18c6bbf0371c37ea4537ae'
  to: '0x318771ec561b8cf5cb67130314cd89078aadc0d7'
  ok: true
  says: an application was created with the approver's signature
  for:
  - evidence-2
  - notes
- id: passes
  call: '0x318771ec561b8cf5cb67130314cd89078aadc0d7'
  data: '0xb237d74181a0c56fb6e45c72d65a26b63f27ed52037b78590971b47112b88119df2eaa5d8db40cb23008d6213668b5816702d100b37b859a8a5bfd18d938ae3a1b3715bd93cdaa3d5fb172a847b6423c9a9f03041ef2747bf5179d7b930ed0c5298c95af0000000000000000000000000000000000000000000000000000000000000001b59762eb2e6a0c2f7e3f2b61650f2a2ebb25562ad6f831d43c5abbba6a76f49f00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041a037dab79ce4383b96a153928ef77a1b1666526dec4e8afbf266c1bd4b129dcb224486b57bf21bfc11a04338c4cdccc5e1841f3071051c25fcd0e3d5abd6a8c71c00000000000000000000000000000000000000000000000000000000000000'
  at: 26259585
  from: '0x1111111111111111111111111111111111111122'
  is: '0x00000000000000000000000059e5bb0b23eaf07e0925ee8886218b63de99f8e3'
  says: one block before it was mined, that creation passes when any other account sends it
  for:
  - what
  - evidence-2
  - notes
- id: altered
  call: '0x318771ec561b8cf5cb67130314cd89078aadc0d7'
  data: '0xb237d74181a0c56fb6e45c72d65a26b63f27ed52037b78590971b47112b88119df2eaa5d8db40cb23008d6213668b5816702d100b37b859a8a5bfd18d938ae3a1b3715bd93cdaa3d5fb172a847b6423c9a9f03041ef2747bf5179d7b930ed0c5298c95af0000000000000000000000000000000000000000000000000000000000000001b59762eb2e6a0c2f7e3f2b61650f2a2ebb25562ad6f831d43c5abbba6a76f49f00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041a037dab71ce4383b96a153928ef77a1b1666526dec4e8afbf266c1bd4b129dcb224486b57bf21bfc11a04338c4cdccc5e1841f3071051c25fcd0e3d5abd6a8c71c00000000000000000000000000000000000000000000000000000000000000'
  at: 26259585
  from: '0x1111111111111111111111111111111111111122'
  reverts: true
  says: with one digit of the approver's signature changed it is refused
  for:
  - what
  - evidence-2
  - notes
  - justification
- id: key-get
  call: '0x318771ec561b8cf5cb67130314cd89078aadc0d7'
  fn: approver()(address)
  is: '0xa8a03bc81f678fe77ba2fb870bacb105b48509f9'
  says: the approver at the block
  for:
  - evidence-3
- id: key-code
  code: '0xa8a03bc81f678fe77ba2fb870bacb105b48509f9'
  is: empty
  says: the approver's account has no code
  for:
  - evidence-3
- id: key-nonce
  nonce: '0xa8a03bc81f678fe77ba2fb870bacb105b48509f9'
  is: 8
  says: the approver's account has sent 8 transactions
  for:
  - notes
- id: no-1271
  bytecode: '0x318771ec561b8cf5cb67130314cd89078aadc0d7'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
  - action
sources:
- study: ecrecover-caller-census
  who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a178-5a3c-75c3-9849-a7a7991ee829, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified source requires the immutable approver's signature for createApplication, the sampled creation passes from an unrelated account one block before and fails with one digit changed, and existing applications keep working."
  claims: "53ff61e42e6140d45949d11274bd01446b68415c3cdf1cad1175a3eca9ac35a7"
related: []
---

## What happens

This factory creates an agent application only with an approval signed by one key, fixed when it was deployed. If that key's account takes real code, no new application can be created. Anyone may send the call, but cannot make the key vouch, and nothing replaces it.

## Evidence

- [createApplication](https://etherscan.io/address/0x318771ec561b8cf5cb67130314cd89078aadc0d7#code) requires the recovered signer to equal `approver`, an immutable.
- [A creation](https://etherscan.io/tx/0x6a5d7e5172a2ee36f7b0d7f0115ffdca27893df77b18c6bbf0371c37ea4537ae) passes from any account; with the approval's signature changed it is refused.
- The [approver](https://etherscan.io/address/0xa8a03bc81f678fe77ba2fb870bacb105b48509f9) has no code today.

## Reviewer notes

### Mechanism

createApplication hashes the application's terms and a salt, recovers the approver's signature over them, and deploys a NoerraKmsApplicationPolicy at a predicted address. Applications that exist already answer isAppAllowed without any signature, so they keep working. The factory has no owner, setter or upgrade.

### Checks

- eth_getCode at block 26,660,000: 4,301 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Routescan for 0x318771ec561b8cf5cb67130314cd89078aadc0d7: verified, name NoerraKmsApplicationFactory
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- All four creations so far were sent by the approver's own account.
- The project's recovery verifier is noerrakmsrecoveryverifier-bc228567-fixed-signer; it trusts another key.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read from the verified source, a real call and the state at the block for #4709 (census rows whose sampled call recovered its sender's own key), and filed: the approver sent the sampled call, but the contract takes it from anyone.

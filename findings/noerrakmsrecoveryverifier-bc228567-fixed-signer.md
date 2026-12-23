---
id: noerrakmsrecoveryverifier-bc228567-fixed-signer
format: 2
title: Agent-account recovery evidence fails here once the KMS root key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the KMS root's account takes real code; the root is immutable and the registrants cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0xbc228567c38c3055258c2606af232dc9823e0a6d"
  name: "NoerraKmsRecoveryVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbc228567c38c3055258c2606af232dc9823e0a6d#code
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
action: Open new agent accounts on a verifier with a new KMS root before this root's account takes real code; old ones cannot switch.
evidence_level: source
checks:
- id: kms-compare
  source: "0xbc228567c38c3055258c2606af232dc9823e0a6d"
  file: src/agents/NoerraKmsRecoveryVerifier.sol
  lines: [49, 50]
  has: == kmsRoot
  says: the KMS certificate's recovered signer must equal kmsRoot
  for:
  - what
  - evidence-1
  - justification
  - action
- id: immutable
  source: "0xbc228567c38c3055258c2606af232dc9823e0a6d"
  file: src/agents/NoerraKmsRecoveryVerifier.sol
  line: 16
  has: address public immutable kmsRoot;
  says: kmsRoot is an immutable, set only in the constructor
  for:
  - what
  - evidence-1
  - justification
- id: signer
  call: "0xbc228567c38c3055258c2606af232dc9823e0a6d"
  fn: kmsRoot()(address)
  is: "0xc5Aa209912C571474D5C3CAB9DD8EE8cC6E00FF5"
  says: the KMS root at the block
  for:
  - what
  - evidence-2
- id: signer-code
  code: "0xc5aa209912c571474d5c3cab9dd8ee8cc6e00ff5"
  is: empty
  says: the KMS root account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: "0xc5aa209912c571474d5c3cab9dd8ee8cc6e00ff5"
  is: 0
  says: the KMS root has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: registration
  tx: "0xf5605af36dffe8482e2c1ce374cdf6fdf0fa5e10247753db043d77e432cd687d"
  to: "0xbc228567c38c3055258c2606af232dc9823e0a6d"
  ok: true
  says: a registrant, not the KMS root, registered recovery evidence that passed the KMS certificate check
  for:
  - evidence-3
  - what
- id: account
  call: "0xf69fe5cf09ef3fb259b31ab89a1215cb498bbc28"
  fn: recoveryVerifier()(address)
  is: "0xBc228567c38c3055258C2606Af232dC9823E0a6d"
  says: an agent account in use names this verifier
  for:
  - what
  - action
  - notes
- id: account-immutable
  bytecode: "0xf69fe5cf09ef3fb259b31ab89a1215cb498bbc28"
  has: 7f000000000000000000000000bc228567c38c3055258c2606af232dc9823e0a6d
  says: the account carries its verifier as a constant in its code
  for:
  - action
  - notes
- id: no-upgrade
  selector: "0xbc228567c38c3055258c2606af232dc9823e0a6d"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: no upgrade function in the runtime code
  for:
  - upgradeable
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: kmsRoot is an immutable of the verified source and the accounts that name this verifier cannot switch. Registrants send, and lose the attested recovery."
  claims: "1c79d4b2a55079b5befe579c8bf037c601d0face6ffe7125b78a4c5ebdbed12e"
related: []
---

## What happens

This verifier accepts an agent account's recovery evidence only with a certificate signed by one KMS root key, fixed when it was deployed. If that key's account takes real code, every registration fails. Registrants send the call and cannot make the key vouch, and nothing replaces it.

## Evidence

- [The KMS certificate check](https://etherscan.io/address/0xbc228567c38c3055258c2606af232dc9823e0a6d#code) requires the recovered signer to equal `kmsRoot`, an immutable set in the constructor.
- The [KMS root](https://etherscan.io/address/0xc5Aa209912C571474D5C3CAB9DD8EE8cC6E00FF5) has no code and has never sent a transaction.
- A [registration](https://etherscan.io/tx/0xf5605af36dffe8482e2c1ce374cdf6fdf0fa5e10247753db043d77e432cd687d) was sent by a registrant, not by the KMS root.

## Reviewer notes

### Mechanism

Every register function runs _registerMeasured, which calls _authenticate. That decodes a certificate and requires three recoveries: the derived key to the app key, the app key's certificate to kmsRoot ("KMS certificate"), and the action to the derived key. kmsRoot is immutable and nothing else sets it. Registrants (starters, operators and recoverers of agent accounts) send these calls; they lose the recovery path when the root does not vouch, and cannot make it vouch: third-party. The contract holds nothing; accounts that name it as their verifier lose the attested recovery it gives them.

### Checks

- eth_getCode at block 26,680,000: 23,932 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: the only 0xf4 byte outside push data lies in the metadata at the end of the code, not in the code; no upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Routescan for 0xbc228567c38c3055258c2606af232dc9823e0a6d: verified, name NoerraKmsRecoveryVerifier
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- The verified source shows the kmsRoot compare and the immutable (the source checks); kmsRoot() returns the same address.
- Five agent accounts that used it name it as recoveryVerifier() at the block (for example 0xf69fe5cf09ef3fb259b31ab89a1215cb498bbc28). It is a constant in the account's code, so an account cannot switch. Those five hold no ETH and no USDC.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the verified source and the state at the block.
- 2026-12-23: confirmed for task #4706 from the verified source, which has no upgrade function and no setter. The open questions are answered: five accounts name this verifier, and an account cannot switch.

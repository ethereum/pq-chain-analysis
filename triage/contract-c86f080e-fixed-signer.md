---
id: contract-c86f080e-fixed-signer
format: 2
title: Tokens locked in a bridge stay there once its fixed key's account has real code
status: candidate
severity: CRITICAL
justification: "Every release needs a key fixed in the code; users can't make it vouch, and nobody can replace it."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0xc86f080e8f9ef4c087b366ab57ad5fc0363c6ee6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc86f080e8f9ef4c087b366ab57ad5fc0363c6ee6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Keep the key's account free of code; move to a bridge whose key can be replaced before users lock tokens here."
evidence_level: bytecode
checks:
- id: admin
  call: "0xc86f080e8f9ef4c087b366ab57ad5fc0363c6ee6"
  fn: ADMIN()(address)
  is: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  says: "the key a claim needs"
  for: [what, evidence-1, notes]
- id: fixed
  bytecode: "0xc86f080e8f9ef4c087b366ab57ad5fc0363c6ee6"
  has: "a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  says: "the key is a constant in the runtime code (its leading zero byte is left out)"
  for: [what, evidence-1, justification, action, notes]
- id: mint-sel
  bytecode: "0xc86f080e8f9ef4c087b366ab57ad5fc0363c6ee6"
  has: "63fffba2ea"
  says: "the function that mints a wrapped token on that key's signature is in the code"
  for: [what, evidence-2, notes]
- id: release-sel
  bytecode: "0xc86f080e8f9ef4c087b366ab57ad5fc0363c6ee6"
  has: "633dd5bb1c"
  says: "and so is the one that releases a locked token"
  for: [what, evidence-2, notes]
- id: no-1271
  selector: "0xc86f080e8f9ef4c087b366ab57ad5fc0363c6ee6"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the code never asks the key's account for an ERC-1271 answer"
  for: [what, notes]
- id: no-set
  selector: "0xc86f080e8f9ef4c087b366ab57ad5fc0363c6ee6"
  fn: "setAdmin(address)"
  absent: true
  says: "no function replaces the key"
  for: [justification, notes]
- id: owner
  call: "0xc86f080e8f9ef4c087b366ab57ad5fc0363c6ee6"
  fn: owner()(address)
  is: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  says: "the owner is the same account"
  for: [notes]
- id: code
  code: "0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc"
  is: empty
  says: "it is a plain account today"
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecrecover returns nothing for an account with real code unless that account's own code vouched earlier in the transaction"
  for: [what, justification]
- id: no-exit
  selector: "0xc86f080e8f9ef4c087b366ab57ad5fc0363c6ee6"
  fn: "adminWithdraw(address,address,uint256)"
  absent: true
  says: "no owner call takes locked tokens out"
  for: [justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This bridge locks users' tokens and mints or releases them on the signature of one key fixed in the code, checked with ecrecover only. Once that key's account takes real code, users can claim nothing: they can't make it vouch, and no function replaces it. Locked tokens stay for good.

## Evidence

- [One address in the code](https://etherscan.io/address/0xc86f080e8f9ef4c087b366ab57ad5fc0363c6ee6#code), returned by ADMIN(), is the only one whose signature the bridge accepts.
- [The code](https://etherscan.io/address/0xc86f080e8f9ef4c087b366ab57ad5fc0363c6ee6#code) mints a wrapped token, or releases a locked one, only on that signature; none of its functions changes the key.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. 0x74b40814 locks a token (or burns a wrapped one) for another chain. 0xfffba2ea mints a wrapped token to the user named, and 0x3dd5bb1c releases a locked one; each recovers one signature with ecrecover and compares it with the constant ADMIN. The other functions that write state are burn, transferOwnership and renounceOwnership. Anyone may submit the signatures. Under the amended EIP-8151 a signer whose account has real code recovers to nothing unless its own code vouched earlier in the same transaction; whoever submits loses by the failure and can't bring that about: third-party. If the owner's account is the one that takes code, its direct calls keep working.

### Checks

- eth_getCode at block 26,720,000: 9,293 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,720,000: 0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc
- Sourcify and Routescan for 0xc86f080e8f9ef4c087b366ab57ad5fc0363c6ee6: not verified
- value at block 26,720,000: 0.00 ETH + 0 priced tokens = $0
- An abstract run of the whole runtime code, every branch: which functions reach ecrecover, what the recovered address is compared with, and which functions write state.
- One mint and one release ran in blocks 26,710,045 and 26,710,046; it holds nothing at the block. An address that holds nothing is filed like any other.

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: filed for #5740.

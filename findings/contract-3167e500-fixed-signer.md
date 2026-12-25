---
id: contract-3167e500-fixed-signer
format: 2
title: 'Token payments stop settling once the settlement key takes real code'
status: confirmed
severity: 'INFORMATIONAL'
justification: 'Works until the settlement key takes real code; the key is fixed in the code and payers cannot make it vouch.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3167e5008bd9c3370f4efc5abea256f6fec53169"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3167e5008bd9c3370f4efc5abea256f6fec53169#code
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
action: 'Deploy a new settler and a router that accepts it, and have payers approve that router, before the key takes real code.'
evidence_level: bytecode
checks:
- id: sample
  tx: '0x4f8db8f0f92063c6baa0eda0d4e83a29244b4d857c0552cfddc8b4c076637934'
  to: '0x3167e5008bd9c3370f4efc5abea256f6fec53169'
  ok: true
  says: a settlement moved a payer's USDT with the key's signature
  for:
  - evidence-1
  - notes
- id: passes
  call: '0x3167e5008bd9c3370f4efc5abea256f6fec53169'
  data: '0x11b20dd8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000014f9d9bd1bb5399b4d8334b2e2a51de96b5ae8c100000000000000000000000000000000000000000000000000000000003a8ff3000000000000000000000000000000000000000000000000000000006acbd17d80f4c12882db1ff20e9c7adb1d284ef5b7df955a1adb71ebe7cb77b75159062f00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041b79f674494e2ee9451933cd0de971866e8daed4c2ff464991624ed8366bf41455afb9a3160d7773c68925c7852bdb7d99defd8a937b35cedb33b1a62b6560f071c00000000000000000000000000000000000000000000000000000000000000'
  at: 26170900
  from: '0x1111111111111111111111111111111111111122'
  is: 0x
  says: one block before it was mined, that settlement passes when any other account sends it
  for:
  - what
  - evidence-1
  - notes
- id: altered
  call: '0x3167e5008bd9c3370f4efc5abea256f6fec53169'
  data: '0x11b20dd8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000014f9d9bd1bb5399b4d8334b2e2a51de96b5ae8c100000000000000000000000000000000000000000000000000000000003a8ff3000000000000000000000000000000000000000000000000000000006acbd17d80f4c12882db1ff20e9c7adb1d284ef5b7df955a1adb71ebe7cb77b75159062f00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041b79f674414e2ee9451933cd0de971866e8daed4c2ff464991624ed8366bf41455afb9a3160d7773c68925c7852bdb7d99defd8a937b35cedb33b1a62b6560f071c00000000000000000000000000000000000000000000000000000000000000'
  at: 26170900
  from: '0x1111111111111111111111111111111111111122'
  reverts: true
  says: with one digit of the key's signature changed it is refused
  for:
  - what
  - evidence-1
  - notes
  - justification
- id: key-in-code
  bytecode: '0x3167e5008bd9c3370f4efc5abea256f6fec53169'
  has: 7f000000000000000000000000bfad3bd084f50202e091ed4752fb1883cff97537
  says: the settlement key is written into the runtime code
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: key-code
  code: '0xbfad3bd084f50202e091ed4752fb1883cff97537'
  is: empty
  says: the settlement key's account has no code
  for:
  - evidence-2
  - notes
- id: key-nonce
  nonce: '0xbfad3bd084f50202e091ed4752fb1883cff97537'
  is: 42
  says: the settlement key's account has sent 42 transactions
  for:
  - notes
- id: key-get
  call: '0x3167e5008bd9c3370f4efc5abea256f6fec53169'
  fn: signer()(address)
  is: '0xbfad3bd084f50202e091ed4752fb1883cff97537'
  says: the contract names its settlement key
  for:
  - evidence-2
- id: router-get
  call: '0x3167e5008bd9c3370f4efc5abea256f6fec53169'
  fn: router()(address)
  is: '0x21b69eab00da4d05de1d81f1279f7ce345916cf1'
  says: the contract settles through one router
  for:
  - evidence-3
  - notes
- id: router-fixed
  bytecode: '0x21b69eab00da4d05de1d81f1279f7ce345916cf1'
  has: 7f0000000000000000000000003167e5008bd9c3370f4efc5abea256f6fec53169
  says: this contract's address is written into the router's code, as the only caller it accepts
  for:
  - evidence-3
  - justification
  - action
  - notes
- id: no-set
  selector: '0x3167e5008bd9c3370f4efc5abea256f6fec53169'
  fn: setSigner(address)
  absent: true
  says: the code has no function to set the key
  for:
  - justification
  - notes
- id: not-proxy
  storage: '0x3167e5008bd9c3370f4efc5abea256f6fec53169'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'no implementation is set: the code runs as it is and no function can change it'
  for:
  - upgradeable
  - notes
- id: no-1271
  bytecode: '0x3167e5008bd9c3370f4efc5abea256f6fec53169'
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
  note: "tools/verify_card.py, another model, from --prepare: The settlement key is a constant in the code, the sampled settlement passes from an unrelated account one block before and fails with one digit changed, and the router accepts only this settler."
  claims: "47084c6097dff29e846676779c6cbb34e853c0b6152b829118da022c0702ca5c"
related: []
---

## What happens

This contract collects a payer's approved tokens for a treasury only with a message signed by one key, written into its code. If that key's account takes real code, every settlement fails. Whoever sends one cannot make the key vouch, and nothing names another key.

## Evidence

- [A settlement](https://etherscan.io/tx/0x4f8db8f0f92063c6baa0eda0d4e83a29244b4d857c0552cfddc8b4c076637934) passes from any account; the same call with the key's signature changed is refused.
- The [contract](https://etherscan.io/address/0x3167e5008bd9c3370f4efc5abea256f6fec53169#code) keeps its [settlement key](https://etherscan.io/address/0xbfad3bd084f50202e091ed4752fb1883cff97537) in its code. That account has no code today.
- The [router](https://etherscan.io/address/0x21b69eab00da4d05de1d81f1279f7ce345916cf1#code) that holds the payers' approvals accepts this contract only.

## Reviewer notes

### Mechanism

0x11b20dd8 takes a token, a payer, an amount, a deadline, a nonce and a signature. It recovers the signer, requires it to equal signer(), marks the nonce as used and calls the router (0x92669141), which moves the payer's tokens to a treasury fixed in the router's code. No check is made on the caller. The router requires this contract's address, an immutable, as its caller, so a new key needs a new settler and a new router, and each payer has to approve again. Every branch of both contracts' functions was walked: none writes a key.

### Checks

- eth_getCode at block 26,660,000: 1,488 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: the DELEGATECALL byte is past the INVALID at 0x59a (metadata), no upgrade selector is present, and the EIP-1967 implementation slot is empty
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0x3167e5008bd9c3370f4efc5abea256f6fec53169: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The only settlement so far was sent by the key's own account; the tokens were another payer's (0x14f9d9bd).
- The DELEGATECALL byte the scaffold saw is not reached: the contract has four functions, and the only one that is not a view calls only the router.
- Ruled out: an ERC-1271 path, a setter for the key, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read from a real call, the bytecode and the state at the block for #4709 (census rows whose sampled call recovered its sender's own key), and filed: the key's holder also sent the sampled call, but the contract takes it from anyone.

---
id: contract-f002ac8b-signed-shortcut-lost
format: 2
title: Session account loses signed executions if its session key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the session key's account takes real code; that account can still call execute directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf002ac8b197bae38652e92a2ffd7d25256496147"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf002ac8b197bae38652e92a2ffd7d25256496147#code
  proxy_of: "0x47b90aa74bda254e5b7c0d7282811970c9590173"
  copies: 111
  family: "0xf2a63c66b436032e719d479e8007f7174a2038b6045b3a9679f6e5a36efe6d42"
  upgradeable: "no"
  admin:
value:
  usd: 55
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use execute directly from the session account once the session key's account takes real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: "0xf002ac8b197bae38652e92a2ffd7d25256496147"
  has: "363d3d373d3d3d363d7347b90aa74bda254e5b7c0d7282811970c95901735af43d82803e903d91602b57fd5bf3"
  says: the account is a fixed clone of 0x47b9...0173, with its token id appended
  for: [proxy_of, upgradeable]
- id: token
  call: "0xf002ac8b197bae38652e92a2ffd7d25256496147"
  fn: tokenId()(uint256)
  is: "102"
  says: the account's token id is 102
  for: [notes]
- id: session
  call: "0x50bba96d6028d17a77e2cfd6d3ec305e6b672b0b"
  fn: current(uint256)(address)
  args: ["102"]
  is: "0x9b074a971bed0408466c2c660844dc268e43d7be"
  says: the registry names 0x9b07...d7be as the current session for it
  for: [what, evidence-1, evidence-2]
- id: session-code
  code: "0x9b074a971bed0408466c2c660844dc268e43d7be"
  is: empty
  says: the session key's account has no code
  for: [justification]
- id: sig-foreign
  call: "0xf002ac8b197bae38652e92a2ffd7d25256496147"
  data: "0xbdde2f3b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x5cd5d233"
  says: an execution signed by another key is refused (BadSignature)
  for: [what, evidence-1]
- id: exec-session
  call: "0xf002ac8b197bae38652e92a2ffd7d25256496147"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9b074a971bed0408466c2c660844dc268e43d7be"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: the session account can call execute directly
  for: [what, evidence-2, justification, action]
- id: exec-other
  call: "0xf002ac8b197bae38652e92a2ffd7d25256496147"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xa571feb6"
  says: anyone else is refused (NotSession)
  for: [evidence-2]
- id: erc1271-own
  selector: "0x47b90aa74bda254e5b7c0d7282811970c9590173"
  fn: isValidSignature(bytes32,bytes)
  says: the code has an ERC-1271 isValidSignature for the account itself
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: a traced executeWithSig recovers the registry's current session key with ECDSA; execute accepts that account directly; the key has no code."
  claims: "ffb28b0425be23452a9fb8470feeb0474b371fa030169eba5d668246f3227b22"
related: []
---

## What happens

This account runs calls for the current session key that a registry names for its token: signed by that key
(executeWithSig, ECDSA) or sent by it directly (execute). If the session key's account takes real code, signed
executions stop; direct calls keep working.

## Evidence

- [The account](https://etherscan.io/address/0xf002ac8b197bae38652e92a2ffd7d25256496147#code) refuses an execution signed by any key but the session the
  registry `0x50bb…2b0b` names for its token.
- [execute](https://etherscan.io/address/0xf002ac8b197bae38652e92a2ffd7d25256496147#code) runs a direct call from the session account and refuses anyone else.

## Reviewer notes

### Mechanism

The address is a fixed clone (OpenZeppelin Clones with an immutable argument, token id 102) of `0x47b90aa7`,
unverified, which asks the registry `0x50bba96d` (also unverified) for `current(tokenId)`. A traced
executeWithSig recovers the signature with ecrecover and compares it with that session (BadSignature otherwise);
execute accepts that session as caller (NotSession otherwise). The code also has an ERC-1271 isValidSignature for the
account itself; how the registry changes the session was not read.

### Checks

- Header facts at block 26,590,000; 111 accounts created in blocks 26,438,000 to 26,588,999 run this code (the
  post-snapshot proxy rows of #524), each with its own token id; they hold $55 in total, all in this one (0.039 ETH).
- The session key has no code and nonce 0.
- Ruled out: a locked balance: the session's direct execute runs any call.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode and traced calls (task #554, family 10 of the post-snapshot proxy rows).

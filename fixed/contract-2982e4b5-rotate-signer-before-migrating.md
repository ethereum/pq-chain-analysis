---
id: contract-2982e4b5-rotate-signer-before-migrating
format: 2
title: "Account accepts only its stored owner's signature"
status: confirmed
severity: INFORMATIONAL
justification: "A stored owner key validates operations; the owner also calls execute directly, so a migrated owner keeps control."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2982e4b5d3ccb14ea22c4fbb4c48fa038e5b6953"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/16a25918fb2b302cc0f19258afbc96ec20e230dec341708dacef8b00d836fea8.sol
  proxy_of: 
  copies: 7
  family: '0x16a25918fb2b302cc0f19258afbc96ec20e230dec341708dacef8b00d836fea8'
  upgradeable: "no"
  admin: "0x02b42a2f6cadd19ec47345964f2e95241449039f"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Move what the account holds by calling execute directly from the owner, before or after its account takes real code."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x2982e4b5d3ccb14ea22c4fbb4c48fa038e5b6953"
  fn: "validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: key-slot
  storage: "0x2982e4b5d3ccb14ea22c4fbb4c48fa038e5b6953"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000002b42a2f6cadd19ec47345964f2e95241449039f"
  says: "the owner stored at slot 0 is 0x02b42a2f6cadd19ec47345964f2e95241449039f at the block"
  for: [what, evidence-2, justification]
- id: key-getter
  call: "0x2982e4b5d3ccb14ea22c4fbb4c48fa038e5b6953"
  data: "0x8da5cb5b"
  is: "0x00000000000000000000000002b42a2f6cadd19ec47345964f2e95241449039f"
  says: "owner() returns the owner key at the block"
  for: [what, evidence-2]
- id: owner-code
  code: "0x02b42a2f6cadd19ec47345964f2e95241449039f"
  is: "empty"
  says: "the owner account has no code at the block, so an ECDSA key controls it"
  for: [evidence-3, justification]
- id: owner-exec
  call: "0x2982e4b5d3ccb14ea22c4fbb4c48fa038e5b6953"
  from: "0x02b42a2f6cadd19ec47345964f2e95241449039f"
  data: "0xb61d27f600000000000000000000000002b42a2f6cadd19ec47345964f2e95241449039f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "the owner calling execute(owner, 0, empty) directly succeeds at the block"
  for: [what, evidence-2, action, justification]
- id: other-exec
  call: "0x2982e4b5d3ccb14ea22c4fbb4c48fa038e5b6953"
  from: "0x000000000000000000000000000000000000beef"
  data: "0xb61d27f600000000000000000000000002b42a2f6cadd19ec47345964f2e95241449039f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x7f5117bb"
  says: "the same call from another address reverts at the block"
  for: [what, evidence-2]
sources:
- who: "skylenet:T-01a28f8c-b9f0-770a-97b5-b2c41a33ecb8"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner loses if it migrates first, and it acts itself: execute admits a direct call from the owner (simulated at the block: the owner's call succeeds, another address's reverts with 0x7f5117bb), so a migrated owner's code moves what the account holds, like the PQ-19 cards with an owner's direct execute (#3781; #3805 ruling)."
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp compares the recovered address with the owner at slot 0; the owner calls execute directly and another sender is refused; all checks hold at the block"
  claims: "388d628161658d4dee79067911695047a3b7e0a79cc57b9be07f48cffff838f3"
related: []
---

## What happens

An ERC-4337 account: validateUserOp recovers the signature with ECDSA and accepts it only when it equals the owner key it stores. If that owner's account takes real code, its signatures stop counting, but the owner can still call execute directly.

## Evidence

- [validateUserOp](code/16a25918fb2b302cc0f19258afbc96ec20e230dec341708dacef8b00d836fea8.sol) recovers the signature with ecrecover and compares it with the owner stored at slot 0.
- owner() returns [0x02b4…039f](https://etherscan.io/address/0x02b42a2f6cadd19ec47345964f2e95241449039f) at the block; called directly by the owner, execute succeeds.
- [The owner account](https://etherscan.io/address/0x02b42a2f6cadd19ec47345964f2e95241449039f) has no code at the block, so an ECDSA key still controls it.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x3a871cdd reaches the ecrecover precompile and compares the recovered address with the owner stored at slot 0; owner() returns 0x02b42a2f6cadd19ec47345964f2e95241449039f. execute (selector 0xb61d27f6) accepts a direct call from the owner: a zero-value call to the owner succeeds from the owner and reverts with 0x7f5117bb from another address. Under EIP-8151 user operations fail once the owner's account has real code, but the owner, migrated or not, calls execute itself.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block; execute was simulated at the block from the owner and from another address.
- The runtime code was decompiled from bytecode at the block; the owner slot, getter and rotation function were read at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
- 2026-12-19: #3805: covered by the amended EIP-8151, moved to fixed/.
- 2026-12-23: #4279: seven addresses run this code; five more accounts get copy cards and the list is published.

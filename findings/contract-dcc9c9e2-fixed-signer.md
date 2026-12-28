---
id: contract-dcc9c9e2-fixed-signer
format: 2
title: Purchase co-signing key cannot change; its holder must not move to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdcc9c9e206bed2d1010887fe676bf8e2be36c050'
  code: bytecode
  code_url: https://etherscan.io/address/0xdcc9c9e206bed2d1010887fe676bf8e2be36c050#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a replacement with a replaceable co-signer before the owner account moves to real code; this key
  cannot change.
evidence_level: bytecode
checks:
- id: rwsign-signer
  bytecode: '0xdcc9c9e206bed2d1010887fe676bf8e2be36c050'
  has: 6119cd606660009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1633
  says: the purchase path loads the owner key from slot 0x66 and the caller for the second signature check
  for:
  - evidence-1
  - justification
  - what
- id: rwsign-revert
  bytecode: '0xdcc9c9e206bed2d1010887fe676bf8e2be36c050'
  has: 611a0c576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401611a039061518c56
  says: when the owner's signature does not match, the purchase reverts with the rwSign error
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xdcc9c9e206bed2d1010887fe676bf8e2be36c050'
  has: 5b600186828585604051600081526020016040526040516139cd9493929190615a4f565b6020604051602081039080840390855afa15
  says: the recovery is a STATICCALL to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xdcc9c9e206bed2d1010887fe676bf8e2be36c050'
  has: 8473ffffffffffffffffffffffffffffffffffffffff1661314d8285613932565b73ffffffffffffffffffffffffffffffffffffffff1614
  says: the verify routine compares the recovered address with the expected signer
  for:
  - evidence-1
  - what
- id: owner-slot
  storage: '0xdcc9c9e206bed2d1010887fe676bf8e2be36c050'
  slot: '0x66'
  is: '0x0000000000000000000000002c970693d8fd8cc3e3a8999ecb9bd60e1d248f65'
  says: the stored owner key is 0x2c97...8f65
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x2c970693d8fd8cc3e3a8999ecb9bd60e1d248f65'
  is: empty
  says: the owner account has no code and no delegation
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x2c970693d8fd8cc3e3a8999ecb9bd60e1d248f65'
  is: 74
  says: the owner key has sent 74 transactions, so it is live
  for:
  - notes
- id: init-store
  bytecode: '0xdcc9c9e206bed2d1010887fe676bf8e2be36c050'
  has: '33606660006101'
  says: initialize writes the caller into slot 0x66 as owner
  for:
  - action
  - what
- id: init-once
  call: '0xdcc9c9e206bed2d1010887fe676bf8e2be36c050'
  fn: initialize(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  reverts_with: already initialized
  says: initialize cannot run again, so the owner key cannot be set anew
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-guard
  call: '0xdcc9c9e206bed2d1010887fe676bf8e2be36c050'
  fn: upgradeTo(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x2c970693d8fd8cc3e3a8999ecb9bd60e1d248f65'
  reverts_with: Function must be called through delegatecall
  says: even the owner cannot upgrade the code at this address
  for:
  - action
  - evidence-3
  - justification
  - what
- id: impl-slot
  storage: '0xdcc9c9e206bed2d1010887fe676bf8e2be36c050'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the address is not a proxy: its EIP-1967 implementation slot is empty'
  for:
  - evidence-3
- id: no-1271
  selector: '0xdcc9c9e206bed2d1010887fe676bf8e2be36c050'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: init-nonce
  nonce: '0xdcc9c9e206bed2d1010887fe676bf8e2be36c050'
  is: 4
  says: the address has created three contracts itself
  for:
  - notes
- id: "who-sends"
  tx: "0x2f29374481a0258a1d273f7592a0ead66c4366dbb87f25b10b9e57644520a7d0"
  to: "0xdcc9c9e206bed2d1010887fe676bf8e2be36c050"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-dcc9c9e2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: In use, not an empty implementation: this unverified marketplace was initialized at its own address,
    and its owner and treasury (0x2c97…8f65, an account with no code that has sent 74 transactions) sit in slots
    0x65 and 0x66, not slots 0 and 1. Purchases and offers need the owner''s ECDSA co-signature (rwSign). Only initialize,
    which already ran, writes that key, and upgradeTo reverts here, so no function can replace it. That makes it
    PQ-17 fixed-signer, a migration notice, so INFORMATIONAL (was HIGH). The refuter agreed with no objection. The
    card stays a candidate on two open questions: whether any proxy runs this code, and whether the marketplace
    is still used.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rwsign-signer, recover and compare show the owner co-signature by ecrecover; init-once and upgrade-guard show nothing replaces slot 0x66 here, and no ownership setter selector is present"
  claims: "092529cf292725cf14854237e07c53d0d5fd0f4793f68099d223cd3194f27c54"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: only a purchase is refused and the marketplace holds no money; the owner key is set once in a spent initialize and upgradeTo reverts here, so third-party; proxy search found none."
  claims: "833d154598c83b6312c1143b39da8361bd50ee699464cff8764d9b0d21500ae8"
related: []
---

## What happens

This marketplace accepts a purchase only if the owner key it stores also signs it, checked with ecrecover. The key was set once at initialization; no function or upgrade can replace it at this address. If that account takes real code, purchases fail for good. Buyers cannot make it vouch.

## Evidence

- The [bytecode](https://etherscan.io/address/0xdcc9c9e206bed2d1010887fe676bf8e2be36c050#code) recovers a second signature, compares it with the stored owner key and reverts with rwSign otherwise.
- The [contract](https://etherscan.io/address/0xdcc9c9e206bed2d1010887fe676bf8e2be36c050#code) stores owner 0x2c97…8f65, an account with no code; initialize now reverts with already initialized.
- Called at this address, [upgradeTo](https://etherscan.io/address/0xdcc9c9e206bed2d1010887fe676bf8e2be36c050#code) reverts: it runs only through a proxy.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x281431df (payable) runs the body at 0x1049. At 0x18aa it verifies a first signature (personal-sign of the order, signer taken from the calldata, revert userSign). At 0x18ee it loads slot 0x66 (the owner) and CALLER, builds a message with them and calls the verify routine at 0x30f5, which hashes with the Ethereum Signed Message prefix, recovers through the routine at 0x3932 (65-byte signature, v 27/28, STATICCALL to precompile 1 with all gas at 0x39de) and compares the result with the owner (0x3164 EQ); on mismatch it reverts rwSign (0x19ce, string at 0x5141). The offer path at 0x295b repeats the owner co-signature (slot 0x66 read at 0x2f93). Slot 0x66 is written only at 0xf18 in initialize(address) (CALLER), guarded by the initialized flag in slot 0x65, which is set. upgradeTo and upgradeToAndCall require address(this) to differ from the code's own address, so they revert here. The owner key 0x2c97...8f65 has no code and has sent 74 transactions. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Ruled out: an ERC-1271 path for an owner with code: the final isValidSignature selector 0x1626ba7e is absent and the verify routine only compares the ecrecover result.
- Ruled out: a setter for the owner key: the only SSTORE to slot 0x66 is in initialize, which reverts with already initialized at the block.
- Ruled out: an upgrade at this address: upgradeTo reverts with Function must be called through delegatecall, and the EIP-1967 implementation slot here is empty.
- Ruled out: a fixed gas amount: the recovery STATICCALL passes all remaining gas (GAS before STATICCALL at 0x39dd), so nothing breaks with nobody migrating.
- Ruled out: the seller's own signature (userSign) is a separate signed-shortcut matter and is not folded into this notice.
- Proxies and use. Searched, none found: no transaction, call or delegatecall reached this address in blocks 24,000,000 to 26,438,999 (execution traces), so no proxy ran this code then. Buyers' money leaves their wallets only in a purchase, and it holds none. Every contract's code and storage changes, blocks 14,000,000 to 26,700,000: three unused test collections store it (0x20ef4a67, 0x55527f77, 0x2769f417).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
- 2026-12-28: census reading: proxies and use searched in the execution traces, none found (#6060).

---
id: contract-c9c2c6fa-fixed-signer
format: 2
title: This wallet factory's signed batch call stops for a migrated signer
status: confirmed
severity: INFORMATIONAL
justification: The signer can still make the same call itself; only the relayed, signed form stops if it takes real code.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have signer 0x0187...ef45 call 0xe10c05f7 directly if its account takes real code.
evidence_level: bytecode
checks:
- id: getter
  call: "0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0"
  fn: "signer()(address)"
  is: "0x0187e799dfa592ebee21e28305a6559efcf3ef45"
  says: "signer() returns 0x0187...ef45"
  for: [what, evidence-1]
- id: entry
  bytecode: "0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0"
  has: "63e10c05f7"
  says: "the dispatcher routes the entry point 0xe10c05f7"
  for: [what, notes]
- id: direct
  bytecode: "0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0"
  has: "7f0000000000000000000000000187e799dfa592ebee21e28305a6559efcf3ef4516938b8a8633036106a357"
  says: "0xe10c05f7 jumps to the signature check at 0x6a3 only when CALLER is not the signer 0x0187...ef45"
  for: [what, evidence-2, justification, action, notes]
- id: prec
  bytecode: "0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0"
  has: "60015afa"
  says: "it calls the ecrecover precompile with all remaining gas"
  for: [what, evidence-1]
- id: cmp
  bytecode: "0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0"
  has: "5b6001600160a01b0316141590505f806106d956"
  says: "on that path the recovered address is compared with the signer value and the result goes to 0x6d9"
  for: [evidence-1, notes]
- id: branch
  bytecode: "0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0"
  has: "5b50506106eb57"
  says: "0x6d9 jumps to 0x6eb when they differ"
  for: [evidence-1, notes]
- id: rev
  bytecode: "0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0"
  has: "5b60046040517fa1b035c8000000000000000000000000000000000000000000000000000000008152fd"
  says: "0x6eb reverts with NotSigner() (0xa1b035c8)"
  for: [evidence-1, notes]
- id: create
  bytecode: "0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0"
  has: "f0"
  says: "the code has a CREATE opcode"
  for: [notes]
- id: withdraw
  selector: "0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0"
  fn: "withdraw(address,address,uint256)"
  says: "the factory has withdraw(address,address,uint256)"
  for: [whose, notes]
- id: owner-call
  bytecode: "0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0"
  has: "7f8da5cb5b"
  says: "the code asks a wallet for its owner(), which withdraw compares with CALLER beside the signer"
  for: [whose, notes]
- id: signer-code
  code: "0x0187e799dfa592ebee21e28305a6559efcf3ef45"
  is: empty
  says: "the signer has no code at the block, so its ECDSA key signs"
  for: [action, notes]
- id: signer-nonce
  nonce: "0x0187e799dfa592ebee21e28305a6559efcf3ef45"
  is: 49
  says: "the signer has sent 49 transactions"
  for: [notes]
- id: paused
  call: "0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0"
  fn: "paused()(bool)"
  is: false
  says: "the factory is not paused"
  for: [notes]
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26175-2539-760f-a485-88c5929eb6bd, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: 0xe10c05f7 skips the signature when CALLER is the signer and otherwise reverts NotSigner() on a mismatch, so the signed form is a shortcut (PQ-19); the path is live."
  claims: "4ff39cb89a17a61dd107f33b5ae8f783b7d3453754cddbfd40cfc6e00bf4a1ef"
related: []
---

## What happens

A wallet factory. Its batch entry point 0xe10c05f7 runs when the signer 0x0187...ef45 calls it, or when anyone sends it with a signature whose ecrecover result is that signer. If the signer takes real code, only the signed form stops; its direct call still works.

## Evidence

- The [runtime](https://etherscan.io/address/0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0#code) compares the address ecrecover returns with the signer and reverts with NotSigner() when they differ.
- The same [entry point](https://etherscan.io/address/0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0#code) skips the signature when CALLER is the signer.

## Reviewer notes

### Mechanism

0xe10c05f7 (address[], address[], bytes, bytes) loads the immutable signer 0x0187...ef45 and subtracts CALLER from it (0x264-0x28f). When they are equal it goes straight to the batch, which deploys contracts with CREATE. Otherwise it jumps to 0x6a3, which recovers a signer with ecrecover (0x2f1f) and compares it with the signer value (0x715-0x728); a difference reaches 0x6d9, which jumps to 0x6eb and reverts with NotSigner(). The signer also gates other admin functions as the caller (setRouter, setPaused and others), and withdraw(address,address,uint256) lets a wallet's owner, read with owner(), or the signer move funds out of that wallet. Both branches were followed by executing the code on a local EVM, as the signer and as another sender.

### Checks

- eth_getCode at block 26,590,000: 15,104 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xc9c2c6fa1ac69e276ca3fe46abf76fbeda607fd0: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Direct twin found: the signer calling 0xe10c05f7 itself skips the signature, so this is a signed shortcut (PQ-19), not a key the contract refuses (PQ-17).
- Path state at the block: the signer 0x0187...ef45 has no code (it has sent 49 transactions), so the signed path is live. The factory answers paused() false.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading for #1528; pattern PQ-17 changed to PQ-19, since the signer can make the same call directly; rated INFORMATIONAL.

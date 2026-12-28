---
id: contract-0eeb3852-signer-quorum
format: 2
title: "HelloBridge copy with no withdraw signer set yet"
status: confirmed
severity: LOW
justification: "No signer is set, so no claim passes; only the owner can set one. It was never used, so nobody waits on it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  name:
  project:
  label:
  code: "bytecode"
  code_url: "https://etherscan.io/address/0x0eeb3852f67e6391454df07c7ebda9b30da444e3#code"
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd2d63724c69cd40d16ef6503a00a79702b3e2df0"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Move ownership from the key 0xd2d63724 to a post-quantum account, and set no signers here; use a bridge that checks such signatures."
evidence_level: source
checks:
- id: "sig1"
  storage: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  slot: 1
  is: "0x0"
  says: "the first withdraw signer slot is unset"
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "sig2"
  storage: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  slot: 2
  is: "0x0"
  says: "the second withdraw signer slot is unset"
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "set1-owner"
  call: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  data: "0x7ccbfe7c0000000000000000000000002b68b27f36b1c44ec6c878a83c8a3f919c1d07e0"
  from: "0xd2d63724c69cd40d16ef6503a00a79702b3e2df0"
  is: "0x"
  says: "the owner can set the first withdraw signer"
  for:
  - evidence-1
- id: "set1-other"
  call: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  data: "0x7ccbfe7c0000000000000000000000002b68b27f36b1c44ec6c878a83c8a3f919c1d07e0"
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: "any other caller is refused by the owner check"
  for:
  - evidence-1
- id: "cmp1"
  bytecode: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  has: "6001549093906112e6906001600160a01b031661"
  says: "withdraw loads the first signer from slot 1 to compare with the recovered address"
  for:
  - what
- id: "cmp2"
  bytecode: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  has: "5b600254829061131c906001600160"
  says: "withdraw loads the second signer from slot 2 to compare with the second recovered address"
  for:
  - what
- id: "store"
  storage: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  slot: 3
  is: "0x0"
  says: "the store address that withdraw calls is unset"
  for:
  - what
- id: "owner"
  storage: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  slot: 0
  is: "0xd2d63724c69cd40d16ef6503a00a79702b3e2df0"
  says: "the owner is 0xd2d6...2df0"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  fn: "owner()(address)"
  is: "0xd2d63724c69cd40d16ef6503a00a79702b3e2df0"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "set2-owner"
  call: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  data: "0xa717640b000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0xd2d63724c69cd40d16ef6503a00a79702b3e2df0"
  is: "0x"
  says: "the owner can set the second withdraw signer"
  for: [justification, action]
- id: "set2-other"
  call: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  data: "0xa717640b000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [justification, notes]
- id: "no-deposit"
  call: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  data: "0x08eebf9000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000038"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x8ebb6aa5"
  says: "sending HELLO to another chain is refused: no chain is supported"
  for: [justification, notes]
- id: "fee-wallet"
  call: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  fn: "treasuryWallet()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the fee wallet a deposit needs is unset"
  for: [justification, notes]
- id: "never-zero"
  call: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  data: "0xa8602fea0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd2d63724c69cd40d16ef6503a00a79702b3e2df0"
  reverts_with: "0xd92e233d"
  says: "even the owner cannot set it back to zero, so it was never set and no deposit was ever possible"
  for: [justification, notes]
- id: "signer-never-zero"
  call: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  data: "0x7ccbfe7c0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd2d63724c69cd40d16ef6503a00a79702b3e2df0"
  reverts_with: "0xd92e233d"
  says: "nor can a signer be set back to zero, so this bridge never had one"
  for: [justification, notes]
- id: "pays-by-transfer"
  selector: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  fn: "transfer(address,uint256)"
  says: "a claim is paid by a plain token transfer from the bridge itself"
  for: [justification, notes]
- id: "no-mint"
  selector: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  fn: "mint(address,uint256)"
  absent: true
  says: "the code calls no mint function, so it cannot issue HELLO for the other chain"
  for: [justification, notes]
- id: "owner-plain"
  code: "0xd2d63724c69cd40d16ef6503a00a79702b3e2df0"
  is: empty
  says: "the owner is an account with no code, one ECDSA key"
  for: [action, notes]
- id: "owner-key"
  nonce: "0xd2d63724c69cd40d16ef6503a00a79702b3e2df0"
  min: 106
  says: "it has sent transactions, so its public key is known"
  for: [action, notes]
- id: "owner-hand"
  call: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  data: "0xf2fde38b0000000000000000000000002222222222222222222222222222222222222222"
  from: "0xd2d63724c69cd40d16ef6503a00a79702b3e2df0"
  is: "0x"
  says: "the owner can hand its role to another account"
  for: [action, notes]
- id: "owner-hand-other"
  call: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  data: "0xf2fde38b0000000000000000000000002222222222222222222222222222222222222222"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "0x118cdaa7"
  says: "another account cannot"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both stored signers are unset, so no claim passes; the owner can set them, which is the reopening condition the card names; LOW holds."
  claims: "dddd2a1f8fb383f551b70372bfb2eff66029793729e1cab035266f46410e83a0"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sig1/sig2 empty and set*-other refused show only the owner can open it; never-zero and signer-never-zero show it never had a signer; pays-by-transfer and no-mint bound the payout"
  claims: "b8f063a9f644ca76c8f7655e50c3fd817d8a9a54defd44e0fdcf107c5fa83239"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW holds: no signer is set (slots 1, 2 and the store unset), nobody waits on it; only the owner, a plain key with 106 txs, can set one, and the action names that key and its hand-over."
  claims: "a35d95f900533681a06b4171bbf3ea3601999bff500cb9885e98c3ea677fbe6d"
related:
- hellobridge-0eeb3852-rotate-signer-before-migrating
---

## What happens

This bridge pays HELLO claims on the ECDSA signatures of two stored signers. Neither is set at the block, and neither is the contract that keeps its records. Once the owner sets them, a quantum attacker who derives both keys can claim what it holds.

## Evidence

- The owner replaces each signer with [setWithdrawSigner and setWithdrawSigner2](https://etherscan.io/address/0x0eeb3852f67e6391454df07c7ebda9b30da444e3#code); both are unset at the block.

## Reviewer notes

### Mechanism

Verified source, HelloBridge.sol. claimFromChain (selector 0xebc6ff9d, four arguments: two numbers and two signatures) checks a pause flag in slot 5, calls the store address in slot 3, hashes the caller, the arguments, the chain id and this address, recovers the first signature with the ecrecover precompile and reverts unless it equals the address in slot 1 (0x12cf-0x12f3), then does the same for the second signature against slot 2 (0x1305-0x1320), then calls the store (0x97b6cb91) and transfers a token to the caller. The setters 0x7ccbfe7c and 0xa717640b overwrite slots 1 and 2 (SSTORE at 0x0e3a and 0x0f76) and 0x1a82bd59 sets slot 3; only the owner may call them. Rated LOW (exposure rubric; the three conditions for a closed path, the census on #5908): both signer slots are empty, only the owner can fill them, and nobody is stranded, since the contract that would keep its records was never set and Etherscan lists no transaction but the deployment. The other chain's side can't wait on this copy either: a claim is signed for one bridge's address, and this one never had a signer or a record store that could accept it. And a claim pays only HELLO the bridge holds, by a transfer; the code has no mint call. Its own state proves the rest: the setters refuse zero, so what is unset was never set.

Who can reopen it: the owner 0xd2d63724, a plain account. Whoever derives its key can set signers of their own, so the action moves the ownership (owner-hand).

### Checks

- eth_getCode at block 26,700,000: 6,207 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xd2d63724c69cd40d16ef6503a00a79702b3e2df0
- Sourcify and Etherscan (a Similar Match only) for 0x0eeb3852f67e6391454df07c7ebda9b30da444e3: not verified; Etherscan shows only a Similar Match of 0xaa378304937e244c5e2e841bb614fb8068cb42f7, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by the lead (#5272), as a reader of the finder's family while no reader of another family was free (the owners, 2026-12-09); the rating holds under R1/R2 (the owner, 2026-12-25).
- 2026-12-28: LOW kept under the three conditions for a closed path (the census on #5908): the reason now names the guard, who can lift it, and why nobody waits behind it.
- 2026-12-28: LOW kept by the census's ruling of 04:31 UTC on #5908: added the check that a claim only pays what the bridge holds.
- 2026-12-28: the owner's plain key added to the action (the census's clarification of 05:04 UTC on #5908).

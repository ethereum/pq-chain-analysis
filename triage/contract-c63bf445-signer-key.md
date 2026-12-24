---
id: contract-c63bf445-signer-key
format: 2
title: "Escrow releases deposits on one stored key's forgeable ECDSA signature"
status: candidate
severity: MEDIUM
justification: "One forged key releases the deposits; the owner can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc63bf445e59607ae30ab377fae10260ba626bf68"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc63bf445e59607ae30ab377fae10260ba626bf68#code
  proxy_of: "0x5c8194fbef33f499b92d8199d1c62cfa5cd4a9bc"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x5db730b89351f286fe1825b02d68d09c1ba6efc6"
value:
  usd: 4
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the escrow to check a post-quantum signature on releases."
evidence_level: bytecode
checks:
- id: "rel-dispatch"
  bytecode: "0x5c8194fbef33f499b92d8199d1c62cfa5cd4a9bc"
  has: "6351c2653c1461027957"
  says: "selector 0x51c2653c (the signed release) dispatches to its entry"
  for: [what, evidence-1]
- id: "rec"
  bytecode: "0x5c8194fbef33f499b92d8199d1c62cfa5cd4a9bc"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the code calls the ecrecover precompile (address 1) with all remaining gas"
  for: [what, evidence-1, justification, action]
- id: "cmp"
  bytecode: "0x5c8194fbef33f499b92d8199d1c62cfa5cd4a9bc"
  has: "5b5f549091506001600160a01b0380831691161461085857604051638baa579f60e01b8152"
  says: "after recovery the release reverts InvalidSignature unless the recovered address equals the signer stored in slot 0"
  for: [what, evidence-1]
- id: "rot-owner"
  call: "0xc63bf445e59607ae30ab377fae10260ba626bf68"
  data: "0x1d06f6950000000000000000000000001111111111111111111111111111111111111111"
  from: "0x5db730b89351f286fe1825b02d68d09c1ba6efc6"
  is: "0x"
  says: "the owner's call to rotateSigner succeeds at the block"
  for: [evidence-2]
- id: "rot-other"
  call: "0xc63bf445e59607ae30ab377fae10260ba626bf68"
  fn: "rotateSigner(address)()"
  args: ["0x1111111111111111111111111111111111111111"]
  reverts_with: "0x118cdaa7"
  says: "any other caller is refused with OwnableUnauthorizedAccount"
  for: [evidence-2]
- id: "ew-other"
  call: "0xc63bf445e59607ae30ab377fae10260ba626bf68"
  fn: "emergencyWithdraw(address,address,uint256)()"
  args: ["0x1111111111111111111111111111111111111111", "0x1111111111111111111111111111111111111111", 1]
  reverts_with: "0x118cdaa7"
  says: "emergencyWithdraw is open only to the owner"
  for: [notes]
- id: "signer"
  call: "0xc63bf445e59607ae30ab377fae10260ba626bf68"
  fn: "signer()(address)"
  is: "0x5db730b89351f286fe1825b02d68d09c1ba6efc6"
  says: "the stored signer at the block"
  for: [what, evidence-1]
- id: "owner"
  call: "0xc63bf445e59607ae30ab377fae10260ba626bf68"
  fn: "owner()(address)"
  is: "0x5db730b89351f286fe1825b02d68d09c1ba6efc6"
  says: "the owner is the same account as the signer"
  for: [what, evidence-2]
- id: "paused"
  call: "0xc63bf445e59607ae30ab377fae10260ba626bf68"
  fn: "paused()(bool)"
  is: false
  says: "releases are not paused at the block"
  for: [what]
- id: "epoch"
  call: "0xc63bf445e59607ae30ab377fae10260ba626bf68"
  fn: "currentEpoch()(uint256)"
  is: 1
  says: "the signer epoch at the block"
  for: [notes]
- id: "upgrade"
  call: "0xc63bf445e59607ae30ab377fae10260ba626bf68"
  data: "0x4f1ef2860000000000000000000000005c8194fbef33f499b92d8199d1c62cfa5cd4a9bc00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x5db730b89351f286fe1825b02d68d09c1ba6efc6"
  is: "0x"
  says: "an upgrade passes when 0x5db7…efc6 calls it"
  for: [evidence-2, justification, action, notes]
- id: "upgrade-other"
  call: "0xc63bf445e59607ae30ab377fae10260ba626bf68"
  data: "0x4f1ef2860000000000000000000000005c8194fbef33f499b92d8199d1c62cfa5cd4a9bc00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-2, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-c63bf445-rotate-signer-before-migrating
---

## What happens

This bridge escrow holds deposited tokens and releases them when one stored key signs with ECDSA. The same account owns the contract. A quantum attacker who derives that key can sign releases of everything to any address.

## Evidence

- [The release](https://etherscan.io/address/0x5c8194fbef33f499b92d8199d1c62cfa5cd4a9bc#code) recovers the signer with ecrecover and reverts unless it is the stored key.
- The [owner](https://etherscan.io/address/0x5db730b89351f286fe1825b02d68d09c1ba6efc6) can upgrade the code and store another signer.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0x5c8194fb. 0x51c2653c checks the token, chain, epoch and two nonces, recovers over an EIP-712 digest with OpenZeppelin ECDSA, requires the signer in slot 0 and transfers the token to the recipient. rotateSigner, emergencyWithdraw and the upgrade are the owner's; signer() and owner() are the same account. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 163 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x5c8194fbef33f499b92d8199d1c62cfa5cd4a9bc
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x5db730b89351f286fe1825b02d68d09c1ba6efc6
- Sourcify for 0xc63bf445e59607ae30ab377fae10260ba626bf68: verified, name ERC1967Proxy
- Sourcify and Routescan for 0x5c8194fbef33f499b92d8199d1c62cfa5cd4a9bc: not verified
- value at block 26,700,000: 0.00 ETH + 2 priced tokens = $4
- Ruled out: replaying a release: its nonces are marked.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

---
id: contract-c63bf445-signer-key
format: 2
title: "Escrow releases deposits on one stored key's forgeable ECDSA signature"
status: confirmed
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
  whose: mixed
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
- id: "signed-release"
  call: "0xc63bf445e59607ae30ab377fae10260ba626bf68"
  data: "0x51c2653c000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000002e899300000000000000000000000000000000000000000000000000000000000000029935e73a939d4d7f7145120ddb3df79df0033d7d4436aca79781e815287e7192000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f1206000000000000000000000000000000000000000000000000000000000000000143531e44a3d6fbeaeba2d79b58e29094884e926e182b864f6a1f053b9906a95f000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000410cdac3a64a4d567187fcbf26397139bbc52364295eacffeb6251e4d2af65f0dd1fa4c454a24fe05355d83deed9d72d531ae0e0ef838b941ad1f2f3e407e9db651c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override: {"0xc63bf445e59607ae30ab377fae10260ba626bf68": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000000": "0x000000000000000000000001d2431ca38735c2fd438e2caa23f094191d89675b"}}}
  is: "0x"
  says: "a release of all 3.049875 USDT to 0x...beef, signed by a test key stored as signer, passes when another account sends it"
  for: [what, evidence-1, justification]
- id: "signed-release-refused"
  call: "0xc63bf445e59607ae30ab377fae10260ba626bf68"
  data: "0x51c2653c000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000002e899300000000000000000000000000000000000000000000000000000000000000029935e73a939d4d7f7145120ddb3df79df0033d7d4436aca79781e815287e7192000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f1206000000000000000000000000000000000000000000000000000000000000000143531e44a3d6fbeaeba2d79b58e29094884e926e182b864f6a1f053b9906a95f000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000410cdac3a64a4d567187fcbf26397139bbc52364295eacffeb6251e4d2af65f0dd1fa4c454a24fe05355d83deed9d72d531ae0e0ef838b941ad1f2f3e407e9db651c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8baa579f"
  says: "the same release reverts with InvalidSignature while the real signer is stored"
  for: [what, evidence-1]
- id: "usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc63bf445e59607ae30ab377fae10260ba626bf68"]
  is: 3049875
  says: "the escrow holds 3.049875 USDT"
  for: [what, whose]
- id: "usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc63bf445e59607ae30ab377fae10260ba626bf68"]
  is: 1000000
  says: "the escrow holds 1 USDC"
  for: [what, whose]
- id: "owner-locks"
  logs: "0xc63bf445e59607ae30ab377fae10260ba626bf68"
  topic: "0xd35adfd4421c1c51075f4b1efd40ffebc0f575366bcbcf9039d4b48e644a1b37"
  topics: ["0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7", "0x0000000000000000000000005db730b89351f286fe1825b02d68d09c1ba6efc6"]
  from: 24903970
  to: 24933000
  count: 8
  says: "every USDT lock, eight of 1 USDT, was made by the owner's account"
  for: [whose, notes]
- id: "user-lock"
  tx: "0x404c4c7cc3f73b86b001edc3b81c75c1459609a2aed21a5a52f70366c6e7b2a1"
  to: "0xc63bf445e59607ae30ab377fae10260ba626bf68"
  ok: true
  says: "the USDC came in by another account's lock call to the escrow"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-release pays all the USDT on a test key stored as signer and signed-release-refused reverts with the real one; rot-owner and upgrade show the owner replaces the key or code"
  claims: "f6ddcfb5be7ddb470c3d2f4d4dd38dd0c14b18b2d22d3ae31deb528927d70284"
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

The proxy runs unverified code at 0x5c8194fb. 0x51c2653c checks the token, chain, epoch and two nonces, recovers over an EIP-712 digest with OpenZeppelin ECDSA, requires the signer in slot 0 and transfers the token to the recipient: a release signed by a test key stored as signer pays out the USDT. The USDT came from the owner's own locks and the USDC from another account's, so whose is mixed. rotateSigner, emergencyWithdraw and the upgrade are the owner's; signer() and owner() are the same account. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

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
- 2026-12-24: checked by a second reader with a release signed by a test key; whose set to mixed (owner's USDT, a user's USDC); MEDIUM kept.

---
id: contract-a50ea405-signer-key
format: 2
title: "Yield gateway pays users' USDT on one role key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key redirects users' payouts; the proxy's admin can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa50ea405a1cd1296ab545279ec17181694dd9468#code
  proxy_of: "0x17b58c50ae2371e1aa7b91552e681666792c456a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1b48de3be7d0c8d52d49d025068de086dcfb6d8b"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the gateway to check a post-quantum signature on redeems and claims."
evidence_level: executed
checks:
- id: "proxy-impl"
  storage: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x17b58c50ae2371e1aa7b91552e681666792c456a"
  says: "the proxy delegates to implementation 0x17b58c50ae2371e1aa7b91552e681666792c456a"
  for: [notes]
- id: "version"
  call: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  fn: "version()(string)"
  is: "YieldGateway v1.3"
  says: "the proxy reports the version YieldGateway v1.3"
  for: [what]
- id: "token"
  call: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  fn: "token_()(address)"
  is: "0xdAC17F958D2ee523a2206206994597C13D831ec7"
  says: "the gateway's token is USDT"
  for: [what, whose]
- id: "token-bal"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa50ea405a1cd1296ab545279ec17181694dd9468"]
  is: 1007917
  says: "the gateway holds USDT at the block"
  for: [what, whose]
- id: "signer-role"
  call: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  fn: "SIGNER_ROLE()(bytes32)"
  is: "0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"
  says: "the signer role's id"
  for: [evidence-1]
- id: "signer-has-role"
  call: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0x922984306d7a0eb542d5028a75ef17ac9ae3b040"]
  is: true
  says: "the signer account 0x9229 holds the signer role at the block"
  for: [what, evidence-1]
- id: "admin-has-role"
  call: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xd2dc3a9e75525df7600b067ad510d357e18ded06"]
  is: true
  says: "the admin account 0xd2dc holds the default admin role at the block"
  for: [evidence-3]
- id: "admin-sets-signer"
  call: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000beef"
  from: "0xd2dc3a9e75525df7600b067ad510d357e18ded06"
  is: "0x"
  says: "the admin can call setSigner directly to grant the signer role to another account"
  for: [evidence-3]
- id: "setter-gate"
  call: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "0xe2517d3f"
  says: "setSigner rejects a caller without the admin role"
  for: [evidence-3]
- id: "admin-revokes"
  call: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  data: "0xd547741fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000922984306d7a0eb542d5028a75ef17ac9ae3b040"
  from: "0xd2dc3a9e75525df7600b067ad510d357e18ded06"
  is: "0x"
  says: "the admin can revoke the signer role from the signer directly"
  for: [evidence-3]
- id: "sig-check"
  call: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  data: "0x364cdf06000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004142cd453c6645338b84d34f135e1e332eee585b95d78dc7ed46d264264bb6038f080692e9bb89393792ddc40047d589739ca9e44a4eb51abcbff9f4425734f1431c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "YG-21: invalid signature"
  says: "a valid ECDSA signature from an account without the signer role is rejected by 0x364cdf06 with YG-21: invalid signature"
  for: [what, evidence-1, justification, action]
- id: "sig-check-9aae"
  call: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  data: "0x9aae1c01000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000418371c251125f11a7af295f3fdc63dfed58a3c21e4c18c9912d4198497d37305c50b9ddadfde04a8c9084a54275d7e0220c24dbeee7a25c7fdab274c093f4399c1c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "YG-21: invalid signature"
  says: "a valid ECDSA signature from an account without the signer role is rejected by 0x9aae1c01 with YG-21: invalid signature"
  for: [evidence-1]
- id: "signed-selector"
  bytecode: "0x17b58c50ae2371e1aa7b91552e681666792c456a"
  has: "364cdf06"
  says: "the implementation code contains the signed function 0x364cdf06"
  for: [evidence-1]
- id: "request-selector"
  bytecode: "0x17b58c50ae2371e1aa7b91552e681666792c456a"
  has: "9aae1c01"
  says: "the implementation code contains the signed function 0x9aae1c01"
  for: [evidence-1]
- id: "claim-selector"
  bytecode: "0x17b58c50ae2371e1aa7b91552e681666792c456a"
  has: "0b3c1663"
  says: "the implementation code contains the signed function 0x0b3c1663"
  for: [what, evidence-1]
- id: "sig-revert"
  bytecode: "0x17b58c50ae2371e1aa7b91552e681666792c456a"
  has: "59472d32313a20696e76616c6964207369676e6174757265"
  says: "the code contains the invalid-signature revert text YG-21: invalid signature"
  for: [evidence-1]
- id: "signer-const"
  bytecode: "0x17b58c50ae2371e1aa7b91552e681666792c456a"
  has: "e2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"
  says: "the code contains the signer role constant used by the signature check"
  for: [evidence-1]
- id: "stake-selector"
  bytecode: "0x17b58c50ae2371e1aa7b91552e681666792c456a"
  has: "7b0472f0"
  says: "the code contains the stake function 0x7b0472f0"
  for: [what, whose]
- id: "recent"
  tx: "0x21bb81211c9b2013ccbe5e51a2c3f7a7a6383078e4e823d085d26e27e6b81961"
  to: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  ok: true
  says: "a signed redeem (0x364cdf06) succeeded in block 25,656,295"
  for: [evidence-2]
- id: "do-upgrade"
  call: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  data: "0x3659cfe600000000000000000000000017b58c50ae2371e1aa7b91552e681666792c456a"
  from: "0x1b48de3be7d0c8d52d49d025068de086dcfb6d8b"
  is: "0x"
  says: "an upgrade passes when 0x1b48…6d8b calls it"
  for: [justification, action, notes]
- id: "do-upgrade-other"
  call: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  data: "0x3659cfe600000000000000000000000017b58c50ae2371e1aa7b91552e681666792c456a"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes]
- id: "unstake-selector"
  bytecode: "0x17b58c50ae2371e1aa7b91552e681666792c456a"
  has: "5db90d77"
  says: "the code contains the unstake function 0x5db90d77"
  for: [whose]
- id: "sig-pass"
  call: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  data: "0x364cdf060000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000f423f0000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000417f47ccffd986e4a257948da72c888e9081693fea00050f0dd995b897ffdcfa66423c4c6313fadb5953f4a061972699cca64b06aefcefcbfcc27c82ff9024a67d1b00000000000000000000000000000000000000000000000000000000000000"
  override: {"0xa50ea405a1cd1296ab545279ec17181694dd9468": {"stateDiff": {"0x8e43a7e44acf214f0aa5a85f56ab8dda611790b5d2937443d3c9aa627e604bcc": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  reverts_with: "YG-16: no redeem"
  says: "0x364cdf06 signed by a test key given SIGNER_ROLE passes the signature check and reverts only because no redeem exists for the dummy id"
  for: [what, evidence-1, notes]
- id: "sig-refused"
  call: "0xa50ea405a1cd1296ab545279ec17181694dd9468"
  from: "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"
  data: "0x364cdf060000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000f423f0000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000417f47ccffd986e4a257948da72c888e9081693fea00050f0dd995b897ffdcfa66423c4c6313fadb5953f4a061972699cca64b06aefcefcbfcc27c82ff9024a67d1b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "YG-21: invalid signature"
  says: "the same call reverts 'YG-21: invalid signature' while the test key lacks SIGNER_ROLE"
  for: [what, evidence-1, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader-5242, Grok"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified all proxy, role, and archive-node checks at block 26,700,000; confirmed 256-byte EIP-191 digest from tx 0x21bb8121 and simulated 0x364cdf06 passing signature verification with a test SIGNER_ROLE key. MEDIUM holds."
  claims: "04eafbbb342b07ae978ad517eb9a60aacbeceb1393fdb7a020c80f11c5c54bac"
related:
- contract-a50ea405-rotate-signer-before-migrating
---

## What happens

This gateway holds users' staked USDT positions and pays a redeemed amount to the address that a signer key names with an ECDSA signature. A quantum attacker who derives that key can sign users' redeemed funds to its own address.

## Evidence

- [The redeem and claim functions](https://etherscan.io/address/0x17b58c50ae2371e1aa7b91552e681666792c456a#code) recover the signer with ECDSA and require the signer role.
- [A signed redeem](https://etherscan.io/tx/0x21bb81211c9b2013ccbe5e51a2c3f7a7a6383078e4e823d085d26e27e6b81961) went through in 2026.
- The [admin](https://etherscan.io/address/0xd2dc3a9e75525df7600b067ad510d357e18ded06) can move the signer role to another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0x17b58c50. 0x9aae1c01 requests a vault redeem, 0x364cdf06 finishes it and credits the user, 0x0b3c1663(id, to, deadline, sig) transfers slot 6[id] to `to`. Each recovers an eth-signed hash of its arguments, a nonce, the chain id and the contract, and requires SIGNER_ROLE. setSigner, grantRole and revokeRole need the admin role. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,029 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x17b58c50ae2371e1aa7b91552e681666792c456a
- EIP-1967 admin slot at block 26,700,000: 0x1b48de3be7d0c8d52d49d025068de086dcfb6d8b
- Sourcify for 0xa50ea405a1cd1296ab545279ec17181694dd9468: verified, name TransparentUpgradeableProxy
- Sourcify and Etherscan for 0x17b58c50ae2371e1aa7b91552e681666792c456a: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $1
- Ruled out: replaying a signature: each key's nonce rises.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at block 26,700,000 by siriusthemaster:reader-5242 (#5242); verified 256-byte EIP-191 digest from 0x21bb8121 and simulated 0x364cdf06 with a test SIGNER_ROLE key.

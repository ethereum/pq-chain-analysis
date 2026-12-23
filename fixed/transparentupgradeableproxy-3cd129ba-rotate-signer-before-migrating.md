---
id: transparentupgradeableproxy-3cd129ba-rotate-signer-before-migrating
format: 2
title: Withdrawal vouchers stop verifying when a withdrawer account takes real code
status: candidate
severity: INFORMATIONAL
justification: A withdrawer key whose account takes real code stops verifying; the admin can grant the role to a
  replacement key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cd129ba3e64be523c7de4829da1ec40894ae88a'
  name: TransparentUpgradeableProxy
  code: bytecode
  code_url: https://etherscan.io/address/0x3cd129ba3e64be523c7de4829da1ec40894ae88a#code
  proxy_of: '0x01bfe9296ba5c552cc39c3b5e3f1703595a6f61f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xff7e07467c9e1854a1abee73e83a69c14fecd7da'
value:
  usd: 8
  basis: held
activity: {}
impact: liveness
action: Grant the withdrawer role to a replacement key and revoke the old one before that key's account takes real
  code.
evidence_level: bytecode
checks:
- id: created
  tx: '0xee5ae419f23444ae03cce1209b36d669d79dfb30e7378dc8a7aa78c0f658cc72'
  ok: true
  says: the deployment transaction created the proxy and ran its initialization
  for:
  - evidence-1
- id: roles
  logs: '0x3cd129ba3e64be523c7de4829da1ec40894ae88a'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 26067170
  to: 26067170
  count: 5
  says: initialization granted the admin, token-add, pause, blacklist-manager and withdrawer roles to three keys
  for:
  - evidence-1
- id: token
  logs: '0x3cd129ba3e64be523c7de4829da1ec40894ae88a'
  topic: '0x784c8f4dbf0ffedd6e72c76501c545a70f8b203b30a26ce542bf92ba87c248a4'
  from: 26067170
  to: 26067170
  count: 1
  has: 000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7
  says: initialization added USDT as the supported token
  for:
  - evidence-1
- id: rotation-grant
  logs: '0x3cd129ba3e64be523c7de4829da1ec40894ae88a'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 26067530
  to: 26067530
  count: 1
  has: 0000000000000000000000004524776e48e7919d36fde3ff886d1e0101e2e1e7
  says: the admin granted the withdrawer role to a replacement key
  for:
  - action
  - evidence-3
  - justification
- id: rotation-revoke
  logs: '0x3cd129ba3e64be523c7de4829da1ec40894ae88a'
  topic: '0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b'
  from: 26067531
  to: 26067531
  count: 1
  has: 0000000000000000000000005fa92b25dfb4f7abb6d5e3ac8938072e4c8be27d
  says: the admin revoked the withdrawer role from the key initialization had granted
  for:
  - action
  - evidence-3
  - justification
- id: paused
  call: '0x3cd129ba3e64be523c7de4829da1ec40894ae88a'
  fn: paused()(bool)
  is: true
  says: the contract is paused
  for:
  - what
- id: usdt-supported
  call: '0x3cd129ba3e64be523c7de4829da1ec40894ae88a'
  fn: isTokenSupported(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: USDT is the supported token
  for:
  - notes
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3cd129ba3e64be523c7de4829da1ec40894ae88a'
  is: 8200000
  says: the contract holds 8.2 USDT
  for:
  - what
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3cd129ba3e64be523c7de4829da1ec40894ae88a'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: withdrawer-role-now
  call: '0x3cd129ba3e64be523c7de4829da1ec40894ae88a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5d8e12c39142ff96d79d04d15d1ba1269e4fe57bb9d26f43523628b34ba108ec'
  - '0x4524776e48e7919d36fde3ff886d1e0101e2e1e7'
  is: true
  says: the replacement key holds the withdrawer role
  for:
  - what
- id: old-key-revoked
  call: '0x3cd129ba3e64be523c7de4829da1ec40894ae88a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5d8e12c39142ff96d79d04d15d1ba1269e4fe57bb9d26f43523628b34ba108ec'
  - '0x5fa92b25dfb4f7abb6d5e3ac8938072e4c8be27d'
  is: false
  says: the withdrawer key from initialization no longer holds the role
  for:
  - notes
- id: admin-role
  call: '0x3cd129ba3e64be523c7de4829da1ec40894ae88a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9764a8a3b187a934e67b18a716a589d726dec94b'
  is: true
  says: the deployment key holds the default admin role
  for:
  - action
  - justification
- id: typehash
  bytecode: '0x01bfe9296ba5c552cc39c3b5e3f1703595a6f61f'
  has: 326c87915bfb567e7bbc0443c921ad5c5d4a43f34ee18af69e8e447454e98aa0
  says: the runtime code contains the fixed type hash of the signed voucher
  for:
  - evidence-2
  - what
- id: domain
  bytecode: '0x01bfe9296ba5c552cc39c3b5e3f1703595a6f61f'
  has: 8b73c3c69bb8fe3d512ecc4cf759cc79239f7b179b0ffacaa9a75d522b39400f
  says: the code hashes an EIP-712 domain of name, version, chain id and this contract
  for:
  - evidence-2
  - what
- id: role-const
  bytecode: '0x01bfe9296ba5c552cc39c3b5e3f1703595a6f61f'
  has: 5d8e12c39142ff96d79d04d15d1ba1269e4fe57bb9d26f43523628b34ba108ec
  says: the withdrawer-role constant is embedded in the runtime code
  for:
  - evidence-2
  - what
- id: recover
  bytecode: '0x01bfe9296ba5c552cc39c3b5e3f1703595a6f61f'
  has: 6020604051602081039080840390855afa
  says: the code calls the signature precompile, forwarding all gas
  for:
  - evidence-2
  - what
- id: transfer-out
  bytecode: '0x01bfe9296ba5c552cc39c3b5e3f1703595a6f61f'
  has: 63a9059cbb
  says: the code builds an ERC-20 transfer to move tokens out
  for:
  - what
- id: signed-fn
  bytecode: '0x01bfe9296ba5c552cc39c3b5e3f1703595a6f61f'
  has: 6339c8830b
  says: the runtime code dispatches the signed voucher function
  for:
  - justification
  - what
- id: erc1271-absent
  bytecode: '0x01bfe9296ba5c552cc39c3b5e3f1703595a6f61f'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the code
  for:
  - what
- id: erc1271-absent2
  bytecode: '0x01bfe9296ba5c552cc39c3b5e3f1703595a6f61f'
  has: 0b135d3f
  absent: true
  says: the compiler-shifted ERC-1271 selector is absent from the code
  for:
  - what
- id: proxy-src
  source: '0x3cd129ba3e64be523c7de4829da1ec40894ae88a'
  file: '@openzeppelin/contracts/proxy/Proxy.sol'
  line: 31
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy forwards every call to the implementation
  for:
  - notes
- id: proxy-name
  source: '0x3cd129ba3e64be523c7de4829da1ec40894ae88a'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 62
  has: contract TransparentUpgradeableProxy is ERC1967Proxy
  says: the proxy's verified source is the standard transparent upgradeable proxy
  for:
  - name
- id: withdrawer-key-eoa
  code: '0x4524776e48e7919d36fde3ff886d1e0101e2e1e7'
  is: empty
  says: the current withdrawer key is an externally owned account
  for:
  - action
- id: admin-key-eoa
  code: '0x9764a8a3b187a934e67b18a716a589d726dec94b'
  is: empty
  says: the admin key is an externally owned account
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3cd129ba, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: 'agree: evidence-3 (non-material wording only): the rotation happened 360 blocks (~72 minutes) after deployment,
    so ''minutes after deployment'' overstates the immediacy; the grant-and-revoke facts themselves are exact. (the
    card was edited after this answer)'
- who: reader-48, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live proxy over an unverified implementation that pays its USDT out only against EIP-712 vouchers
    whose ECDSA-recovered signer must hold the withdrawer role (the current holder is a live key account; the default
    admin rotated the role once about an hour after deployment and later paused the contract, which the card states).
    INFORMATIONAL PQ-17 notice, not LOW: if a withdrawer account takes real code, the payouts stop verifying until
    the role moves; paused at the block but not closed (the pause setter is live). Bytecode evidence and one open
    question (who holds the withdrawer and admin keys) keep it a candidate. Reader correction: evidence-3''s ''minutes
    after deployment'' corrected to ''about an hour after deployment'' (360 blocks), per the refuter. Refuter agreed;
    no other corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the unverified implementation recovers voucher signatures and requires the withdrawer role, the role was rotated once by the live default admin about an hour after deployment, and the paused state at the block is stated"
  claims: "9cd3a10fbace81fc387f569c3247161f1c90d424e28f606d9d229303a26e43cb"
related: []
---

## What happens

The contract is paused and holds 8.2 USDT. Once unpaused, it pays out when a voucher signed by its withdrawer key is redeemed; ECDSA recovers the signer, which must hold the withdrawer role. A withdrawer account that takes real code stops verifying; an EIP-7702 delegation keeps working.

## Evidence

- [Initialization transaction](https://etherscan.io/tx/0xee5ae419f23444ae03cce1209b36d669d79dfb30e7378dc8a7aa78c0f658cc72) granted the withdrawer role to one key and added USDT as the supported token.
- [Runtime bytecode](https://etherscan.io/address/0x01bfe9296ba5c552cc39c3b5e3f1703595a6f61f) embeds the voucher type hash, the domain hash, the withdrawer-role constant and a call to the signature precompile.
- The [admin](https://etherscan.io/tx/0x4b9fbf3f5f360560d420f2f813ab3420fb50580aaefb51f3caaf21b033371129) replaced the withdrawer key once, about an hour after deployment, and revoked the first one.

## Reviewer notes

### Mechanism

The proxy is the verified transparent upgradeable proxy; its implementation is unverified runtime code, read by disassembly. A creation transaction at block 26067170 deployed it and called its initialize(bytes): that granted the default admin role to one key, token-add, pause and blacklist-manager roles to a second key and the withdrawer role to a third, and added USDT as the supported token. The signed function (selector 0x39c8830b) takes a voucher and a 65-byte signature. It requires a nonzero amount, a token in the supported set, a named recipient equal to the caller, no blacklist flag on the caller and the caller's stored nonce to match the voucher's. It then hashes the voucher per EIP-712 (a fixed type hash over two addresses, two integers, a uint8, a bytes32 and a bytes field) with the contract's domain and recovers the signer with the precompile at 0x01, forwarding all gas; a failed recovery reverts, and the recovered signer must hold the withdrawer role. On success it burns the nonce and transfers the amount from the contract's USDT balance. grantRole and revokeRole change who holds the withdrawer role; the code has no ERC-1271 path. The pause-role key paused the contract at block 26089225; the admin rotated the withdrawer key at blocks 26067530-26067531, so the role is held by the second key at the pinned block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A stored single signer: the recovery is checked against role membership read with the withdrawer-role constant, not against one stored address, and no function in the dispatch stores a signer address.
- Ruled out: An ERC-1271 path for signers with code: neither the final selector bytes (0x1626ba7e) nor the compiler-shifted form (0x0b135d3f) appears in the implementation's runtime code.
- Ruled out: A second token exit: the runtime code builds exactly one ERC-20 transfer call (one transfer selector, one call opcode), fed by the safe-transfer helper the voucher function uses; I found no other function that moves tokens out.
- Ruled out: A fixed-gas recovery: the precompile call forwards all available gas, so the activation-day price change alone cannot fail it.
- Ruled out: The proxy's own code: its verified source is the standard transparent proxy and holds no signature logic.

### Questions

- Who holds the withdrawer key and the admin key? Both are externally owned accounts at the block, and nothing on chain names their owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

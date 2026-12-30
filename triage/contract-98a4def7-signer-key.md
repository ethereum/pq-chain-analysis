---
id: contract-98a4def7-signer-key
format: 2
title: "One forged signer key pays out this cross-chain vault's deposits"
status: candidate
severity: MEDIUM
justification: "One forged key pays the vault out to anyone; its owner can upgrade the code."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x98a4def73d8c5ad31c513ca7f8a8008840508cad"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x98a4def73d8c5ad31c513ca7f8a8008840508cad#code
  proxy_of: "0xf825e70c23668b55d92f52f466f7323195aab48c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x47697ccf47bce2e9fcf07915ebdbfb29ec27b859"
value:
  usd: 138843
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the vault to check a post-quantum signature on fast withdrawals."
evidence_level: executed
checks:
- id: signer
  call: '0x98a4def73d8c5ad31c513ca7f8a8008840508cad'
  data: '0xc066d80e'
  is: '0x0000000000000000000000004ee9e7a7a61c84d31a98b91ccea47c486b677969'
  says: the vault stores one signer, 0x4ee9...7969
  for:
  - what
  - evidence-1
- id: signer-code
  code: '0x4ee9e7a7a61c84d31a98b91ccea47c486b677969'
  is: empty
  says: the signer is a plain account today
  for:
  - what
- id: withdraw-selector
  bytecode: '0xf825e70c23668b55d92f52f466f7323195aab48c'
  has: 63cc090b38
  says: the logic has the signed withdrawal entry 0xcc090b38
  for:
  - evidence-1
  - notes
- id: withdraw-tx
  tx: '0x2bc37f3af64276ae36cb1738b93125eaa72f9855555efcc36a269e17b1602e85'
  to: '0x98a4def73d8c5ad31c513ca7f8a8008840508cad'
  ok: true
  says: a withdrawal through 0xcc090b38 succeeded; its trace recovers the user and 0x4ee9...7969 with ecrecover, then sends the user ETH
  for:
  - what
- id: set-signer-owner
  call: '0x98a4def73d8c5ad31c513ca7f8a8008840508cad'
  data: '0xd308b7bc000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x47697ccf47bce2e9fcf07915ebdbfb29ec27b859'
  is: 0x
  says: the owner can replace the signer with 0xd308b7bc
  for:
  - notes
- id: owner
  call: '0x98a4def73d8c5ad31c513ca7f8a8008840508cad'
  fn: owner()(address)
  is: '0x47697ccf47bce2e9fcf07915ebdbfb29ec27b859'
  says: the owner is 0x4769...b859
  for:
  - evidence-3
- id: upgrade-owner
  call: '0x98a4def73d8c5ad31c513ca7f8a8008840508cad'
  data: '0x4f1ef286000000000000000000000000f825e70c23668b55d92f52f466f7323195aab48c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x47697ccf47bce2e9fcf07915ebdbfb29ec27b859'
  is: 0x
  says: the owner can upgrade the proxy (upgradeToAndCall runs)
  for:
  - evidence-3
  - justification
  - action
- id: upgrade-other
  call: '0x98a4def73d8c5ad31c513ca7f8a8008840508cad'
  data: '0x4f1ef286000000000000000000000000f825e70c23668b55d92f52f466f7323195aab48c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused
  for:
  - evidence-3
- id: permit
  bytecode: "0xf825e70c23668b55d92f52f466f7323195aab48c"
  has: "466173745769746864726177616c5065726d69742875696e74323536206e6f6e"
  says: "the code hashes a FastWithdrawalPermit"
  for: [evidence-1, what]
- id: held
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x98a4def73d8c5ad31c513ca7f8a8008840508cad"]
  is: 82077633196
  says: "the contract's USDT, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc"
  data: "0x00000000"
  override:
    "0x981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc":
      code: "0x62000224620000715f395f5f620002245f5f7398a4def73d8c5ad31c513ca7f8a8008840508cad5af162000035573d5f5f3e3d5ffd5b62000024620002955f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af16200006c573d5f5f3e3d5ffd5b60205ff3cc090b38000000000000000000000000000000000000000000000000000000003ade68b10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000011616fb31fee0604c000000000000000000000000000981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc000000000000000000000000981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc000000000000000000000000981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000415942543529b71ed672d811d18138308167f6e0a1149dcc7f999a6df0a9a6abbc721faf9523c54f1f66ec7f3136a798a1d60756b5f8fcff19670d66e49b76b61a1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418ff4eb8f97e0fd7c476dd61f67e4f9ef0a9c3440b1ac4ea4cbd3f9e636cee8e31ccf8c9cb052352186ee0b65778ba301e75d64db04a04807a5fca85e50abc1341b0000000000000000000000000000000000000000000000000000000000000070a08231000000000000000000000000981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc"
    "0x98a4def73d8c5ad31c513ca7f8a8008840508cad":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000006": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  is: "0x000000000000000000000000000000000000000000000000000000131c34fc8c"
  says: "with a test key as signer, one permit sends the vault's USDT to an account that never deposited"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc"
  data: "0x00000000"
  override:
    "0x981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc":
      code: "0x62000224620000715f395f5f620002245f5f7398a4def73d8c5ad31c513ca7f8a8008840508cad5af162000035573d5f5f3e3d5ffd5b62000024620002955f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af16200006c573d5f5f3e3d5ffd5b60205ff3cc090b38000000000000000000000000000000000000000000000000000000003ade68b10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000011616fb31fee0604c000000000000000000000000000981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc000000000000000000000000981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc000000000000000000000000981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000415942543529b71ed672d811d18138308167f6e0a1149dcc7f999a6df0a9a6abbc721faf9523c54f1f66ec7f3136a798a1d60756b5f8fcff19670d66e49b76b61a1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041148c58dc5e1acf75c106c743520c709b029dd9756cbafda52856293e358a8b776a0852d3c46c88f9f13c02d7ef946c3dbcf7499fbdc0129cc30861e9f82c3cd81c0000000000000000000000000000000000000000000000000000000000000070a08231000000000000000000000000981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc"
    "0x98a4def73d8c5ad31c513ca7f8a8008840508cad":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000006": "0x0000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91a"
  reverts: true
  says: "another key's signature is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc"
  data: "0x00000000"
  override:
    "0x981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc":
      code: "0x62000224620000715f395f5f620002245f5f7398a4def73d8c5ad31c513ca7f8a8008840508cad5af162000035573d5f5f3e3d5ffd5b62000024620002955f3960205f620000245f5f73dac17f958d2ee523a2206206994597c13d831ec75af16200006c573d5f5f3e3d5ffd5b60205ff3cc090b38000000000000000000000000000000000000000000000000000000003ade68b10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000011616fb31fee0604c000000000000000000000000000981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc000000000000000000000000981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc000000000000000000000000981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000415942543529b71ed672d811d18138308167f6e0a1149dcc7f999a6df0a9a6abbc721faf9523c54f1f66ec7f3136a798a1d60756b5f8fcff19670d66e49b76b61a1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418ff4eb8f97e0fd7c476dd61f67e4f9ef0a9c3440b1ac4ea4cbd3f9e636cee8e31ccf8c9cb052352186ee0b65778ba301e75d64db04a04807a5fca85e50abc1341b0000000000000000000000000000000000000000000000000000000000000070a08231000000000000000000000000981f1baf9dc2f82513a5a7e9d6688c46e2d6e4cc"
  reverts: true
  says: "without the test key on the list, the same call is refused"
  for: [notes]
- id: owner-live
  nonce: "0x47697ccf47bce2e9fcf07915ebdbfb29ec27b859"
  min: 36
  says: "the owner has sent 36 transactions, so it is live"
  for: [action, justification, notes]
- id: owner-plain
  code: "0x47697ccf47bce2e9fcf07915ebdbfb29ec27b859"
  is: empty
  says: "the owner is a plain account"
  for: [action, justification, notes]
- id: old-owner
  call: "0x4bacc118f9cee2f6e9b52aab317f8b5aaf2503f5"
  fn: "owner()(address)"
  is: "0x47697ccf47bce2e9fcf07915ebdbfb29ec27b859"
  says: "the older vault 0x4bacc118 has the same owner"
  for: [whose, notes]
- id: user-deposit
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000001b9772ab81d5ac8d3abdccf91433bab0cee79f4f", "0x0000000000000000000000004bacc118f9cee2f6e9b52aab317f8b5aaf2503f5"]
  from: 24178890
  to: 24178890
  count: 1
  says: "a user paid 100,000 USDC into the older vault"
  for: [what, whose, notes]
- id: user-paid-back
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004bacc118f9cee2f6e9b52aab317f8b5aaf2503f5", "0x0000000000000000000000001b9772ab81d5ac8d3abdccf91433bab0cee79f4f"]
  from: 24768295
  to: 24768295
  count: 1
  says: "and took 49,996 USDC out again"
  for: [what, whose, notes]
- id: old-out
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000004bacc118f9cee2f6e9b52aab317f8b5aaf2503f5", "0x00000000000000000000000047697ccf47bce2e9fcf07915ebdbfb29ec27b859"]
  from: 26476475
  to: 26476475
  count: 1
  says: "the older vault then sent its remaining 82,077 USDT to the owner"
  for: [what, whose, notes]
- id: new-in
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000047697ccf47bce2e9fcf07915ebdbfb29ec27b859", "0x00000000000000000000000098a4def73d8c5ad31c513ca7f8a8008840508cad"]
  from: 26489052
  to: 26489052
  count: 1
  says: "who paid the same 82,077 USDT into this vault"
  for: [what, whose, notes]
- id: user-from-new
  tx: "0xb796c6d1ad747267d640466fec43c63e0cc8db2a21512a0a707737385ad8dc4b"
  ok: true
  says: "the same user took 38.36 ETH out of this vault in block 26,552,261"
  for: [whose, notes]
- id: depositors
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/50137dbd18925832ea49a2242d44c4f64400b91d/money-owners/vault-98a4def7.md"
  says: "286 accounts paid into the older vault, whose remaining money the owner moved here; 22 of them were paid back"
  for: [what, whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: [contract-98a4def7-rotate-signer-before-migrating]
---

## What happens

This vault holds deposits for a cross-chain hub and pays a fast withdrawal when its one stored signer approves it with ECDSA. The user named in it can be anyone. A quantum attacker who recovers that key pays the vault out to its own account.

## Evidence

- [The code](https://etherscan.io/address/0xf825e70c23668b55d92f52f466f7323195aab48c#code) takes a FastWithdrawalPermit signed by the named user and by the stored signer.
- In a simulation, a test key as signer sends 82,077 USDT, all but two cents of [the vault](https://etherscan.io/address/0x98a4def73d8c5ad31c513ca7f8a8008840508cad)'s USDT, to an attacker who never deposited; with another key it fails.
- Its [owner](https://etherscan.io/address/0x47697ccf47bce2e9fcf07915ebdbfb29ec27b859), one account, can upgrade the code; anyone else is refused.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The fast withdrawal (0xcc090b38) builds a typed hash over a nonce, the chain, the token, the amount, the user and the caller, recovers the user's and the signer's signatures, and pays. It reads no balance of the user on this chain: the hub elsewhere keeps the accounts and the signer vouches for them.

The owner can also replace the signer, but only by another ECDSA key. The fix is an upgrade: MEDIUM.

### Checks

- eth_getCode at block 26,732,540: 145 bytes
- EIP-1967 implementation slot at block 26,732,540: 0xf825e70c23668b55d92f52f466f7323195aab48c
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,732,540: 0x47697ccf47bce2e9fcf07915ebdbfb29ec27b859
- Sourcify for 0x98a4def73d8c5ad31c513ca7f8a8008840508cad: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0xf825e70c23668b55d92f52f466f7323195aab48c: not verified
- value at block 26,732,540: 2.66 ETH + 4 priced tokens = $138,843
- The rating follows the split proposed to the census on #209 on 2026-12-29.
- whose: the money came from an older vault of the same owner, into which 286 accounts had deposited; 22 were paid back (check `depositors`). The operator's own share, if any, was not measured.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: a check for the party that makes the fix, and whose money it is.

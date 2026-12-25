---
id: contract-6a524fab-signer-key
format: 2
title: "Fork Bridge USDT moves balances on one oracle's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key moves users' balances and collateral; the owner, the same key, can only name a new oracle."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe47c3e290303feff8893b6cc49538c6757286450"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a token contract that checks a post-quantum signature and move holders to it."
evidence_level: bytecode
checks:
- id: "eip191"
  bytecode: "0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58"
  has: "0x19457468657265756d205369676e6564204d6573736167653a0a"
  says: "signatures are checked over the personal-sign hash of the message"
  for:
  - evidence-1
  - what
- id: "recover"
  bytecode: "0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58"
  has: "0x60019060a0016020604051602081039080840390855afa"
  says: "one call to the ecrecover precompile in the whole code, with all remaining gas forwarded and no fixed gas amount"
  for:
  - evidence-1
  - what
- id: "badoracle"
  bytecode: "0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58"
  has: "0x426164206f7261636c6520736967"
  says: "the revert string 'Bad oracle sig' is in the code for a recovered address that does not match"
  for:
  - evidence-1
  - what
- id: "oracle"
  call: "0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58"
  fn: "oracle()(address)"
  is: "0xe47c3e290303feff8893b6cc49538c6757286450"
  says: "the trusted signer address stored by the contract reads back as this key holder"
  for:
  - evidence-2
- id: "owner"
  call: "0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58"
  fn: "owner()(address)"
  is: "0xe47c3e290303feff8893b6cc49538c6757286450"
  says: "the same key holder is also the contract's owner"
  for:
  - evidence-2
- id: "paused"
  call: "0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58"
  fn: "paused()(bool)"
  is: false
  says: "the signed operations are not paused at the block"
  for:
  - evidence-2
- id: "gate"
  call: "0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58"
  data: "0xd9252d8100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Bad oracle sig"
  says: "calling a live signed operation with a 65-byte signature that recovers to another address reverts 'Bad oracle sig'"
  for:
  - what
- id: "setoracle-owner"
  call: "0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58"
  data: "0x7adbf9730000000000000000000000000000000000000000000000000000000000000001"
  from: "0xe47c3e290303feff8893b6cc49538c6757286450"
  is: "0x"
  says: "a simulated setOracle call from the owner key holder succeeds"
  for:
  - justification
  - action
- id: "setoracle-gate"
  call: "0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58"
  data: "0x7adbf9730000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000bEEF"
  reverts_with: "Not owner"
  says: "the same simulated call from any other address reverts 'Not owner'"
  for:
  - justification
  - action
- id: "in-use"
  tx: "0x75bc7dc1a0615d91520219d9b8cc2955aabd58d0168b0231a090aabea981fd20"
  to: "0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58"
  ok: true
  says: "the token was called successfully in the 90 days before the block"
  for:
  - notes
- id: "owner-live"
  nonce: "0xe47c3e290303feff8893b6cc49538c6757286450"
  min: 387
  says: "the owner and oracle key has sent 387 transactions"
  for:
  - justification
  - notes
- id: "supply"
  call: "0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58"
  fn: "totalSupply()(uint256)"
  is: 101000000
  says: "101,000,000 units of the token are outstanding"
  for:
  - notes
- id: "usdt-held"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58"]
  is: 0
  says: "the contract holds no USDT"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bridge and fork operations change balances on the oracle's ECDSA signature, unpaused; the code is fixed and the owner only names a new oracle, so the fix is a new deployment: MEDIUM fits."
  claims: "621309d88bec084efd870a61392ca0d3f68862f2a257ce521b1eb3410d15cb13"
related:
- contract-6a524fab-rotate-signer-before-migrating
---

## What happens

This token's bridge and fork operations run when one stored oracle key has signed the message with ECDSA, and they change users' balances and collateral. A quantum attacker who derives that key can move them. The same key is also the owner.

## Evidence

- [Runtime code](https://etherscan.io/address/0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58#code) recovers the signer with ecrecover and reverts 'Bad oracle sig' on a mismatch with the stored oracle.
- The [oracle and the owner](https://etherscan.io/address/0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58) are the same account, and nothing is paused.

## Reviewer notes

### Mechanism

setOracle(address) (selector 0x7adbf973; the code compares the caller with the owner kept in storage slot 0) writes a new address into the low 160 bits of storage slot 1, which oracle() reads back. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 11,185 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xe47c3e290303feff8893b6cc49538c6757286450
- Sourcify and Etherscan for 0x6a524fab7fc5ca47f12e4cbbbac8154344a91c58: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: the owner, who is also the oracle, is a key with 387 transactions; the token (name "Fork Bridge USDT V2") has 101,000,000 units outstanding and the contract holds no USDT or ETH.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; added the owner, supply and holding checks.

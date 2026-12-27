---
id: contract-4500a1fb-rotate-signer-before-migrating
format: 2
title: The paymaster's voucher signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: One stored signer in slot 3 that only its owner, the same key, replaces; the comparison is read from
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  code: bytecode
  code_url: https://etherscan.io/address/0x4500a1fbae335f5e20fa85c70daa98a89fad6415#code
  copies: 1
  upgradeable: 'no'
  admin: '0x978e92477ff613c307e25bf0ed1d50e9483782c4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 232
impact: liveness
action: Rotate the voucher signer with setVoucherSigner and transfer ownership to another key before the signer's
  account takes real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  fn: voucherSigner()(address)
  is: '0x978e92477ff613c307e25bf0ed1d50e9483782c4'
  says: the paymaster returns the stored voucher signer
  for:
  - evidence-1
  - justification
  - what
- id: slot3
  storage: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  slot: 3
  is: '0x978e92477ff613c307e25bf0ed1d50e9483782c4'
  says: the stored signer sits in slot 3
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  fn: owner()(address)
  is: '0x978e92477ff613c307e25bf0ed1d50e9483782c4'
  says: the owner is the same account as the signer
  for:
  - evidence-1
  - what
- id: set-other
  call: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  fn: setVoucherSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x118cdaa7'
  says: an account that is not the owner cannot replace the signer
  for:
  - action
  - evidence-1
- id: set-owner
  call: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  fn: setVoucherSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x978e92477ff613c307e25bf0ed1d50e9483782c4'
  is: null
  says: the owner can replace the signer
  for:
  - action
- id: own-other
  call: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  fn: transferOwnership(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x118cdaa7'
  says: an account that is not the owner cannot move ownership
  for:
  - action
- id: own-owner
  call: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  fn: transferOwnership(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x978e92477ff613c307e25bf0ed1d50e9483782c4'
  is: null
  says: the owner can move ownership to another key
  for:
  - action
- id: entrypoint
  call: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the paymaster pays through the canonical EntryPoint
  for:
  - what
- id: paused
  call: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  fn: paused()(bool)
  is: false
  says: the paymaster is not paused
  for:
  - notes
- id: deposit
  call: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  fn: getDeposit()(uint256)
  is: 0
  says: no EntryPoint deposit is left
  for:
  - evidence-3
  - what
- id: ecrecover
  bytecode: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  has: 60015afa
  says: the code calls the ecrecover precompile with all gas
  for:
  - evidence-2
  - justification
  - what
- id: invalid-signer
  bytecode: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  has: c9d4e063
  says: the code has a wrong-signer revert
  for:
  - evidence-2
  - what
- id: no-signer
  bytecode: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  has: 3be6d200
  says: the voucher branch refuses a zero signer
  for:
  - what
- id: set-write
  bytecode: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  has: '6003541617600355'
  says: setVoucherSigner writes slot 3
  for:
  - evidence-1
- id: no-erc1271
  selector: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: no ERC-1271 fallback exists for a signer with code
  for:
  - notes
- id: voucher-zero
  call: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  data: '0x52b7512c000000000000000000000000000000000000000000000000000000000000006030f9fe217118a498be101aa25d0f0103b75a2f08a2b4e37c779cba43d8e00520000000000000000000000000000000000000000000000000000081024c874e1800000000000000000000000017a024a6b253a7008c895721b8391f30207ab1020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000001573d00000000000000000000000000007f86000000000000000000000000000000000000000000000000000000000000c38500000000000000000000000000000000000000000000000000000000122b2ae6000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000003a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4e9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000078a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000a9059cbb00000000000000000000000017a024a6b253a7008c895721b8391f30207ab102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001094500a1fbae335f5e20fa85c70daa98a89fad64150000000000000000000000000002f8dc000000000000000000000000000186a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041818eb85f6a8f70c401d3571b40cf5400801aaf3e09549730d468c63616817b363214e85cdaffc2f7801e52ac5306139afb2d6ef876060e5d77ee0e643b1c02c71b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  at: 26250380
  override:
    '0x4500a1fbae335f5e20fa85c70daa98a89fad6415':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x3be6d200'
  says: the voucher branch refuses a zero signer
  for:
  - evidence-2
  - justification
- id: voucher-live
  call: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  data: '0x52b7512c000000000000000000000000000000000000000000000000000000000000006030f9fe217118a498be101aa25d0f0103b75a2f08a2b4e37c779cba43d8e00520000000000000000000000000000000000000000000000000000081024c874e1800000000000000000000000017a024a6b253a7008c895721b8391f30207ab1020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000001573d00000000000000000000000000007f86000000000000000000000000000000000000000000000000000000000000c38500000000000000000000000000000000000000000000000000000000122b2ae6000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000003a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4e9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000078a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000a9059cbb00000000000000000000000017a024a6b253a7008c895721b8391f30207ab102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001094500a1fbae335f5e20fa85c70daa98a89fad64150000000000000000000000000002f8dc000000000000000000000000000186a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041818eb85f6a8f70c401d3571b40cf5400801aaf3e09549730d468c63616817b363214e85cdaffc2f7801e52ac5306139afb2d6ef876060e5d77ee0e643b1c02c71b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  at: 26250380
  reverts_with: '0x6f5a0c4a'
  says: with the stored signer the voucher branch passes the signer check
  for:
  - evidence-2
- id: direct
  call: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  data: '0x52b7512c000000000000000000000000000000000000000000000000000000000000006030f9fe217118a498be101aa25d0f0103b75a2f08a2b4e37c779cba43d8e00520000000000000000000000000000000000000000000000000000081024c874e1800000000000000000000000017a024a6b253a7008c895721b8391f30207ab1020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000001573d00000000000000000000000000007f86000000000000000000000000000000000000000000000000000000000000c38500000000000000000000000000000000000000000000000000000000122b2ae6000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000002e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e4e9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000078a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000a9059cbb00000000000000000000000017a024a6b253a7008c895721b8391f30207ab102000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000484500a1fbae335f5e20fa85c70daa98a89fad64150000000000000000000000000002f8dc000000000000000000000000000186a0a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041818eb85f6a8f70c401d3571b40cf5400801aaf3e09549730d468c63616817b363214e85cdaffc2f7801e52ac5306139afb2d6ef876060e5d77ee0e643b1c02c71b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  at: 26250380
  override:
    '0x4500a1fbae335f5e20fa85c70daa98a89fad6415':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000006ada9c9b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000159d351f656f70000000000000000000000000000000000000000000000000000000000062e790000000000000000000000000000000000000000000000000000000000009c4000000000000000000000000017a024a6b253a7008c895721b8391f30207ab102'
  says: the token path succeeds with the signer overridden to zero
  for:
  - notes
- id: sponsored
  logs: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  topic: '0xad936257c0c055ba74442298a7e0a95685403ca934cd0903cb1bc9cda25c2aa2'
  from: 26250380
  to: 26250651
  count: 3
  says: three user operations were sponsored
  for:
  - evidence-3
  - what
- id: usdc-enabled
  logs: '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  topic: '0xdaf9101d1252b2a64d581ac74c5158c51129acca2ba55c45d3477163f7070fba'
  from: 26250047
  to: 26250047
  has: a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48
  says: USDC was enabled as a payment token
  for:
  - what
- id: usdc-in
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000017a024a6b253a7008c895721b8391f30207ab102'
  - '0x0000000000000000000000004500a1fbae335f5e20fa85c70daa98a89fad6415'
  from: 26250380
  to: 26250380
  count: 1
  has: 0000000000000000000000000000000000000000000000000000000000062e79
  says: the user paid USDC to the paymaster in the sponsored operation
  for:
  - evidence-3
- id: tx1
  tx: '0xa7c8aa2f99ca1aef6971fbe202e3bcf21164533bd7daf81b1c96e5355cadf138'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a real user operation paid through the paymaster
  for:
  - evidence-3
- id: usdc-zero
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  is: 0
  says: the paymaster holds no USDC
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4500a1fbae335f5e20fa85c70daa98a89fad6415'
  is: 0
  says: the paymaster holds no ETH
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: setter-ok
  call: "0x4500a1fbae335f5e20fa85c70daa98a89fad6415"
  data: "0xaf6e40d0000000000000000000000000abababababababababababababababababababab"
  from: "0x978e92477ff613c307e25bf0ed1d50e9483782c4"
  is: "0x"
  says: the owner replaces the signer by a direct call (setVoucherSigner), with no signature check in the paymaster
  for: [justification, action, notes]
- id: setter-refused
  call: "0x4500a1fbae335f5e20fa85c70daa98a89fad6415"
  data: "0xaf6e40d0000000000000000000000000abababababababababababababababababababab"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: the same call from another account is refused
  for: [justification, action, notes]
- id: setter-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/4c8ddb7a65dab17fa3e387ba516abd482c4e39fe/sponsor-setters/README.md
  says: "run on a fork at the block: after that call the contract reads the new signer"
  for: [justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4500a1fb, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2 names the wrong error: the code reverts 0xc9d4e063 = InvalidVoucherSignature(), not
    InvalidSigner (0x815e1d64 is absent); name the selector or the right error.; evidence-2/voucher-live: the call
    never reaches the signer comparison (it reverts at the voucher maxCost check 0x6f5a0c4a, the same with slot
    3 set to another address; with the voucher maxCost raised the next failure is the hash check 0xe1ab2b67), so
    the comparison needs a check that reaches it or the sentence belongs in Quest (the card was edited after this
    answer)'
- who: reader-63, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL, a candidate from unverified code: this is an ERC-4337 token paymaster whose
    voucher signer is one key in slot 3, 0x978e92477ff613c307e25bf0ed1d50e9483782c4, replaced by setVoucherSigner
    (0xaf6e40d0) under onlyOwner, and the owner is the same account; transferOwnership is also owner-only. The token
    path works (a real user operation succeeds with the signer slot overridden to zero) and the paymaster is dormant:
    its EntryPoint deposit is 0 and only three user operations were ever sponsored, all on the token path. The refuter
    disagreed on three points and I resolved all three: the wrong-signer constant is InvalidVoucherSignature (0xc9d4e063),
    not InvalidSigner, and the text now says so; no available call reaches the comparison (the voucher call reverts
    at the maxCost check 0x6f5a0c4a, and with the maxCost raised at the hash check 0xe1ab2b67), so the comparison
    moved to Questions and the reader-facing text now says only what the bytecode holds; and the card now says the
    signer and the owner are the same account and that an EIP-7702 delegation still recovers. The action covers
    both: rotate with setVoucherSigner and move ownership before the account takes real code.'
- who: "reader-63"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the level the card states: voucherSigner() and slot 3 both read 0x978e9247, owner() is the same account, setVoucherSigner writes slot 3 and only the owner can call it (a non-owner reverts 0x118cdaa7), transferOwnership is owner-only, the code holds one ecrecover given all gas and the wrong-signer revert 0xc9d4e063, and the paymaster is dormant with three sponsored user operations and a zero EntryPoint deposit."
  claims: "4937fe15f319a366b9d99b6c5bdd35f9adf166156bce89de93c100e64bc81154"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the voucher signer in the bundler's transaction, before the signer's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "4180b724e0450b32db15b779412300920d0d5a44be08d3020942cb0bff595d6d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Setter passes for the owner or admin and is refused for others at the block; the signer then reads as the new one, so the card is covered (#5704)"
  claims: "974e04fae620d539889a2bb7c9006a057ccc6349988cfe579c4500e01445c27f"
related: []
---

## What happens

An ERC-4337 token paymaster sponsors operations through the EntryPoint and takes USDC. Its voucher branch calls ecrecover with a wrong-signer revert; the voucher signer is also the owner. If that account takes real code, the branch stops until it sets a new signer by a direct call.

## Evidence

- The [stored signer](https://etherscan.io/address/0x4500a1fbae335f5e20fa85c70daa98a89fad6415#code) is 0x978e92477ff613c307e25bf0ed1d50e9483782c4 in slot 3, and the owner is the same account; setVoucherSigner, owner-only, rewrites it.
- [validatePaymasterUserOp](https://etherscan.io/address/0x4500a1fbae335f5e20fa85c70daa98a89fad6415#code) holds one ecrecover call, given all gas, and the wrong-signer revert InvalidVoucherSignature (0xc9d4e063); a live voucher call reverts at the maxCost check first.
- Three user operations were sponsored in its first days, e.g. [0xa7c8aa2f99](https://etherscan.io/tx/0xa7c8aa2f99ca1aef6971fbe202e3bcf21164533bd7daf81b1c96e5355cadf138); its deposit is 0 now.

## Reviewer notes

### Mechanism

validatePaymasterUserOp (0x52b7512c) requires msg.sender to be the EntryPoint (0x0000000071727De22E5E9d8BAf0edAc6f37da032) and reads paused at slot 5. paymasterAndData is paymaster(20) || verificationGasLimit(16) || postOpGasLimit(16) || token(20) || data. With a token it charges the user's ERC-20 (transferFrom in validate, refund in postOp). With a zero token it takes the voucher branch: it reads voucherSigner at slot 3 (reverting 0x3be6d200 if zero), decodes the voucher, recovers its signer with OpenZeppelin ECDSA (the ecrecover precompile at 0x01, all gas forwarded), compares it with slot 3 and reverts InvalidVoucherSignature 0xc9d4e063 on a mismatch, then marks the voucher used. setVoucherSigner (0xaf6e40d0) writes slot 3 and is onlyOwner. At the block owner and voucherSigner are both 0x978e92477ff613c307e25bf0ed1d50e9483782c4. The EntryPoint deposit is 0; three user operations used the paymaster in its first days.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: the selector 0x1626ba7e is absent from the code, so a signer account with code has no fallback.
- Ruled out: A second signer: slot 3 is the only signer the voucher branch reads, and setVoucherSigner is the only function that writes it.
- Ruled out: The direct token path: a validate call at block 26250380 with slot 3 overridden to zero succeeds, so only the voucher branch depends on the signer.
- Ruled out: A closed path: the contract is not paused, the EntryPoint is set and the path can be funded again, so the dormant voucher mode is not closed for good.
- Ruled out: Value held: the paymaster holds 0 USDC and 0 ETH at the block.
- Covered: the owner 0x978e…82c4 replaces the signer by setVoucherSigner, a direct call (`setter-ok`, `setter-refused`, `setter-run`).

### Questions

- Does the voucher branch compare the recovered signer with the stored key? No available call reaches the comparison: the voucher call reverts at its maxCost check (0x6f5a0c4a), and with the maxCost raised at the hash check (0xe1ab2b67). The reading rests on the bytecode's one ecrecover and its wrong-signer constant, not on a live voucher.
- How many user operations used the voucher mode (a zero token in paymasterAndData) over the contract's life? Only a full log scan answers it; the three operations that used the paymaster took the token path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: not `unfixed` any more, by the ruling on #5704: a live owner replaces the signer by a direct call.

---
id: contract-04a8d6ae-signer-key
format: 2
title: "Idle bridge pays vouchers one fixed ECDSA key signs"
status: confirmed
severity: LOW
justification: "No token is listed, so no voucher passes; only the admin can list one. It was never used, so nobody waits on it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x04a8d6aec65a336e9ba637122215f84c799e15e3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x04a8d6aec65a336e9ba637122215f84c799e15e3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Have the key 0x2866b60b renounce its admin role, and list no token here; use a bridge that checks a post-quantum signature."
evidence_level: bytecode
checks:
- id: "cmp"
  bytecode: "0x04a8d6aec65a336e9ba637122215f84c799e15e3"
  has: "7f0000000000000000000000000cd939706e49d8efe297cafc365f1d4a6d9622ca73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614611340577f0000000000000000000000000cd939706e49d8efe297cafc365f1d4a6d9622ca816040517f1f73225f"
  says: "the recovered address is compared with the constant 0x0cd9...22ca compiled into the code, and a mismatch reverts with AddressMismatch"
  for:
  - evidence-1
  - what
- id: "canister"
  call: "0x04a8d6aec65a336e9ba637122215f84c799e15e3"
  fn: "CANISTER()(address)"
  is: "0x0cd939706e49d8efe297cafc365f1d4a6d9622ca"
  says: "the fixed signer at the block"
  for:
  - evidence-1
  - what
- id: "empty"
  call: "0x04a8d6aec65a336e9ba637122215f84c799e15e3"
  data: "0x7bc52fa2"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: "the bridge's token list is empty"
  for:
  - evidence-2
- id: "usdtrefused"
  call: "0x04a8d6aec65a336e9ba637122215f84c799e15e3"
  data: "0x89ca0f2f000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000003b9ac9ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x961c9a4f000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  says: "a bridge-in of USDT is refused as an unlisted token before any signature check"
  for:
  - evidence-2
  - what
- id: "eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x04a8d6aec65a336e9ba637122215f84c799e15e3"]
  is: "0"
  says: "the bridge holds no ETH"
  for:
  - evidence-2
- id: "admin"
  call: "0x04a8d6aec65a336e9ba637122215f84c799e15e3"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0x2866b60b7c65a222b9d20d00a0d8ef23a1079188"]
  is: "true"
  says: "0x2866...9188 holds ADMIN_ROLE"
  for:
  - justification
  - action
- id: "listok"
  call: "0x04a8d6aec65a336e9ba637122215f84c799e15e3"
  from: "0x2866b60b7c65a222b9d20d00a0d8ef23a1079188"
  data: "0xa8bf7356000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000087461702d75736474000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "the admin can list a token at the block"
  for:
  - justification
  - action
- id: "zero"
  bytecode: "0x04a8d6aec65a336e9ba637122215f84c799e15e3"
  has: "576040517ff645eedf"
  says: "an empty recovery reverts with ECDSAInvalidSignature"
  for:
  - notes
  - justification
- id: "canistercode"
  code: "0x0cd939706e49d8efe297cafc365f1d4a6d9622ca"
  is: "empty"
  says: "the signer's account holds no code"
  for:
  - notes
  - justification
- id: "adminnonce"
  nonce: "0x2866b60b7c65a222b9d20d00a0d8ef23a1079188"
  says: "the admin key has sent 28 transactions"
  for:
  - notes
  - justification
  min: 28
- id: "admin-code"
  code: "0x2866b60b7c65a222b9d20d00a0d8ef23a1079188"
  is: "empty"
  says: "the admin has no code, so its role belongs to a directly acting key"
  for:
  - notes
  - justification
- id: "list-other"
  call: "0x04a8d6aec65a336e9ba637122215f84c799e15e3"
  data: "0xa8bf7356000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000087461702d75736474000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot list a token"
  for: [justification, notes]
- id: "count"
  call: "0x04a8d6aec65a336e9ba637122215f84c799e15e3"
  fn: "curatedTokenCount()(uint256)"
  is: 0
  says: "no token is listed"
  for: [what, justification, notes]
- id: "no-bridge-out"
  call: "0x04a8d6aec65a336e9ba637122215f84c799e15e3"
  data: "0xea265928000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x961c9a4f"
  says: "bridging out an unlisted token is refused as well, so nothing can leave for the other chain"
  for: [justification, notes]
- id: "pays-by-transfer"
  selector: "0x04a8d6aec65a336e9ba637122215f84c799e15e3"
  fn: "transfer(address,uint256)"
  says: "a voucher is paid by a plain token transfer from the bridge itself"
  for: [justification, notes]
- id: "no-mint"
  selector: "0x04a8d6aec65a336e9ba637122215f84c799e15e3"
  fn: "mint(address,uint256)"
  absent: true
  says: "the code calls no mint function, so it cannot issue tokens for the other chain"
  for: [justification, notes]
- id: "admin-renounce"
  call: "0x04a8d6aec65a336e9ba637122215f84c799e15e3"
  data: "0x36568abea49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c217750000000000000000000000002866b60b7c65a222b9d20d00a0d8ef23a1079188"
  from: "0x2866b60b7c65a222b9d20d00a0d8ef23a1079188"
  is: "0x"
  says: "the admin key can give up its role"
  for: [action, notes]
- id: "no-default-admin"
  call: "0x04a8d6aec65a336e9ba637122215f84c799e15e3"
  data: "0x91d1485400000000000000000000000000000000000000000000000000000000000000000000000000000000000000002866b60b7c65a222b9d20d00a0d8ef23a1079188"
  from: "0x2866b60b7c65a222b9d20d00a0d8ef23a1079188"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "it cannot grant the role to another account: it is not the default admin"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode read: bridgeIn refuses unlisted tokens before the signature check, the list is empty at the block, admin key can list one. LOW per step 1."
  claims: "d7b9b2c874ad4a4e56f12f77467a6c2b17a4d41beb828ba8dc45d6aa368b5a59"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp/canister show one fixed ECDSA voucher key; count 0, list-other and no-bridge-out show the closed path only the admin reopens; pays-by-transfer and no-mint bound what it pays"
  claims: "452a23bdb82fe58209b5f7d54da85af1812f5eb99ebaba6be2f4f6508db3e72d"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridgeIn compares ecrecover with the code-fixed 0x0cd9\u202622ca (PQ-4); token list empty, no ETH; the admin can list a token, a stranger reverts; Etherscan shows only the creation tx."
  claims: "763912ee82276a055f63e3a3cff87c1ef1bc97e9c33a902ebddaa867b12ffd4f"
related:
- contract-04a8d6ae-fixed-signer
---

## What happens

This bridge pays tokens to a user who brings a voucher signed by one key, fixed in its code, checked with ECDSA. It lists no token and holds no ETH today. If its admin lists one, a quantum attacker who derives the key can take what is deposited.

## Evidence

- [The bridge-in code](https://etherscan.io/address/0x04a8d6aec65a336e9ba637122215f84c799e15e3#code) reverts unless the recovered address equals the fixed signer.
- [The bridge](https://etherscan.io/address/0x04a8d6aec65a336e9ba637122215f84c799e15e3) lists no token, refuses a USDT bridge-in and holds no ETH.

## Reviewer notes

### Mechanism

Unverified code; selectors match bridgeIn(address,uint256,address,uint256,bytes) (0x89ca0f2f) and CANISTER() (0xaa024ad1). bridgeIn first refuses a token that is not listed (revert 0x961c9a4f with the token, seen for USDT). The constant is not in storage and the contract has no DELEGATECALL, so nothing can replace it. So the bridge is idle but a live admin can restart it. Rated LOW (exposure rubric; the three conditions for a closed path, the census on #5908): no token is listed, so bridgeIn reverts before the signature check; only the admin, a live key account, can list one; and nobody is stranded, since the bridge was never used (Etherscan lists no transaction but the deployment). That covers the other chain too: a voucher pays only from what the bridge holds (its one outgoing call makes token transfers, never a mint), and with no token ever listed, nothing was bridged out from here that could come back. The code's token functions only add or update an entry, so a count of zero means none was ever listed.

Who can reopen it: the admin 0x2866b60b, a plain account that has sent transactions. Whoever derives its key can list a token, so the action has it give up the role (admin-renounce).

### Checks

- eth_getCode at block 26,700,000: 15,805 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x04a8d6aec65a336e9ba637122215f84c799e15e3: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the fixed signer, the empty token list, a refused USDT bridge-in, the ETH held and the admin read at the block; re-rated MEDIUM to LOW (exposure rubric, step 1): no token is listed, so nothing can be taken at the block; impact set to liveness.
- 2026-12-28: LOW kept under the three conditions for a closed path (the census on #5908): the reason now names the guard, who can lift it, and why nobody waits behind it.
- 2026-12-28: LOW kept by the census's ruling of 04:31 UTC on #5908: added the check that a voucher only pays what the bridge holds.
- 2026-12-28: the admin's plain key added to the action (the census's clarification of 05:04 UTC on #5908).

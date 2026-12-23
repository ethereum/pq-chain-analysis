---
id: contract-04a8d6ae-fixed-signer
format: 2
title: Idle bridge stops paying in once its fixed voucher signer takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, bridge users lose their bridge-in and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04a8d6aec65a336e9ba637122215f84c799e15e3'
  code: bytecode
  code_url: https://etherscan.io/address/0x04a8d6aec65a336e9ba637122215f84c799e15e3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: List no token on this bridge, or move to one whose signer can be replaced, before its signer takes real
  code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x04a8d6aec65a336e9ba637122215f84c799e15e3'
  has: 7f0000000000000000000000000cd939706e49d8efe297cafc365f1d4a6d9622ca73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614611340577f0000000000000000000000000cd939706e49d8efe297cafc365f1d4a6d9622ca816040517f1f73225f
  says: the recovered address is compared with the constant 0x0cd9...22ca compiled into the code, and a mismatch
    reverts with AddressMismatch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  bytecode: '0x04a8d6aec65a336e9ba637122215f84c799e15e3'
  has: 576040517ff645eedf
  says: an empty recovery reverts with ECDSAInvalidSignature
  for:
  - what
- id: canister
  call: '0x04a8d6aec65a336e9ba637122215f84c799e15e3'
  fn: CANISTER()(address)
  is: '0x0cd939706e49d8efe297cafc365f1d4a6d9622ca'
  says: the fixed signer at the block
  for:
  - evidence-1
  - justification
  - what
- id: canistercode
  code: '0x0cd939706e49d8efe297cafc365f1d4a6d9622ca'
  is: empty
  says: the signer's account holds no code
  for:
  - evidence-1
- id: empty
  call: '0x04a8d6aec65a336e9ba637122215f84c799e15e3'
  data: '0x7bc52fa2'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: the bridge's token list is empty
  for:
  - evidence-2
  - what
- id: usdtrefused
  call: '0x04a8d6aec65a336e9ba637122215f84c799e15e3'
  data: '0x89ca0f2f000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000003b9ac9ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x961c9a4f000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
  says: a bridge-in of USDT is refused as an unlisted token before any signature check
  for:
  - evidence-2
  - justification
  - notes
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x04a8d6aec65a336e9ba637122215f84c799e15e3'
  is: '0'
  says: the bridge holds no ETH
  for:
  - evidence-2
  - what
- id: admin
  call: '0x04a8d6aec65a336e9ba637122215f84c799e15e3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x2866b60b7c65a222b9d20d00a0d8ef23a1079188'
  is: 'true'
  says: 0x2866...9188 holds ADMIN_ROLE
  for:
  - action
  - what
- id: adminnonce
  nonce: '0x2866b60b7c65a222b9d20d00a0d8ef23a1079188'
  is: 28
  says: the admin key has sent 28 transactions
  for:
  - what
- id: admin-code
  code: '0x2866b60b7c65a222b9d20d00a0d8ef23a1079188'
  is: empty
  says: the admin has no code, so its role belongs to a directly acting key
  for: [what, action, notes]
- id: listok
  call: '0x04a8d6aec65a336e9ba637122215f84c799e15e3'
  from: '0x2866b60b7c65a222b9d20d00a0d8ef23a1079188'
  data: '0xa8bf7356000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000087461702d75736474000000000000000000000000000000000000000000000000'
  is: 0x
  says: the admin can list a token at the block
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-04a8d6ae, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EthBridge-pattern bridge: bridge-ins pay only on an ECDSA voucher whose signer equals
    an address fixed as a constant in the code (no setter, no delegatecall, no proxy). Re-rated from HIGH to INFORMATIONAL,
    PQ-17: it breaks only if that signer moves its own account to real code (a migration notice). Idle at the block:
    an empty token list, no ETH or tokens; a live ADMIN_ROLE key can list a token and reopen it, so dormant, not
    closed. The same signer and bridge code are filed at 0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413 (ethbridge-d40ffe9b-fixed-signer);
    this address is a copy with its own state. A candidate on bytecode evidence. The refuter agreed with every part.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks at the block show the recovered address compared with a constant signer that holds no code; no token is listed; a live ADMIN_ROLE key can list one, so the path stays open."
  claims: "4e20ce8c921238cc28dd299c3334ad2c9b6b7eefa70b1810de7f5c9ca571e587"
- who: "skylenet:T-01a25ad7-9948-701d-aed5-6bc66b39c13b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Runtime enforces recovery against the fixed signer; pinned reads establish an empty token list and a code-free ADMIN_ROLE holder whose listing call succeeds, so the bridge is dormant, not closed."
  claims: "c27fc92ed8dcd5528e26afd5eb594d82f9b320843fd1c68aaf32f797cb21d5d2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridge users hold the key's signature and lose their bridge-in; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "dcccc66b12d3202f5e88c903b033321d06838904c9cfcb3ebe82dd8cf3335a0a"
related: []
---

## What happens

This idle bridge pays a bridge-in only on a voucher signed by one key fixed in its code. If that key's account takes real code, bridge users lose the payment and cannot make it vouch; an EIP-7702 delegation keeps working. It lists no token and holds no ETH; a live admin can list one.

## Evidence

- [The bridge-in code](https://etherscan.io/address/0x04a8d6aec65a336e9ba637122215f84c799e15e3#code) reverts unless the recovered address equals the fixed signer, which holds no code.
- [The bridge](https://etherscan.io/address/0x04a8d6aec65a336e9ba637122215f84c799e15e3) lists no token, refuses a USDT bridge-in and holds no ETH.

## Reviewer notes

### Mechanism

Unverified code; selectors match bridgeIn(address,uint256,address,uint256,bytes) (0x89ca0f2f) and CANISTER() (0xaa024ad1). bridgeIn first refuses a token that is not listed (revert 0x961c9a4f with the token, seen for USDT). It then recovers the voucher signature with an OpenZeppelin-style tryRecover that forwards all gas to the precompile and reverts with ECDSAInvalidSignature (0xf645eedf) on an empty result; then, at bytecode 0x1290-0x1308, it compares the recovered address with the constant 0x0cd939706e49d8efe297cafc365f1d4a6d9622ca compiled into the code and reverts with AddressMismatch (0x1f73225f) if they differ. The constant is not in storage and the contract has no DELEGATECALL, so nothing can replace it. The token list (selector 0x7bc52fa2, the list of token, name, decimals entries) is empty at the block; the same call on the other EthBridge, 0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413, returns its 23 tokens. Adding a token (selector 0xa8bf7356) needs ADMIN_ROLE (0xa498...1775); a call from a non-holder reverts with AccessControlUnauthorizedAccount, and the same call from 0x2866b60b7c65a222b9d20d00a0d8ef23a1079188, which holds ADMIN_ROLE, has no code and has sent 28 transactions, succeeds. So the bridge is idle but a live admin can restart it. Amended text: bridge users send the key's signature and lose their bridge-in when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the only STATICCALL in the code is the precompile call, preceded by GAS (all gas forwarded); no PUSH2 3000 before a STATICCALL.
- Ruled out: an ERC-1271 path for a signer with code: the code compares only the recovered address with the constant (bytecode 0x1290-0x1308).
- Ruled out: a rated rechecked-voucher finding: no token is listed, so no voucher can be redeemed here now; the signer signs vouchers as the bridge's fixed operator after a user's bridge-out on the other chain, as settled for the other EthBridge.
- Ruled out: the path closed for good: the ADMIN_ROLE holder 0x2866b60b7c65a222b9d20d00a0d8ef23a1079188 is a key with 28 transactions and a token listing from it succeeds at the block.
- Ruled out: a failure under the change with nobody migrating: no transaction called this address in the 90 days to the block, and no replay is listed for it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading narrows the holdings claim to ETH; an empty token list does not establish token balances.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).

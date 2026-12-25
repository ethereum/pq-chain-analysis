---
id: contract-bf151b7b-signer-key
format: 2
title: "DERI bridge pays claims on one stored key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key takes all the DERI; the admin multisig can replace the contract's code by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbf151b7be7208afb5f13040a2308bb84b55f5044#code
  proxy_of: "0x662720be41289dbd6a1d574be7202f1e3487d216"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x716ca912728505438eeb118db014104cc74e6f0d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Set a contract version that checks a post-quantum signature, and stop claims until then."
evidence_level: bytecode
checks:
- id: "pset"
  bytecode: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  has: "5b6000546001600160a01b0316331461027957604051634755657960e01b815260040160405180910390fd5b600180546001600160a01b0319166001600160a01b03"
  says: "setImplementation checks the caller against the admin in slot 0 and overwrites slot 1"
  for: [evidence-2, upgradeable]
- id: "admin"
  call: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  fn: "admin()(address)"
  is: "0x716Ca912728505438eeb118Db014104CC74E6f0d"
  says: "the admin of the bridge"
  for: [what, justification, evidence-2, upgradeable]
- id: "admins"
  call: "0x716ca912728505438eeb118db014104cc74e6f0d"
  fn: "getAllAdmins()(address[])"
  is: ["0x67bfd33a75d8b17e838bebdaf7e646344936dde6", "0xfaa8e0400317d90d3006ddcc49d94d01661492c0", "0xf89d02465310b1574f2d007ff6d5d3788917bef9", "0xa8e6642e1244b8286254e57eee6354b674e13c67"]
  says: "the admin contract is a multisig with four admins"
  for: [what, justification, evidence-2]
- id: "confirms"
  call: "0x716ca912728505438eeb118db014104cc74e6f0d"
  fn: "numConfirmationsRequired()(uint256)"
  is: "3"
  says: "the multisig needs three confirmations"
  for: [justification, evidence-2]
- id: "signer"
  call: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  fn: "signer()(address)"
  is: "0x0edCDd8C104691aAF7ed876311b52435E8382d3e"
  says: "the stored signer at the block"
  for: [what, justification, action]
- id: "recover"
  bytecode: "0x662720be41289dbd6a1d574be7202f1e3487d216"
  has: "60019060a0016020604051602081039080840390855afa1580156108bf573d6000803e3d6000fd5b5050604051601f1901516002549092506001600160a01b038084169116149050"
  says: "claim calls the ecrecover precompile with all gas and compares the result with the signer in slot 2"
  for: [what, justification, action]
- id: "unauth"
  bytecode: "0x662720be41289dbd6a1d574be7202f1e3487d216"
  has: "576f726d686f6c652e636c61696d3a20756e617574686f72697a6564"
  says: "a mismatch reverts with 'Wormhole.claim: unauthorized'"
  for: [what]
- id: "setsigner"
  bytecode: "0x662720be41289dbd6a1d574be7202f1e3487d216"
  has: "5b6000546001600160a01b031633146105e557604051634755657960e01b815260040160405180910390fd5b600280546001600160a01b0319166001600160a01b039290921691909117905556"
  says: "setSigner requires the admin in slot 0 as caller and overwrites the signer in slot 2"
  for: [what, justification]
- id: "transfer"
  bytecode: "0x662720be41289dbd6a1d574be7202f1e3487d216"
  has: "5b60405163a9059cbb60e01b8152336004820152"
  says: "a valid claim transfers tokens to the caller"
  for: [what]
- id: "token"
  call: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  fn: "tokenAddress()(address)"
  is: "0xA487bF43cF3b10dffc97A9A744cbB7036965d3b9"
  says: "the token the bridge pays out"
  for: [what]
- id: "mintburn"
  call: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  fn: "allowMintBurn()(bool)"
  is: "false"
  says: "claims pay from the bridge's balance rather than minting"
  for: [notes]
- id: "held"
  call: "0xa487bf43cf3b10dffc97a9a744cbb7036965d3b9"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbf151b7be7208afb5f13040a2308bb84b55f5044"]
  is: 59511702811111879684347211
  says: "the bridge holds about 59.5 million DERI"
  for: [what]
- id: "tx"
  tx: "0x3e0b30261285ff5d42c3a45b3374ca2c075db11922ec10b0c3ba87fee1738a90"
  to: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  ok: true
  says: "a real claim sent directly to the bridge"
  for: [evidence-1]
- id: "pfallback"
  bytecode: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  has: "5b6001546001600160a01b03163660008037600080366000845af4"
  says: "the fallback delegate-calls the address stored in slot 1"
  for: [proxy_of]
- id: "slot1"
  storage: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  slot: "0x1"
  is: "0x000000000000000000000000662720be41289dbd6a1d574be7202f1e3487d216"
  says: "slot 1 holds the implementation"
  for: [proxy_of]
- id: "impl"
  call: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  fn: "implementation()(address)"
  is: "0x662720bE41289Dbd6a1D574bE7202F1e3487D216"
  says: "the proxy reports its implementation"
  for: [proxy_of]
- id: "set-signer-ok"
  call: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  data: "0x6c19e7830000000000000000000000000000000000000000000000000000000000000001"
  from: "0x716ca912728505438eeb118db014104cc74e6f0d"
  is: "0x"
  says: "the admin multisig's setSigner call passes"
  for: [justification, action]
- id: "set-signer-no"
  call: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  data: "0x6c19e7830000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "0x47556579"
  says: "another account's setSigner reverts with the OnlyAdmin error 0x47556579"
  for: [justification]
- id: "set-impl-ok"
  call: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  data: "0xd784d4260000000000000000000000000000000000000000000000000000000000000001"
  from: "0x716ca912728505438eeb118db014104cc74e6f0d"
  is: "0x"
  says: "the admin multisig's setImplementation call passes, so the multisig alone can replace the code"
  for: [justification, action]
- id: "set-impl-no"
  call: "0xbf151b7be7208afb5f13040a2308bb84b55f5044"
  data: "0xd784d4260000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000001234"
  reverts_with: "0x47556579"
  says: "another account's setImplementation reverts with the OnlyAdmin error 0x47556579"
  for: [justification]
- id: "msig-live"
  nonce: "0xf89d02465310b1574f2d007ff6d5d3788917bef9"
  min: 31
  says: "one of the multisig's four admins has sent 31 transactions; two more have sent 16 and 2"
  for: [justification]
- id: "payout"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000000000000000000000000000000000000000000380000000000000000000000000a487bf43cf3b10dffc97a9a744cbb7036965d3b900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bf151b7be7208afb5f13040a2308bb84b55f504400000000000000000000000000000000000000000000000000000000000000000000000000000000bf151b7be7208afb5f13040a2308bb84b55f50440000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e4be6d456d00000000000000000000000000000000000000000000021e19e0c9bab24000000000000000000000000000000000000000000000000000000000000000005157000000000000000000000000b22c5a9e69b3e46978cecaa70c54f0063b90d2f60000000000000000000000000000000000000000000000000000000000000054000000000000000000000000000000000000000000000000000000000000001cd9f8d93a7721857ea917e59fdda582f0fdb3e89582cc344355a7adc03dca0c7340b49127ad65e5599db5153013b46facbc8fb7fc241fcee78be3b947450dc90a00000000000000000000000000000000000000000000000000000000000000000000000000000000a487bf43cf3b10dffc97a9a744cbb7036965d3b900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000bf151b7be7208afb5f13040a2308bb84b55f504400000000000000000000000000000000000000000000000000000000000000000000000000000000a487bf43cf3b10dffc97a9a744cbb7036965d3b900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000"
  override: {"0xbf151b7be7208afb5f13040a2308bb84b55f5044": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000002": "0x00000000000000000000000085aa7176cf86f82a96ff5995256e08d03262ad8b"}}}
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000313a17dfb1bf558647554b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000003137f9c5d0f59ad407554b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000021e19e0c9bab2400000"
  says: "the claim pays 10,000 DERI: the bridge's balance falls by exactly what the caller's rises, over the test key in the signer slot"
  for: [what, evidence-1, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the payout check moves 10,000 DERI out on a claim signed by a test key placed in the signer slot, and the setter checks show only the live 3-of-4 multisig can replace the signer or the code"
  claims: "fe559376df51b670c700a2d10ac5fa9bddb9490a28947f1c5144ee1ea5b94898"
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the payout check moves 10,000 DERI out on a claim signed by a test key placed in the signer slot, and the setter checks show only the live 3-of-4 multisig can replace the signer or the code"
  claims: "d9b7e8b46e40e593e2f9af0e3c65f603f8f6badfca5243eb6dfe572d5be28016"
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the payout check moves 10,000 DERI out on a claim signed by a test key placed in the signer slot, and the setter checks show only the live 3-of-4 multisig can replace the signer or the code"
  claims: "192c69cb69cc94e903dce2c47e34f0d5c16d79808db220f057c6616b776e7cec"
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the payout check moves 10,000 DERI out on a claim signed by a test key placed in the signer slot, and the setter checks show only the live 3-of-4 multisig can replace the signer or the code"
  claims: "e3e882dd1a620a928d777453fd7ac3c46ec7c130789f6b25d7f77645cfb403b9"
related:
- contract-bf151b7b-rotate-signer-before-migrating
---

## What happens

This bridge holds about 59.5 million DERI and pays them on claims its one stored key signed with ECDSA. A quantum attacker who derives that key can sign itself claims for all of them.

## Evidence

- [Unverified code](https://etherscan.io/address/0x662720be41289dbd6a1d574be7202f1e3487d216#code): claim recovers the signer with ecrecover and refuses any other than the stored one.
- The [admin](https://etherscan.io/address/0x716ca912728505438eeb118db014104cc74e6f0d) is a multisig of four that can set new code and a new signer with three confirmations.

## Reviewer notes

### Mechanism

Unverified code. The proxy delegates to the implementation in slot 1. claim rebuilds an EIP-712 digest with the caller, marks it used, recovers the signer with ecrecover and compares it with the stored signer; then it transfers DERI to the caller. A check wraps a claim in Multicall3's aggregate3 with the balances read before and after: a claim signed by the key in the signer slot pays 10,000 DERI from the bridge's balance to the caller it names, and the digest binds the caller, so the stored signer chooses who is paid. setSigner and setImplementation require the admin, a 3-of-4 multisig whose admins are live, and no other account can call them. No pause and no way to switch the signer's check to another verifier beside the code replacement. Rated MEDIUM (exposure rubric, step 3): the fix is a code replacement by the admin multisig, several parties of one team acting. By R1/R2 (the owner, 2026-12-25): the stored signer paying the pool out is not a fix; the fix is the code replacement by the admin multisig, the bridge’s own administration, which ends the forgery and leaves claims payable, so MEDIUM.

### Checks

- eth_getCode at block 26,700,000: 838 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- admin() at block 26,700,000: 0x716ca912728505438eeb118db014104cc74e6f0d
- Sourcify and Etherscan for 0xbf151b7be7208afb5f13040a2308bb84b55f5044: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0 (the DERI it holds is not priced by the registry's table)
- The payout check's claim: the digest is built the way the code builds it, from the real claim 0x3e0b3026 (its structure read in a trace of that call at 0x19202a7): keccak256(abi.encode(type hash 0xbc2f7fa5, caller, amount, nonce, the fourth argument, 1, the bridge, the fifth argument)), over the domain keccak256(abi.encode(0x8cad9568, 0x295cfc07, 1, the bridge)); the test key's address replaces the signer in slot 2 by a state diff, and the caller is Multicall3, which aggregate3 makes msg.sender. The call runs at 30M gas.
- Ruled out: minting: allowMintBurn is false, so claims pay from the balance.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the setter calls, the multisig's liveness and a forged-claim payout read at the block; MEDIUM kept: R1/R2 (the owner, 2026-12-25) — the stored signer paying the pool out is not a fix; the fix is the admin multisig’s code replacement, the bridge’s own administration.
- 2026-12-25: rated by R1/R2, the owner, 2026-12-25.

---
id: contract-de6be0ed-7702-own-key-only
format: 2
title: Account's funds lock if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-12-17
block: 26650000
contract:
  address: '0xde6be0ed98d9420e63821642de96c3b44bcc7e24'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xde6be0ed98d9420e63821642de96c3b44bcc7e24#code
  proxy_of: null
  copies: 1
  family: '0x22e96c0cfe22bfd7064fefd0cc53f9562dc90113d44fae063c6658d045c2a410'
  upgradeable: null
  admin: null
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: bytecode
sources:
- study: eip-8151-impact
  who: skylenet:T-01a287aa-6942-7241-a001-c92f756d59b4 (DeepSeek)
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: skylenet:T-01a287aa-6942-7241-a001-c92f756d59b4, DeepSeek
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Checks re-ran at the block: the account delegates to 0x8e9f05fa; isValidSignature and validateUserOp accept only the account''s own recovered address, and execute functions are guarded to the account or EntryPoint; the account has nonce 24 and 0.000354 ETH; as real code its key recovers nothing and it cannot send, so its funds lock. Candidate with no open question.'
  claims: ddef5eafec0a4c3b16f337038d98733c3d8f476a1adc96ac244e03cd222b9327
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation to 0x8e9f05fa read at the block; calls show isValidSignature/validateUserOp refuse another key and execute/executeBatch revert for a stranger; ETH and nonce match; no other card."
  claims: "efeb2621cde51e58cabdebf5abb6cbe43e837760a759dd7fc47276e3f966c20a"
related: []
checks:
- id: ivs
  bytecode: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  has: 5b5f306001600160a01b031661023d84848080601f0160208091040260200160405190810160405280939291908181526020018383808284375f9201919091525089939250506105db9050565b6001600160a01b031614610259576001600160e01b0319610262565b630b135d3f60e11b
  says: isValidSignature returns the ERC-1271 magic value only when the recovered address equals the account's own
    address (ADDRESS)
  for:
  - evidence-1
  - justification
  - what
- id: vuo
  bytecode: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  has: 5b3061035861031c610100870187610b39565b8080601f0160208091040260200160405190810160405280939291908181526020018383808284375f9201919091525088939250506105db9050565b6001600160a01b03161461036d57600161036f565b5f5b
  says: validateUserOp returns success (0) only when the user operation's signature recovers the account's own address,
    else 1
  for:
  - evidence-1
  - justification
  - what
- id: guard
  bytecode: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  has: 3330148015906103b35750336001600160a01b037f0000000000000000000000004337084d9e255ff0702461cf8895ce9e3b5ff1081614155b15
  says: executeBatch runs only when the caller is the account itself or the EntryPoint 0x4337084d9e255ff0702461cf8895ce9e3b5ff108
  for:
  - evidence-2
  - what
  - action
- id: sel1271
  selector: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  fn: isValidSignature(bytes32,bytes)
  says: the logic answers ERC-1271
  for:
  - what
- id: sel4337
  selector: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the logic validates ERC-4337 user operations
  for:
  - what
- id: selexec
  selector: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  fn: execute(address,uint256,bytes)
  says: the logic has an execute function
  for:
  - evidence-2
- id: selbatch
  selector: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  fn: executeBatch((address,uint256,bytes)[])
  says: the logic has an executeBatch function
  for:
  - evidence-2
- id: deleg
  code: '0xde6be0ed98d9420e63821642de96c3b44bcc7e24'
  is: delegation
  target: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  says: this account holds an EIP-7702 delegation to this logic
  for:
  - what
  - justification
  - action
  - evidence-3
  - name
- id: guardexec
  bytecode: '0x8e9f05fa663339c3ea9167af9458ca88208cb8b0'
  has: 3330148015906105305750336001600160a01b037f0000000000000000000000004337084d9e255ff0702461cf8895ce9e3b5ff1081614155b15
  says: execute runs only when the caller is the account itself or the EntryPoint 0x4337084d9e255ff0702461cf8895ce9e3b5ff108
  for:
  - evidence-2
  - what
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xde6be0ed98d9420e63821642de96c3b44bcc7e24'
  is: '354209795863067'
  says: the delegating account holds about 0.00035 ETH
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - action
- id: nonce
  nonce: '0xde6be0ed98d9420e63821642de96c3b44bcc7e24'
  is: 24
  says: the account has a nonce of 24
  for:
  - evidence-3
  - notes
- id: exec-stranger
  call: '0xde6be0ed98d9420e63821642de96c3b44bcc7e24'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xa7300adb000000000000000000000000000000000000000000000000000000000000dead'
  says: execute on the account, called by an address that is neither the account nor the EntryPoint, reverts
  for:
  - evidence-2
  - notes
- id: ivs-other
  call: '0xde6be0ed98d9420e63821642de96c3b44bcc7e24'
  data: '0x1626ba7e0000000000000000000000000000000000000000000000000000000000000dde000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000414262dae368a25f018a72beeb8da6741d2e8c7731d108d696a8f5d2b44438392b3192ccb9aa1df198728d5c47634305c8f5a4f27933a44c4379dd7c3b8e9db9761b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: isValidSignature at the account refuses (0xffffffff) a signature by another key (0x7e5f…5bdf, private key 1)
  for:
  - evidence-1
  - what
- id: ivs-other-eth
  call: '0xde6be0ed98d9420e63821642de96c3b44bcc7e24'
  data: '0x1626ba7e0000000000000000000000000000000000000000000000000000000000000dde0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004131d654e892eeaf3f4b0538917900f7f5449de2ca520dfdf6d1ac4a2b0f98b7d276426e37fd617ed6c9395e156e81907d689a720055ff9114c3ec1c1f94ce10571b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same key's signature of the hash as a personal message is refused too
  for:
  - evidence-1
  - what
- id: vuo-other
  call: '0xde6be0ed98d9420e63821642de96c3b44bcc7e24'
  data: '0x19822f7c00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000dde0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de6be0ed98d9420e63821642de96c3b44bcc7e240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414262dae368a25f018a72beeb8da6741d2e8c7731d108d696a8f5d2b44438392b3192ccb9aa1df198728d5c47634305c8f5a4f27933a44c4379dd7c3b8e9db9761b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: validateUserOp, called by the EntryPoint, returns 1 (invalid) for a user operation signed by another key
  for:
  - evidence-1
  - what
- id: vuo-other-eth
  call: '0xde6be0ed98d9420e63821642de96c3b44bcc7e24'
  data: '0x19822f7c00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000dde0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de6be0ed98d9420e63821642de96c3b44bcc7e2400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004131d654e892eeaf3f4b0538917900f7f5449de2ca520dfdf6d1ac4a2b0f98b7d276426e37fd617ed6c9395e156e81907d689a720055ff9114c3ec1c1f94ce10571b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same with the signature over the hash as a personal message
  for:
  - evidence-1
  - what
- id: batch-stranger
  call: '0xde6be0ed98d9420e63821642de96c3b44bcc7e24'
  data: '0x34fcd5be000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xa7300adb000000000000000000000000000000000000000000000000000000000000dead'
  says: executeBatch on the account, called by an address that is neither the account nor the EntryPoint, reverts
  for:
  - evidence-2
  - what
  - notes
---
## What happens

This account delegates to unverified account logic at 0x8e9f05fa through EIP-7702, which keeps working. Its user-operation and ERC-1271 checks accept only the account's own key. As real code the account's own key recovers nothing, and it cannot send transactions, so its funds lock.

## Evidence

- The [logic](https://etherscan.io/address/0x8e9f05fa663339c3ea9167af9458ca88208cb8b0#code) accepts a user operation and an ERC-1271 signature only when the recovered address is the account itself.
- Its [execute functions](https://etherscan.io/address/0x8e9f05fa663339c3ea9167af9458ca88208cb8b0#code) run only when called by the account itself or the EntryPoint.
- The [account](https://etherscan.io/address/0xde6be0ed98d9420e63821642de96c3b44bcc7e24) delegates to this logic, has a nonce of 24 and holds 0.000354 ETH.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 delegation to 0x8e9f05fa663339c3ea9167af9458ca88208cb8b0, unverified account logic of 3,181 bytes. Dispatcher: execute 0xb61d27f6, executeBatch 0x34fcd5be, validateUserOp 0x19822f7c, isValidSignature 0x1626ba7e, entryPoint 0xb0d691fe, token-receiver hooks. isValidSignature recovers with an OpenZeppelin-style ECDSA.recover and returns 0x1626ba7e only if the result equals ADDRESS; validateUserOp requires CALLER == EntryPoint 0x4337084d9e255ff0702461cf8895ce9e3b5ff108 and returns 0 only if the recovered address equals ADDRESS; execute and executeBatch require CALLER == ADDRESS or the EntryPoint. The recovery is a STATICCALL to precompile 1 with all remaining gas. Under EIP-8151 a delegated account still recovers; an account holding this logic as real code recovers nothing, so validateUserOp and isValidSignature fail, and EIP-3607 stops it sending.

### Checks

Header facts read at block 26,650,000 by tools/new_finding.py: the account's code is a 23-byte delegation to this logic; value $1 (0.000354 ETH and no priced tokens); nonce 24. The logic's bytecode and selector checks were re-run at the block. The study's delegate scan lists 1 account delegated to this logic at the block; this card is it and has no copies. Ruled out: an ERC-1271 path to another contract (the only STATICCALL is the ecrecover precompile; the recovered address is compared with ADDRESS only); a direct path (execute accepts the account itself or the EntryPoint only; the EntryPoint path needs validateUserOp, which needs the account's own ECDSA signature); a fixed gas amount (the recovery forwards all remaining gas). The code reads and writes no storage, so no pause or window guards the account's own-key path: it is live at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: re-filed on this delegating account from the delegate-logic card (task #3490); scaffolded at block 26,650,000.

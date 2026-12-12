---
id: contract-fe16cf42-signed-shortcut-lost
format: 2
title: Lucky Doge holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; the direct approve call still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  code: bytecode
  code_url: https://etherscan.io/address/0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 66
impact: liveness
action: Tell holders to approve with a direct call before their accounts take real code; permit will not work then.
evidence_level: bytecode
checks:
- id: code-at-block
  code: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  is: contract
  bytes: 8968
  says: the address holds 8,968 bytes of contract code at the block
  for:
  - notes
- id: permit-fn
  selector: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the dispatcher has permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  for:
  - what
- id: approve-fn
  selector: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  fn: approve(address,uint256)
  says: the dispatcher has a direct approve(address,uint256)
  for:
  - evidence-2
  - what
- id: permit-body
  bytecode: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  has: 5b50346101f75760e03660031901126101f757610214611a1a565b9061021d611a30565b604435906064359360843560ff8116810361033957854211610325576102f66102ed6001600160a01b039283851698898952600760205260408920908154916001830190556040519060208201927f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c984528c6040840152878a1660608401528a608084015260a083015260c082015260c081526102bb60e0826119d4565b5190206102c6611c9a565b906040519161190160f01b83526002830152602282015260c43591604260a435922061212f565b909291926121b1565b169480860361030e575061030b93945061208e565b80f35b6325c0072360e11b85526004869052602452604484fd5b63313c898160e11b85526004869052602485fd5b8480fd
  says: 'permit''s whole body: deadline, nonce, digest, ecrecover, signer check, approval'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c984
  says: the permit digest uses the standard ERC-2612 Permit typehash
  for:
  - notes
- id: ecall
  bytecode: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  has: 82805260015afa156111f257
  says: the ecrecover precompile at address 1 gets all gas and its answer is read
  for:
  - evidence-1
  - what
- id: signer-match
  bytecode: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  has: 5b169480860361030e57
  says: the recovered address is compared with the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  has: 5b6325c0072360e11b8552600486905260245260
  says: a mismatch reverts ERC2612InvalidSigner
  for:
  - evidence-1
- id: approve-body
  bytecode: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  has: 610ac76117d0611a1a565b602435903361208e56
  says: approve passes the caller as the allowance owner
  for:
  - evidence-2
  - what
- id: approve-store
  bytecode: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  has: 60207f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b92591835f526001825260405f20855f5282528060405f205560
  says: the allowance write at slot 1 and the Approval event
  for:
  - evidence-2
- id: permit-ok
  call: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  data: '0xd505accf000000000000000000000000397e18b8ec47ebe800c3cf8079901ad42ea91ff9000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cb91749d6510becb499e725ce159fec7a2add712dd0648cd9ccbb17268f56966712fc88fba05aba92bacd7d6db8f99740bd95d593f72cea0e07b220cd78e9032e'
  is: 0x
  says: a valid permit executes at the block for a plain account
  for:
  - evidence-3
  - what
- id: permit-other-owner
  call: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001cb91749d6510becb499e725ce159fec7a2add712dd0648cd9ccbb17268f56966712fc88fba05aba92bacd7d6db8f99740bd95d593f72cea0e07b220cd78e9032e'
  reverts_with: '0x4b800e46'
  says: the same signature with another owner reverts ERC2612InvalidSigner
  for:
  - notes
- id: approve-call
  call: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x397e18b8ec47ebe800c3cf8079901ad42ea91ff9'
  is: true
  says: a plain account's approve call returns true
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-pause
  selector: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - evidence-3
  - what
- id: supply
  call: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token's total supply at the block
  for:
  - what
- id: pool-balance
  call: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdEF7413Ca2fa87a0d7bF9D77433f1fD9B522F057'
  is: 976834482195390163087369786
  says: the token's pool holds most of the supply
  for:
  - notes
- id: creator-balance
  call: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc630Bed2F77e911d2e294F1e4ACC74d1e4285Dd8'
  is: 974941454346946552759903
  says: the creator holds a share of the supply
  for:
  - notes
- id: domain
  call: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x3e2a30f13e6d6499d1204f2b2113910068834e5eebc8cb80e39f07a451abbe75'
  says: the permit domain separator on chain
  for:
  - notes
- id: name
  call: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  fn: name()(string)
  is: Lucky Doge
  says: the token's name is Lucky Doge
  for:
  - what
- id: position
  call: '0xc36442b4a4522e871399cd717abdd847ab11fe88'
  fn: ownerOf(uint256)(address)
  args:
  - 1378726
  is: '0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe'
  says: the contract owns Uniswap V3 position 1378726
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe16cf42, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Lucky Doge (LDOGE) 0xfe16cf42, unverified code read at the block: the ERC-2612 permit recovers
    the signer with ecrecover (all gas) and reverts unless the recovered address is the holder named in the call,
    with no ERC-1271 path; a real signed permit executes at the block and the same signature under another owner
    reverts, and a direct approve stays open. The address is not a proxy and holds no ETH or LDOGE of its own. PQ-19
    migration notice, INFORMATIONAL rather than the study''s LOW: a holder whose account takes real code loses only
    the signed way and keeps approve. The refuter re-ran the permit and approve reads and also ran the permit path
    in a local EVM with the precompile returning empty output, which reverts, so the card''s conclusion holds; it
    noted only that evidence-1 names the owner-mismatch selector and that the action''s ''before'' is unnecessary,
    neither of which changes a claim. The code is unverified, so the card is a candidate at bytecode evidence. Card
    checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and reverts for another holder, a real signed permit executes at the block, and approve stays open with no ERC-1271 path."
  claims: "b83bc494406955172cb8292832676c91a95510c91902cb7d054c05900fab0cf0"
related: []
---

## What happens

Lucky Doge is an ERC-20 token: a holder approves a spender by signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Permit is live at the block, with no pause, and the token has a 1 billion supply.

## Evidence

- The [code](https://etherscan.io/address/0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe#code) recovers the permit signer with ecrecover and reverts ERC2612InvalidSigner unless it is the holder named in the call; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xfe16cf42b0721f6e98ecefea61c71a294f7b0abe#code) sets the caller's own allowance with no signature: a plain account's approve call returns true at the block.
- Under [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) the recovery returns nothing for an account with real code; a valid permit executes at the block today.

## Reviewer notes

### Mechanism

Unverified code, 8,968 bytes, read from the runtime bytecode at the block. The dispatcher sends permit (0xd505accf) to 0x1fa and approve (0x095ea7b3) to 0x17b4. permit checks the deadline (revert 0x62791302), increments nonces[owner] at slot 7, builds the standard EIP-712 Permit digest (typehash 0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9, domain name "Lucky Doge", version "1", chain 1, separator 0x3e2a30f13e6d6499d1204f2b2113910068834e5eebc8cb80e39f07a451abbe75), calls the ecrecover precompile at address 1 with all gas, and reverts ERC2612InvalidSigner (0x4b800e46) unless the recovered address is the owner named in the call; then it calls _approve(owner, spender, value). approve calls _approve(msg.sender, spender, value). _approve writes allowance[owner][spender] at slot 1 and emits Approval. The code has no ERC-1271 selector, no paused() function, and no other external call on this path. The address is not a proxy: no DELEGATECALL, and the EIP-1967 implementation and admin slots are zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the runtime code, and permit calls the ecrecover precompile directly.
- Ruled out: a fixed gas amount: the ecrecover STATICCALL forwards all gas, so nothing fails with nobody migrating; the dossier lists no replay of this code, so none is cited.
- Ruled out: a pause, cap, window or stored key that stops the signed path: permit reads only the holder's nonce, the code has no paused() function, and a valid permit executes at the block.
- Ruled out: a second signed function: the ecrecover precompile is called once in the runtime code, inside the helper permit uses; the other external calls are token reads, the position manager and the jackpot contract.
- Ruled out: another address running this code: the row counts one copy, so this card's reads are this address's own.
- Ruled out: what the contract holds: it owns Uniswap V3 position 1378726 and holds no ETH or LDOGE of its own; the card's $0 is the tool's ETH and priced-token read.
- Ruled out: the row's earlier LOW rating: a signed path lost only by a holder that migrates is a migration notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

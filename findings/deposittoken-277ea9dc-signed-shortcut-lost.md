---
id: deposittoken-277ea9dc-signed-shortcut-lost
format: 2
title: agDAI permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a holder moves its account to real code; then only the gasless permit path fails
  for that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x277ea9dce3abb2377142036a6ed81070dca4f204'
  name: DepositToken
  project: augmented-finance
  label: Augmented Deposit DAI (agDAI)
  code: verified
  code_url: https://etherscan.io/address/0x08e820fb5ba163a4174ed401b6b7f1fe29987242#code
  proxy_of: '0x08e820fb5ba163a4174ed401b6b7f1fe29987242'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9f60c2b23ff29610318cbc9386c22def81d773db'
value:
  usd: 1
  basis: held
  whose: users
activity: {}
impact: liveness
action: Use approve from the account once it takes real code; permit stops for it, and an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: permit-recovers
  source: '0x08e820fb5ba163a4174ed401b6b7f1fe29987242'
  file: contracts/tools/tokens/ERC20PermitBase.sol
  line: 72
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit recovers the signature with the built-in ecrecover and requires the recovered address to equal the
    holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x08e820fb5ba163a4174ed401b6b7f1fe29987242'
  file: contracts/tools/tokens/ERC20AllowanceBase.sol
  lines:
  - 13
  - 16
  has: _approve(msg.sender, spender, amount);
  says: approve writes the allowance of its caller, with no signature; the same act stays open as a direct call
  for:
  - action
  - evidence-2
  - what
- id: burn-pays
  source: '0x08e820fb5ba163a4174ed401b6b7f1fe29987242'
  file: contracts/protocol/tokenization/base/DepositTokenBase.sol
  line: 125
  has: IERC20(_underlyingAsset).safeTransfer(receiverOfUnderlying, amount);
  says: a burn pays the underlying asset out to the withdrawal's receiver, so the token is the pool's deposit receipt
  for:
  - what
- id: domain
  call: '0x277ea9dce3abb2377142036a6ed81070dca4f204'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0xea405bb5a71e5096c356db15a1d2e2a2f190ba4ce796feb6c586b4f8bfc5a42a'
  says: the permit domain separator is set, so the signed path is initialized
  for:
  - what
- id: permit-runs
  call: '0x277ea9dce3abb2377142036a6ed81070dca4f204'
  data: '0xd505accf0000000000000000000000009e5bd6a4cc8a5ee8ee57d439aa5febead816964f000000000000000000000000824eb5a64024f7204c01cd2bcc31561a5182a8290000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c99112d0c2f64aaac3739ea983cdc33614dbf648a5c393ee848005462ae7cd3c45a3c1e9975bc6ea9c188d912ee0beea1a933600a18b0b12a8b2cef8eef3c67f1'
  is: ''
  says: a simulated permit signed by a fresh key passes at the block, so the signed path is open
  for:
  - what
- id: supply
  call: '0x277ea9dce3abb2377142036a6ed81070dca4f204'
  fn: totalSupply()(uint256)
  is: '37347881494904897090908'
  says: the token has 37,347.88 agDAI in supply at the block
  for:
  - evidence-3
  - what
- id: treasury-balance
  call: '0x277ea9dce3abb2377142036a6ed81070dca4f204'
  fn: balanceOf(address)(uint256)
  args:
  - '0x824eb5a64024F7204c01cD2BcC31561A5182A829'
  is: '5114364116608816853388'
  says: the treasury holds 5,114.36 of the agDAI supply
  for:
  - evidence-3
- id: dai-held
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x277ea9dce3abb2377142036a6ed81070dca4f204'
  is: '1160910763070436974'
  says: the token itself holds 1.16 DAI against the outstanding agDAI
  for:
  - evidence-3
  - what
  - whose
- id: dai-in
  logs: '0x6b175474e89094c44da98b954eedeac495271d0f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - null
  - '0x000000000000000000000000277ea9dce3abb2377142036a6ed81070dca4f204'
  from: 26319638
  to: 26319714
  count: 3
  has: '39508fa80c55cd6b586f792f760ad706fed1e901'
  says: the token's DAI arrived as three transfers from user accounts, 49.89 in all, 45.72 of it from holder
    0x3950…8fa8
  for:
  - whose
- id: dai-out
  logs: '0x6b175474e89094c44da98b954eedeac495271d0f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000277ea9dce3abb2377142036a6ed81070dca4f204'
  - null
  from: 26319831
  to: 26319831
  count: 1
  has: '31ce87fa87ef4f6aa25c4b77af93ec3a12d9360a'
  says: 48.73 of those deposits was swept out to the delegated account 0x31ce…87fa, leaving the 1.16 residue
  for:
  - whose
- id: pool-address
  call: '0x277ea9dce3abb2377142036a6ed81070dca4f204'
  fn: POOL()(address)
  is: '0x9276635Ec39C72866f3cF70298eFe501EB5dcDf1'
  says: the token's pool is the lending pool at 0x9276635e…cdDf1
  for:
  - what
- id: token-name
  call: '0x277ea9dce3abb2377142036a6ed81070dca4f204'
  fn: name()(string)
  is: Augmented Deposit DAI
  says: the chain names the token Augmented Deposit DAI
  for:
  - project
- id: token-symbol
  call: '0x277ea9dce3abb2377142036a6ed81070dca4f204'
  fn: symbol()(string)
  is: agDAI
  says: the chain names the token's symbol agDAI
  for:
  - project
  - what
- id: team
  ref: https://github.com/augmented-finance/augmented-finance-protocol/blob/99c01659a78ca5ed2fb6245e5ade541ed68b4cc8/README.md#L36
  says: the team's repository calls agTokens Augmented Finance's interest-bearing tokens
  for:
  - project
- id: no-erc1271
  bytecode: '0x08e820fb5ba163a4174ed401b6b7f1fe29987242'
  has: '0x1626ba7e'
  absent: true
  says: the running code has no final ERC-1271 selector, so no signature is asked another way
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
- who: r-0x277ea9dc, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: agDAI deposit-token proxy 0x277ea9dc of Augmented Finance pool 0x9276635e (PQ-19, INFORMATIONAL):
    a verified DepositToken receipt for DAI (37,348 agDAI outstanding, 1.16 DAI held) whose gasless permit recovers
    an ECDSA signature and requires it to equal the named holder, with the direct approve call unsigned beside it;
    under EIP-8151 a holder whose account takes real code loses permit only, and approve still works. The author
    even ran a simulated permit to show the path executes. Refuter agreed, no corrections. Settled re-rated from
    LOW to INFORMATIONAL: a migration notice - the break needs the holder''s own move of its account to code, and
    the direct path stays open.'
- who: "reader-52"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: ecrecover matched to the named holder, no ERC-1271, unsigned approve beside it, and a simulated fresh-key permit passed."
  claims: "366aabf2db923c3ccb0fd9390c361355b4ee58e76cd9d2543ffd32e630adeff0"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: ecrecover matched to the named holder, no ERC-1271, unsigned approve beside it, and a simulated fresh-key permit passed."
  claims: "e83e8bc100feac9878478117ab4025db649294999ca7e5a67d3484b48341b97e"
related: []
---

## What happens

agDAI is a lending pool's deposit receipt; 37,348 agDAI are outstanding, 1.16 DAI held against them. A holder grants an allowance gaslessly through permit, which recovers an ECDSA signature, or calls approve directly. If a holder's account takes real code, permit fails for it; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x08e820fb5ba163a4174ed401b6b7f1fe29987242#code) requires the recovered signature address to equal the holder named in the call.
- [approve](https://etherscan.io/address/0x08e820fb5ba163a4174ed401b6b7f1fe29987242#code) sets the allowance of its caller, with no signature.
- The [token](https://etherscan.io/address/0x277ea9dce3abb2377142036a6ed81070dca4f204) has 37,348 agDAI outstanding, 5,114 of it at the treasury, and holds 1.16 DAI.

## Reviewer notes

### Mechanism

permit(address,address,uint256,uint256,uint8,bytes32,bytes32) on the DepositToken implementation behind this proxy builds the EIP-712 digest from the stored DOMAIN_SEPARATOR, set at initialization from the chain id and this address, and from the holder's nonce, recovers the signer with the built-in ecrecover, and requires the recovered address to equal the owner argument (ERC20PermitBase.sol, line 72); it then writes the allowance through _approve. The token's source contains no other ecrecover and no ERC-1271 branch, so the only signature it asks is the holder's own key. approve, increaseAllowance and decreaseAllowance (ERC20AllowanceBase.sol, line 13) write the allowance of msg.sender with no signature, so the same act stays open to a holder whose account can send transactions itself. Permit has no pause guard: its body checks only the owner, the deadline, the nonce and the signature. A permit simulated at the block with a fresh key's signature passes, so the signed path is open today. Under EIP-8151 the built-in recovery keeps running (no gas constant in the call) and an account holding an EIP-7702 delegation keeps recovering; only an account that takes real code loses permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: permit asks only the built-in ecrecover (line 72), and the final ERC-1271 selector is absent from the running code.
- Ruled out: A fixed-gas recovery, which would fail for every caller under the change: the recovery is the built-in ecrecover with no gas constant, and a permit simulated at the block with a fresh key's signature passes.
- Ruled out: The signed path closed: no pause guard sits on permit, and the simulated permit passes at the block.
- Ruled out: This row describing an unused implementation: the address is the proxy depositors hold agDAI through, with 37,347.88 agDAI in supply at the block.
- Ruled out: A signature another party holds and the token checks later (which would make this a rated finding): permit's signature is consumed in the same call that reads it.
- Whose: the 1.16 DAI is the residue of 49.89 deposited by two user accounts, from which 48.73 was swept out to a delegated account; it is users' dust, not operator funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

---
id: yvaultv4assetproxy-137b4f53-signed-shortcut-lost
format: 2
title: Element's yvCurve-3Crypto holders lose permit on moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  name: YVaultV4AssetProxy
  code: verified
  code_url: https://etherscan.io/address/0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1#code
  copies: 7
  family: ac845054c8ac1023dd9e02c90287eafd
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: code
  code: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  is: contract
  bytes: 8726
  says: the address runs 8,726 bytes of contract code
  for:
  - notes
- id: no-proxy
  storage: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
- id: permit-fn
  selector: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the EIP-2612 permit function
  for:
  - what
- id: approve-fn
  selector: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  file: contracts/libraries/ERC20Permit.sol
  line: 187
  has: function permit(
  says: permit is defined in the verified source
  for:
  - evidence-1
  - what
- id: recover
  source: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  file: contracts/libraries/ERC20Permit.sol
  line: 216
  has: 'require(owner == ecrecover(digest, v, r, s), "ERC20: invalid-permit");'
  says: permit recovers the signer with ECDSA and requires it to equal the named holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  file: contracts/libraries/ERC20Permit.sol
  line: 162
  has: function approve(address account, uint256 amount)
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: author
  source: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  file: contracts/YVaultV4AssetProxy.sol
  line: 10
  has: '@author Element Finance'
  says: the verified source names Element Finance as the author
  for:
  - what
- id: yearn
  source: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  file: contracts/YVaultV4AssetProxy.sol
  line: 14
  has: '@param vault_ The yearn v2 vault'
  says: the verified source names the wrapped vault a yearn v2 vault
  for:
  - what
- id: name
  call: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  fn: name()(string)
  is: element yvCurve-3Crypto
  says: the token's name is element yvCurve-3Crypto
  for:
  - what
- id: symbol
  call: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  fn: symbol()(string)
  is: yvCurve-3Crypto
  says: the token's symbol is yvCurve-3Crypto
  for:
  - what
- id: vault
  call: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  fn: vault()(address)
  is: '0xE537B5cc158EB71037D4125BDD7538421981E6AA'
  says: the token wraps the vault at 0xE537…E6AA
  for:
  - what
- id: vault-symbol
  call: '0xe537b5cc158eb71037d4125bdd7538421981e6aa'
  fn: symbol()(string)
  is: yvCurve-3Crypto
  says: the wrapped vault calls itself yvCurve-3Crypto
  for:
  - what
- id: underlying
  call: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  fn: token()(address)
  is: '0xc4AD29ba4B3c580e6D59105FFf484999997675Ff'
  says: the underlying token is 0xc4AD…5Ff
  for:
  - what
- id: underlying-symbol
  call: '0xc4ad29ba4b3c580e6d59105fff484999997675ff'
  fn: symbol()(string)
  is: crv3crypto
  says: the underlying token is the crv3crypto LP token
  for:
  - what
- id: no-shares
  call: '0xe537b5cc158eb71037d4125bdd7538421981e6aa'
  fn: balanceOf(address)(uint256)
  args:
  - '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  is: 0
  says: the token holds no vault shares at the block
  for:
  - evidence-3
  - what
- id: no-underlying
  call: '0xc4ad29ba4b3c580e6d59105fff484999997675ff'
  fn: balanceOf(address)(uint256)
  args:
  - '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  is: 0
  says: the token holds none of its underlying at the block
  for:
  - evidence-3
  - what
- id: no-reserve
  call: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  fn: reserveSupply()(uint256)
  is: 0
  says: no reserve deposits are outstanding
  for:
  - evidence-3
  - what
- id: permit-refuses
  call: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 0
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20: invalid-permit'
  says: the deployed permit refuses a wrong signature at the recovery check
  for:
  - what
- id: approve-call
  call: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x3333333333333333333333333333333333333333'
  is: true
  says: a direct approve call from any account succeeds
  for:
  - action
  - evidence-2
  - what
- id: no-total-supply
  selector: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  fn: totalSupply()
  absent: true
  says: the code has no totalSupply function
  for:
  - notes
- id: no-transfer
  logs: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: no Transfer event came from the token in the 2,000 blocks to the block
  for:
  - evidence-3
- id: no-approval
  logs: '0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 26437000
  to: 26438999
  count: 0
  says: no Approval event came from the token in the 2,000 blocks to the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-137b4f53, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: YVaultV4AssetProxy, an Element wrapped-position token for Yearn''s yvCurve-3Crypto vault, verified
    source: permit''s ecrecover require is at ERC20Permit.sol:216 and the direct approve at :162 and :169 works,
    so a holder whose account takes real code loses only the signed approval; no ERC-1271, no proxy, no admin. Dormant:
    0 ETH, 0 vault shares, 0 underlying and 0 reserve at the block, and no Transfer or Approval in the 1.45M blocks
    after its 2021-08-12 deployment; the card''s 0 calls in 90 days is this address''s own read while the study
    row''s 298 is the family''s count across seven different tokens, so the two do not contradict. The token has
    no totalSupply, so the card claims no holder count, and anyone can deposit and mint into it. The refuter agreed
    and noted that its check at block 24,000,000 shows the longer dormancy, so the 2,000-block window alone is not
    proof it never had users. INFORMATIONAL, liveness.'
- who: "reader-62"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ecrecover result to equal the named holder at ERC20Permit.sol:216, the direct approve works, and no ERC-1271 selector exists; the token holds nothing at the block."
  claims: "cbae0c01ca1a4806837eac17a5e8af5a399d577d6293830347c5eaaa8a93d6ac"
related: []
---

## What happens

This is Element's wrapped token for Yearn's yvCurve-3Crypto vault. A holder approves a spender with an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. It holds no vault shares or underlying at the block.

## Evidence

- [permit](https://etherscan.io/address/0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1#code) recovers the signer with ECDSA and requires it to equal the named holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1#code) sets the caller's own allowance without a signature.
- The [token](https://etherscan.io/address/0x137b4f536391bb59da47a6ec739fb7ce2c9ee3e1#code) holds no vault shares, no underlying and no reserve at the block, and no Transfer or Approval event came from it in the 2,000 blocks to the block.

## Reviewer notes

### Mechanism

permit (contracts/libraries/ERC20Permit.sol, lines 187-234) builds the EIP-712 digest from DOMAIN_SEPARATOR, the named owner, spender, value, nonces[owner] and deadline, and on line 216 requires owner == ecrecover(digest, v, r, s); it then checks the deadline, the low-s bound, increments nonces[owner] and sets allowance[owner][spender]. approve (lines 162-173) sets allowance[msg.sender][account] directly. The guards on the permit path are the zero-owner check, the recovery, the deadline and the s bound, all read from the call's own arguments: no stored flag, cap, pause or admin can shut it, and this address is not a proxy. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 ecrecover returns no address for an account with real code, so such a holder's signature is refused, while an account holding an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code, and permit has no branch on the holder's code.
- Ruled out: another signed function left out of this card: permit is the only function in the verified source that recovers a signature; transferFrom spends an allowance set by approve or permit, not a signature.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is zero, so the state read here is this address's own.
- Ruled out: a holder that keeps an EIP-7702 delegation: EIP-8151 still recovers a delegated account, so only real code loses permit.
- Ruled out: a closed path: permit is external and its guards come from the call's arguments alone, so anyone can still present a holder's signature; a deposit mints tokens and makes a holder.
- Ruled out: a supply figure: the code has no totalSupply function (its selector is absent), so this card states none and does not claim how many tokens exist.
- Ruled out: an event in the 2,000 blocks to the block: none came from this address (no Transfer, no Approval), so the token is dormant now even though its path is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

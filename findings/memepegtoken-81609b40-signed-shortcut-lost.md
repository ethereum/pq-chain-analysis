---
id: memepegtoken-81609b40-signed-shortcut-lost
format: 2
title: MemepegToken permit refuses holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A live token whose holders lose the signed permit path when their accounts take real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81609b4064a2f00a4fa315c24531b728c2502886'
  name: MemepegToken
  code: verified
  code_url: https://etherscan.io/address/0x81609b4064a2f00a4fa315c24531b728c2502886#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve, not permit, once a holder's account takes real code; the direct call keeps working.
evidence_level: source
checks:
- id: pool
  call: '0x81609b4064a2f00a4fa315c24531b728c2502886'
  fn: pool()(address)
  is: '0x000000000004444c5dc75cb358380d2e3de08a90'
  says: 'the pool is the Uniswap V4 PoolManager: the token is started at this address'
  for:
  - evidence-3
  - justification
  - what
- id: started
  call: '0x81609b4064a2f00a4fa315c24531b728c2502886'
  fn: isStarted()(bool)
  is: true
  says: the token reports itself started at the block
  for:
  - evidence-3
  - what
- id: permit-fn
  selector: '0x81609b4064a2f00a4fa315c24531b728c2502886'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code carries the signed permit function
  for:
  - what
- id: approve-fn
  selector: '0x81609b4064a2f00a4fa315c24531b728c2502886'
  fn: approve(address,uint256)
  says: the code carries a direct approve
  for:
  - evidence-2
  - what
- id: owner-renounced
  call: '0x81609b4064a2f00a4fa315c24531b728c2502886'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token's ownership is renounced at the block
  for:
  - evidence-3
- id: supply
  call: '0x81609b4064a2f00a4fa315c24531b728c2502886'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: the supply is the initial 10,000 whole tokens
  for:
  - evidence-3
- id: deployer-balance
  call: '0x81609b4064a2f00a4fa315c24531b728c2502886'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb82799849ac4a9ce4effa6213642275ea20e7d4b'
  is: '6988654943370498198638'
  says: the deployer holds 6,988.654943370498198638 of the 10,000 whole tokens, so 3,011.345056629501801362 sit
    on other accounts
  for:
  - evidence-3
- id: deployer-code
  code: '0xb82799849ac4a9ce4effa6213642275ea20e7d4b'
  is: delegation
  says: the largest holder's account carries an EIP-7702 delegation, which still recovers under the change
  for:
  - notes
- id: deployer-live
  nonce: '0xb82799849ac4a9ce4effa6213642275ea20e7d4b'
  is: 26
  says: 'the largest holder is a live key: 26 transactions by the block'
  for:
  - justification
- id: permit-gas
  source: '0x81609b4064a2f00a4fa315c24531b728c2502886'
  file: solady/src/tokens/ERC20.sol
  line: 448
  has: staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit forwards all gas to the precompile, so no fixed gas amount is involved
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x81609b4064a2f00a4fa315c24531b728c2502886'
  file: solady/src/tokens/ERC20.sol
  line: 454
  has: eq(mload(returndatasize()), owner)
  says: permit compares the recovered address with the holder named in the call and reverts when it differs
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x81609b4064a2f00a4fa315c24531b728c2502886'
  has: 1626ba7e
  absent: true
  says: the code holds no final isValidSignature (ERC-1271) selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x81609b4064a2f00a4fa315c24531b728c2502886'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: approve-body
  source: '0x81609b4064a2f00a4fa315c24531b728c2502886'
  file: solady/src/tokens/ERC20.sol
  lines:
  - 199
  - 203
  has: mstore(0x00, caller())
  says: 'approve stores the allowance against the caller: a direct call, no signature'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-bytes
  bytecode: '0x81609b4064a2f00a4fa315c24531b728c2502886'
  has: 60208060805f60015afa93853d510361065c57
  says: 'the deployed code carries the compiled permit recovery: a static call to the precompile that forwards all
    gas'
  for:
  - notes
- id: spec-7702
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the pinned specification: ecrecover returns the address only when the recovered account''s code is empty
    or a 7702 delegation'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-81609b40, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-139, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Live MemepegToken copy: solady permit forwards all gas to the precompile and compares only the call-named
    holder, beside a direct approve; the token is started (pool = Uniswap V4 PoolManager), ownership renounced,
    and 3,011.35 of 10,000 tokens sit outside the deployer, whose own account already runs a live 7702 delegation.
    All 16 checks read at this address, not inherited from the filed dormant-original card, which the notes name
    as related. PQ-19 migration notice, INFORMATIONAL, confirmed, no open questions. Refuter agreed (19 checks re-run).'
- who: "reader-139"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card is clear, complete and factually correct."
  claims: "9f6990a5d4ecde373239821342378ec72a1e319738a53227ecab1a4d3f601b5a"
related: [memepegtoken-ca2377ce-signed-shortcut-lost]
---

## What happens

This started token's holders approve spenders by signed permit or direct approve call. permit recovers a signer with ecrecover and compares it only with the holder named in the call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still recovers.

## Evidence

- [permit](https://etherscan.io/address/0x81609b4064a2f00a4fa315c24531b728c2502886#code) recovers a signer with ecrecover, forwards all gas to the precompile, and holds no ERC-1271 fallback.
- [approve](https://etherscan.io/address/0x81609b4064a2f00a4fa315c24531b728c2502886#code) stores the allowance against the caller, so the same act stays open by a direct call.
- [The pool is set](https://etherscan.io/token/0x81609b4064a2f00a4fa315c24531b728c2502886) and ownership is renounced: 3,011.35 of the 10,000 tokens sit outside the deployer's account.

## Reviewer notes

### Mechanism

MemepegToken is solady's ERC20 with EIP-2612 permit, on top of a Memepeg collectible layer that mints, moves and burns on token transfers. permit (solady/src/tokens/ERC20.sol 389-473) rebuilds the EIP-712 digest, staticcalls the ecrecover precompile with all remaining gas (line 448), and compares the recovered address only with the owner argument, the holder named in the call, reverting InvalidPermit when it differs (line 454). The code holds no ERC-1271 branch, so a holder whose account carries real code gets empty output under EIP-8151 and cannot permit; an EIP-7702 delegation indicator still recovers. approve (lines 186-210) stores the allowance against the caller with no signature, so the act stays open. permit is the only ecrecover use in the verified source. State at block 26,438,999: pool() reads the Uniswap V4 PoolManager (0x000000000004444c5dc75cB358380D2e3dE08A90) and isStarted() is true, so the token is live; ownership is renounced; of the 10,000 whole tokens, 6,988.654943370498198638 sit with 0xb82799849ac4a9ce4effa6213642275ea20e7d4b, a live key (26 transactions) whose account already carries an EIP-7702 delegation to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b, and 3,011.345056629501801362 sit on other accounts. This address runs the same code as the retired first deployment 0xca2377ce3d218fee1bfbf4cc1ac0c01013b46089 (same permit lines); that dormant copy is a filed card of its own, and every check here is read at this address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed-gas recovery: permit forwards all gas to the precompile (permit-gas), so the recovery's new price alone cannot break it
- Ruled out: an ERC-1271 fallback for a holder with code: neither the final nor the legacy isValidSignature selector is in the code (no-1271, no-1271-legacy)
- Ruled out: a wrong-holder recovery: permit compares the recovery only with the holder named in the call and reverts otherwise (permit-owner)
- Ruled out: a second signed path: the only ecrecover use in the verified source is permit; the collectible functions take no signature
- Ruled out: a fix path that changes this: ownership is renounced (owner-renounced) and the tool read no proxy, clone or upgrade path
- Ruled out: this being the dormant copy: the pool is set and the token reports itself started here (pool, started); the dormant first deployment is a different address, filed on its own card

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

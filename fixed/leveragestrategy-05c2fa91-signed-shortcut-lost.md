---
id: leveragestrategy-05c2fa91-signed-shortcut-lost
format: 2
title: Strategy share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for a holder whose account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05c2fa911e6118c3fdd3aeaa0923a84e6e05726b'
  name: LeverageStrategy
  code: verified
  code_url: https://etherscan.io/address/0x3a771a79114644f6df20b674583d84948ebf5674#code
  proxy_of: '0x3a771a79114644f6df20b674583d84948ebf5674'
  copies: 2
  family: c0db1d805ea140371fc484b8082f7d07
  upgradeable: 'yes'
  admin: '0x91cd350646fdcf6295353c9ad811d14aef21314d'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Approve spenders of strategy shares with a direct approve call instead of permit once a holder's account
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3a771a79114644f6df20b674583d84948ebf5674'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3a771a79114644f6df20b674583d84948ebf5674'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3a771a79114644f6df20b674583d84948ebf5674'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: a holder can set an allowance by a direct approve call
  for:
  - action
  - justification
  - what
- id: sel-permit
  selector: '0x3a771a79114644f6df20b674583d84948ebf5674'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running implementation has the permit function
  for:
  - what
- id: name
  call: '0x05c2fa911e6118c3fdd3aeaa0923a84e6e05726b'
  fn: name()(string)
  is: ETH/USDT Leverage
  says: the share token is named ETH/USDT Leverage
  for:
  - what
- id: supply
  call: '0x05c2fa911e6118c3fdd3aeaa0923a84e6e05726b'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: approve-tx
  tx: '0x8334a0ae993d5760394f670a30e64f77a549b9edae19c1c65b2f6c7878548274'
  to: '0x05c2fa911e6118c3fdd3aeaa0923a84e6e05726b'
  ok: true
  says: a share holder called approve on the strategy directly and it succeeded
  for:
  - action
  - evidence-2
  - justification
- id: burn-tx
  tx: '0xe44b07fc460e0c432d3d151649c7caab042a6025cba14858a3825e252ed5bba4'
  to: '0x4c833f845c1678bb77b4a0595da634a8cd9e0a28'
  ok: true
  says: on 2026-09-02 the owner's shares moved to 0x4c83..., then to the router 0xb614..., which burned them
  for:
  - what
- id: last-logs
  logs: '0x05c2fa911e6118c3fdd3aeaa0923a84e6e05726b'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25890878
  to: 25890878
  count: 3
  says: the share transfers of 2026-09-02 go from the owner to 0x4c83..., to the router 0xb614..., and to the zero
    address
  for:
  - what
- id: owner
  call: '0x05c2fa911e6118c3fdd3aeaa0923a84e6e05726b'
  fn: owner()(address)
  is: '0x91CD350646fDcF6295353C9Ad811D14AeF21314D'
  says: the strategy's owner, who can upgrade it, is 0x91cd..., the last share holder
  for:
  - whose
- id: supply-before
  call: '0x05c2fa911e6118c3fdd3aeaa0923a84e6e05726b'
  fn: totalSupply()(uint256)
  is: '2128599658984'
  at: 25890877
  says: the share supply just before the last withdrawal
  for:
  - whose
- id: owner-held
  call: '0x05c2fa911e6118c3fdd3aeaa0923a84e6e05726b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x91cd350646fdcf6295353c9ad811d14aef21314d'
  is: '2128599658984'
  at: 25890877
  says: the owner held every share just before the last withdrawal, so the money was the operator's own
  for:
  - whose
- id: share-logs
  logs: '0x05c2fa911e6118c3fdd3aeaa0923a84e6e05726b'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25888879
  to: 25890878
  count: 3
  has: 91cd350646fdcf6295353c9ad811d14aef21314d
  says: in the 2,000 blocks to the last use, the share transfers start from the owner 0x91cd...
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05c2fa91, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: no check backs it; the only holder shown (0x91cd…) is the strategy''s owner and proxy
    admin, so whose should be operator, backed by an owner() check and the share logs; burn-tx check says 0x4c83…
    is the router, but router() is 0xb614…; 0x4c83… passed the shares on to the router, which burned them (the card
    was edited after this answer)'
- who: reader-93, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LeverageStrategy shares: permit (Solady ERC20) accepts only the holder''s ECDSA signature, no
    ERC-1271; approve stays open. Dormant (supply 0). Migration notice: INFORMATIONAL (PQ-19), from LOW. Refuter''s
    objections resolved: whose is operator (the owner held every share), and the burn path now names router 0xb614.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; Solady permit accepts only ECDSA and approve stays open; whose operator backed by owner and share checks."
  claims: "aa92feee668672f0bda85734bede81497717c413f9cfde4708814122dab5c174"
related: []
---

## What happens

This ETH/USDT leverage strategy issues shares whose permit accepts only the holder's ECDSA signature. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation still works. The path is dormant: no shares exist at the block; last used in September 2026.

## Evidence

- [permit](https://etherscan.io/address/0x3a771a79114644f6df20b674583d84948ebf5674#code) recovers the signer with ecrecover and reverts unless it equals the owner; there is no ERC-1271 branch.
- The [last share holder](https://etherscan.io/tx/0x8334a0ae993d5760394f670a30e64f77a549b9edae19c1c65b2f6c7878548274) approved a spender by a direct approve call.

## Reviewer notes

### Mechanism

The proxy runs LeverageStrategy, which inherits Solady's ERC20. permit (ERC20.sol lines 389-467) builds the EIP-712 digest, calls the ecrecover precompile with all gas (line 448) and reverts with InvalidPermit unless the returned address equals owner (line 454). Nothing asks the owner through ERC-1271. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for it; approve (line 186) by a direct call is unaffected. Shares are minted only to the router (LeverageStrategy.sol lines 132, 166, 188) through onlyRouter deposit. At the block totalSupply is 0. On 2026-09-02 the owner EOA approved 0x4c83... by a direct approve, and its shares, the whole supply, went to 0x4c83..., then to the router 0xb614..., which burned them. The owner can upgrade the implementation (UUPS, _authorizeUpgrade onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20.sol lines 448-457).
- Ruled out: a fixed gas amount: the recovery forwards gas() (line 448), so nothing breaks with nobody migrating.
- Ruled out: a closed path: shares can be minted again through the router's deposit, and the owner key is live (nonce 69), so the path is dormant, not closed.
- Ruled out: the router as a permit signer: it is a contract (an ERC-1967 proxy) and cannot sign today, so the change takes nothing from it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

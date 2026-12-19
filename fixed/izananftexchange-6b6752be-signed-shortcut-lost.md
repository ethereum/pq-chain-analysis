---
id: izananftexchange-6b6752be-signed-shortcut-lost
format: 2
title: Makers whose accounts take real code lose signed orders on this NFT exchange
status: confirmed
severity: INFORMATIONAL
justification: A maker loses signed orders only by moving its own account to real code; approving on chain still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  name: IzanaNFTExchange
  code: verified
  code_url: https://etherscan.io/address/0x6b6752be703d74abdc338d897946a0ebf7338973#code
  copies: 2
  family: d813816208ccc555ad77c5e712a43ab6
  upgradeable: 'no'
  admin: '0x6cd043e0a8cc26fb52a3cb73357826af3a9cc0fc'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell makers whose accounts take real code to approve orders on chain with approveOrder_ or send the match
  themselves.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  file: contracts/exchange/ExchangeMain.sol
  line: 340
  has: if (ecrecover(hash, sig.v, sig.r, sig.s) == order.maker) {
  says: validateOrder accepts an order whose ECDSA signer is its maker
  for:
  - evidence-1
  - justification
  - what
- id: approved
  source: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  file: contracts/exchange/ExchangeMain.sol
  line: 335
  has: if (approvedOrders[hash]) {
  says: validateOrder accepts an order approved on chain before trying ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  source: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  file: contracts/exchange/Exchange.sol
  line: 210
  has: function approveOrder_(
  says: approveOrder_ is a public function that approves an order
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sender
  source: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  file: contracts/exchange/ExchangeMain.sol
  line: 358
  has: require(msg.sender == order.maker);
  says: 'approveOrder takes no signature: the maker sends it'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-set
  source: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  file: contracts/exchange/ExchangeMain.sol
  line: 369
  has: approvedOrders[hash] = true;
  says: approveOrder marks the order approved
  for:
  - action
- id: direct-match
  source: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  file: contracts/exchange/Exchange.sol
  line: 499
  has: function atomicMatch_(
  says: atomicMatch_ is the public match function
  for:
  - evidence-2
- id: direct-buy
  source: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  file: contracts/exchange/ExchangeMain.sol
  line: 842
  has: if (buy.maker == msg.sender) {
  says: a buyer who sends the match itself needs no signature
  for:
  - what
- id: direct-sell
  source: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  file: contracts/exchange/ExchangeMain.sol
  line: 849
  has: if (sell.maker == msg.sender) {
  says: a seller who sends the match itself needs no signature
  for:
  - action
  - evidence-2
  - what
- id: proxy-guard
  source: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  file: contracts/registry/AuthenticatedProxy.sol
  line: 82
  has: msg.sender == user || (!revoked && registry.contracts(msg.sender)),
  says: a user's proxy runs a call from a contract only if the registry lists that contract
  for:
  - what
- id: r-registry
  call: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  fn: registry()(address)
  args: []
  is: '0xb5cb716d295458d8c57eb6e312a0eca9ce079220'
  says: the registry this exchange uses
  for:
  - evidence-3
  - what
- id: r-auth
  call: '0xb5cb716d295458d8c57eb6e312a0eca9ce079220'
  fn: contracts(address)(bool)
  args:
  - '0x6b6752be703d74abdc338d897946a0ebf7338973'
  is: false
  says: the registry does not authorize this exchange at the block
  for:
  - evidence-3
  - what
- id: r-pending
  call: '0xb5cb716d295458d8c57eb6e312a0eca9ce079220'
  fn: pending(address)(uint256)
  args:
  - '0x6b6752be703d74abdc338d897946a0ebf7338973'
  is: 0
  says: no grant to this exchange is pending in the registry
  for:
  - what
- id: r-owner
  call: '0xb5cb716d295458d8c57eb6e312a0eca9ce079220'
  fn: owner()(address)
  args: []
  is: '0x6cd043e0a8cc26fb52a3cb73357826af3a9cc0fc'
  says: the registry's owner at the block
  for:
  - notes
- id: reg-start
  selector: '0xb5cb716d295458d8c57eb6e312a0eca9ce079220'
  fn: startGrantAuthentication(address)
  says: the registry has the function that starts a grant
  for:
  - notes
- id: reg-end
  selector: '0xb5cb716d295458d8c57eb6e312a0eca9ce079220'
  fn: endGrantAuthentication(address)
  says: the registry has the function that completes a grant
  for:
  - notes
- id: grant-owner
  source: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  file: contracts/registry/ProxyRegistry.sol
  line: 64
  has: function endGrantAuthentication(address addr) public onlyOwner {
  says: in the verified registry code, only the registry's owner completes a grant
  for:
  - notes
- id: grant-set
  source: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  file: contracts/registry/ProxyRegistry.sol
  line: 72
  has: contracts[addr] = true;
  says: a completed grant authorizes the contract
  for:
  - notes
- id: mint-sel
  source: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  file: contracts/exchange/ExchangeMain.sol
  line: 918
  has: (signature == 0x9f6ed25f || signature == 0xe8a568db)
  says: sell calldata with either mint selector is sent as a mint call
  for:
  - evidence-3
  - what
- id: mint-direct
  source: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  file: contracts/exchange/ExchangeMain.sol
  line: 783
  has: (bool result, bytes memory returnData) = order.target.call(
  says: a mint call goes to the target directly, not through the registry proxy
  for:
  - evidence-3
  - what
- id: sell-valid
  source: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  file: contracts/exchange/ExchangeMain.sol
  line: 852
  has: matchOrder.sellHash = requireValidOrder(sell, sellSig);
  says: a sell order not sent by its maker must still be approved or signed by the maker
  for:
  - what
- id: eth-transfer
  source: '0x6b6752be703d74abdc338d897946a0ebf7338973'
  file: contracts/exchange/ExchangeMain.sol
  line: 675
  has: payable(sell.maker).transfer(receiveAmount);
  says: ETH proceeds reach the seller by transfer, with 2,300 gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6b6752be, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action/state: mint orders (selectors 0x9f6ed25f, 0xe8a568db) call the target directly with no
    registry check, so the signed path is not shown dormant until a grant; the card should say so and drop ''before
    granting access again''; action: ''again'' is unbacked; no check shows the registry ever authorized this exchange;
    what-2: ''loses the signed path only'' overstates: ETH proceeds go to the seller by a 2,300-gas transfer (line
    675), which a code account may not be able to receive (the card was edited after this answer)'
- who: reader-119, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): IzanaNFTExchange fills an order approved
    on chain or ECDSA-signed by its maker, with no ERC-1271; makers can still approve on chain or send the match
    themselves. Reader corrections after the refuter disagreed and a card check: proxied matches fail at the block
    because the registry does not list the exchange, and signed mint orders skip the registry (ExchangeMain.sol
    918, 783); "dormant" and "again" were dropped, and no claim is made about mint targets, which were not read.
    The card check accepted the corrected card.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateOrder (ExchangeMain.sol 335-340) takes approvedOrders or ecrecover, no ERC-1271; approveOrder (358,369) and self-sent atomicMatch (842,849) remain; r-auth/r-pending show proxied matches fail"
  claims: "d09025f3faaf2d3a0cf57afec8b594d235db228aed65ea71349cc9066445b6d9"
related: []
---

## What happens

This NFT exchange fills an order its maker signed with ECDSA, approved on chain, or sent itself. A maker whose account takes real code loses the signed path only; EIP-7702 delegations still sign. Proxied matches fail at the block (the registry does not list it); signed mint orders skip the registry.

## Evidence

- [validateOrder](https://etherscan.io/address/0x6b6752be703d74abdc338d897946a0ebf7338973#code) accepts an order approved on chain or one whose ECDSA signer is the maker; it never asks ERC-1271.
- [approveOrder_ and atomicMatch_](https://etherscan.io/address/0x6b6752be703d74abdc338d897946a0ebf7338973#code) let the maker approve an order, or send the match itself, with no signature.
- [atomicMatch](https://etherscan.io/address/0x6b6752be703d74abdc338d897946a0ebf7338973#code) sends a signed mint order straight to its target, skipping the registry, which does not list it.

## Reviewer notes

### Mechanism

atomicMatch_ (Exchange.sol 499) calls atomicMatch (ExchangeMain.sol 828-944). For each side whose maker is not msg.sender it calls requireValidOrder, i.e. validateOrder (316-345): order parameters valid, hash not cancelled or finalized, then approvedOrders[hash] (335) or ecrecover(hash, v, r, s) == order.maker (340). No ERC-1271. approveOrder_ (Exchange.sol 210) sets approvedOrders[hash] when msg.sender == order.maker (358, 369), with the same hashToSign hash, and a maker that sends atomicMatch_ itself skips the signature (842, 849). The match then runs the sell calldata through the seller's registry proxy (791-805), which the proxy allows only if the registry lists the exchange (AuthenticatedProxy 82); ERC-20 payments go through the transfer proxy (IzanaNFTTransferProxy 32). Sell calldata with selector 0x9f6ed25f or 0xe8a568db is called on the target directly (783, 918) and skips the registry proxy. Mint orders still need the maker's approval or signature (852). At the block the registry lists neither this exchange nor a pending grant for it, so proxied matches fail until its owner grants access with startGrantAuthentication and endGrantAuthentication after the delay. Signed mint orders skip the registry and call their target directly (918, 783); a mint target's acceptance was not read. ETH proceeds reach the seller by transfer with 2,300 gas (675).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: validateOrder (ExchangeMain.sol 316-345) has none, and no file of the source names isValidSignature.
- Ruled out: PQ-17: the recovered address is compared with order.maker, the party itself, which keeps approveOrder_ and direct matching.
- Ruled out: PQ-15: a signed order is checked in the same call that fills it; a maker can cancel its own order before migrating (cancelOrder, 410-423).
- Ruled out: PQ-14: ecrecover is called with all gas (line 340), no fixed amount.
- Ruled out: a pause: no pause flag or owner-only function appears in the exchange's source files (Exchange.sol, ExchangeMain.sol, IzanaNFTExchange.sol); its guards are per order plus the registry's authorization.
- Ruled out: a path closed for good: the registry's owner is a nonzero account and the registry has both grant functions, so access can be granted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

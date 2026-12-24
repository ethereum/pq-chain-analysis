---
id: delegatetransfer-02850fd3-7702-own-key-only
format: 2
title: DelegateTransfer account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02850fd30e99aede6bef7ea214fc9606afc143ff'
  name: DelegateTransfer
  code: verified
  code_url: https://etherscan.io/address/0xeab26646e92d96fa434c9748ad99e4a43623c944#code
  copies: 74
  family: '0xf24ed79c30465377ad75016b34c90466153a5da42792543167a5ff298e5b08e8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0x02850fd30e99aede6bef7ea214fc9606afc143ff'
  is: delegation
  bytes: 23
  target: '0xeab26646e92d96fa434c9748ad99e4a43623c944'
  says: the account's code is an EIP-7702 delegation to DelegateTransfer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  source: '0xeab26646e92d96fa434c9748ad99e4a43623c944'
  file: DelegateTransfer.sol
  line: 20
  has: contract DelegateTransfer {
  says: the verified logic is DelegateTransfer
  for:
  - evidence-1
  - name
  - what
- id: nonce
  nonce: '0x02850fd30e99aede6bef7ea214fc9606afc143ff'
  is: 1
  says: 'the account''s transaction nonce is 1: its key holder has signed for it'
  for:
  - evidence-2
- id: used
  call: '0x02850fd30e99aede6bef7ea214fc9606afc143ff'
  fn: getNonce(address)(uint256)
  args:
  - '0x02850fd30e99aede6bef7ea214fc9606afc143ff'
  is: '1'
  says: the signed transfer path has been used once at this account
  for:
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x02850fd30e99aede6bef7ea214fc9606afc143ff'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: own1
  source: '0xeab26646e92d96fa434c9748ad99e4a43623c944'
  file: DelegateTransfer.sol
  lines:
  - 113
  - 117
  has: address signer = ecrecover(digest, v, r, s); require(signer != address(0), "Invalid signature"); require(signer
    == address(this), "Signer must be self"); IERC20(token).safeTransfer(to, balance);
  says: transferAll recovers the signer and transfers the token only when it is the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own2
  source: '0xeab26646e92d96fa434c9748ad99e4a43623c944'
  file: DelegateTransfer.sol
  lines:
  - 146
  - 150
  has: 'address signer = ecrecover(digest, v, r, s); require(signer != address(0), "Invalid signature"); require(signer
    == address(this), "Signer must be self"); (bool success, ) = to.call{value: balance}("");'
  says: transferAllNative recovers the signer and sends the ETH only when it is the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own3
  source: '0xeab26646e92d96fa434c9748ad99e4a43623c944'
  file: DelegateTransfer.sol
  lines:
  - 181
  - 183
  has: address signer = ecrecover(digest, v, r, s); require(signer != address(0), "Invalid signature"); require(signer
    == address(this), "Signer must be self");
  says: batchPayout recovers the signer and accepts it only when it is the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay3
  source: '0xeab26646e92d96fa434c9748ad99e4a43623c944'
  file: DelegateTransfer.sol
  line: 192
  has: IERC20(order.token).safeTransfer(order.to, order.amount);
  says: batchPayout transfers each order's token amount
  for:
  - evidence-1
  - what
- id: recv
  source: '0xeab26646e92d96fa434c9748ad99e4a43623c944'
  file: DelegateTransfer.sol
  line: 229
  has: receive() external payable {}
  says: receive() accepts ETH and moves nothing out
  for:
  - notes
- id: no1271
  selector: '0xeab26646e92d96fa434c9748ad99e4a43623c944'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the delegate has no ERC-1271 signature check
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-02850fd3, the row's refuter
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-166, the reader who settled the row (also its author)
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW->INFORMATIONAL: EIP-7702 account in use delegating to verified DelegateTransfer logic; its
    three signed paths accept only the account''s own key and it has no other exit. Breaks only if it takes the
    logic as real code (PQ-20 migration notice). Refuter agrees; card delegatetransfer-02850fd3-7702-own-key-only.'
- who: "reader-166"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 23-byte delegation, the verified DelegateTransfer source requiring ecrecover == the account, and the account's nonce 1, used nonce 1 and 0 ETH all hold on the re-run checks."
  claims: "a015b6c0903b1633832a4dca73a8f83bc37da79f9eb487075593d0067c81a729"
- who: "reader-166, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's facts, bytecode and node calls hold on the re-run checks after the unbacked header clauses were dropped."
  claims: "848d21477e564f9cdc0c93bda51d1d328f245fa1feff1b6308e769ba40323286"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 74, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "ac21b2651cc2a63aaa532137344140bf6b7d93aa850b8eef72a7e095a6e76da2"
related: []
---

## What happens

This account runs DelegateTransfer through an EIP-7702 delegation, which keeps working. Its transfer and payout functions run only when the signature recovers the account itself; it has used the path once. As real code, its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [verified logic](https://sourcify.dev/#/lookup/0xeab26646e92d96fa434c9748ad99e4a43623c944) moves tokens or ETH only when the signature recovers the account itself.
- The [account](https://etherscan.io/address/0x02850fd30e99aede6bef7ea214fc9606afc143ff) delegates to this logic, has transaction nonce 1, has used the signed path once, and holds 0 ETH.
- Under [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md), an EIP-7702 delegation still recovers but an account with real code does not.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 delegation indicator 0xef0100 to DelegateTransfer 0xeab26646e92d96fa434c9748ad99e4a43623c944. Its three signed functions, transferAll (lines 89-120), transferAllNative (lines 125-154) and batchPayout (lines 161-198), have no separate caller gate: each bumps nonces[address(this)], recovers the signer of an EIP-712 digest with ecrecover and requires it to be non-zero and equal to address(this) (lines 113-115, 146-148, 181-183), then transfers tokens or ETH. The only state is the nonce mapping; there is no owner, stored key or ERC-1271 path. At this account nonces[address(this)] is 1 and its transaction nonce is 1: the delegation was installed and the signed path has run once. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending: it could no longer act. Other accounts run the same code; this card covers this account only.

### Checks

- Header facts: this address alone, at block 26,438,999; 74 accounts delegate to this code.
- Ruled out: an ERC-1271 path for an account with real code: the delegate has no isValidSignature function (selector 0x1626ba7e absent); its three signed functions compare only ecrecover with address(this).
- Ruled out: a stored key, owner or setter: the delegate's only state is the nonces mapping; no owner, admin or key setter exists.
- Ruled out: a direct unsigned exit: the only function without a signature check is receive(), which accepts ETH and moves nothing out.
- Ruled out: a fixed gas amount: ecrecover is called with all gas, not a constant amount.
- Ruled out: a break under EIP-8151 with nobody migrating: the account holds an EIP-7702 delegation, which still recovers, and the signed path has already run once at this account.
- Ruled out: value: the account holds 0 ETH at the block; the card claims no token balance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-19: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 75 -> 74, every account on the delegate at block 26,438,999 (#3670).

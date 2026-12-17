---
id: bilinkexchange-a7945b42-entry-by-own-signature-only
format: 2
title: BiLink traders whose accounts take real code can no longer trade here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a trader who moves its own account to real code; the exchange itself holds no ETH.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7945b42af7de9d96f8d763b5abd38cf0e07bef1'
  name: BiLinkExchange
  code: verified
  code_url: https://etherscan.io/address/0xa7945b42af7de9d96f8d763b5abd38cf0e07bef1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe4e3627034a97b75d899ee7525d446bf2d42ad66'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell traders that an account with real code can no longer sign trades here; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: trade-fn
  source: '0xa7945b42af7de9d96f8d763b5abd38cf0e07bef1'
  file: BiLinkExchange.sol
  line: 141
  has: function trade(address[] _arr1, uint256[] _arr2, uint8 _vMaker,uint8 _vTaker, bytes32[] _arr3) public {
  says: trade takes the maker, the taker and both signatures as arguments and is open to any sender
  for:
  - what
- id: gate
  source: '0xa7945b42af7de9d96f8d763b5abd38cf0e07bef1'
  file: BiLinkExchange.sol
  line: 143
  has: require(isLegacy== false&& now <= _arr2[3]);
  says: trade requires the contract not to be legacy and the order not to have expired
  for:
  - what
- id: maker-sig
  source: '0xa7945b42af7de9d96f8d763b5abd38cf0e07bef1'
  file: BiLinkExchange.sol
  line: 155
  has: require(ecrecover(_hash, _vMaker, _arr3[0], _arr3[1]) ==  _arr1[2]
  says: the maker's signature must recover to the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker-sig
  source: '0xa7945b42af7de9d96f8d763b5abd38cf0e07bef1'
  file: BiLinkExchange.sol
  line: 157
  has: _vTaker, _arr3[2], _arr3[3]) ==  _arr1[3]
  says: the taker's signature must recover to the taker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xa7945b42af7de9d96f8d763b5abd38cf0e07bef1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: legacy
  call: '0xa7945b42af7de9d96f8d763b5abd38cf0e07bef1'
  fn: isLegacy()(bool)
  is: 'false'
  says: the exchange is not marked legacy
  for:
  - evidence-2
  - what
- id: balance
  call: '0xa7945b42af7de9d96f8d763b5abd38cf0e07bef1'
  fn: contractBalance()(address)
  is: '0x9287db1d745e630399cad0e275071a244be50257'
  says: the exchange's balance contract
  for:
  - what
- id: bal-exchange
  call: '0x9287db1d745e630399cad0e275071a244be50257'
  fn: contractBiLinkExchange()(address)
  is: '0xa7945b42af7de9d96f8d763b5abd38cf0e07bef1'
  says: the balance contract names this address as its exchange
  for:
  - what
- id: bal-modify
  source: '0x9287db1d745e630399cad0e275071a244be50257'
  file: Balance.sol
  line: 365
  has: require(msg.sender== contractBiLinkLoan|| msg.sender== contractBiLinkExchange);
  says: the balance contract lets its exchange change balances
  for:
  - what
- id: value-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa7945b42af7de9d96f8d763b5abd38cf0e07bef1'
  is: '0'
  says: the exchange holds 0 ETH
  for:
  - justification
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns no address for an account with real code and still recovers one with an EIP-7702 delegation
  for:
  - action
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
- who: r-a7945b42, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Author and refuter agree: trade needs both parties ECDSA signatures and has no direct path, so it
    moves to entry-by-own-signature-only, INFORMATIONAL.'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "c79fd4f70df53705bbad62623f6b6d3df437348011774e538306aa824b1dadf2"
related: []
---

## What happens

BiLinkExchange settles a trade only if the maker and the taker named in it both sign it with ECDSA. A trader whose account takes real code can no longer trade; an EIP-7702 delegation still works. At the block it is not marked legacy and its balance contract still accepts its trades.

## Evidence

- [trade](https://etherscan.io/address/0xa7945b42af7de9d96f8d763b5abd38cf0e07bef1#code) requires ecrecover of the maker's and the taker's signatures to equal the maker and taker passed in.
- The [contract](https://etherscan.io/address/0xa7945b42af7de9d96f8d763b5abd38cf0e07bef1#code) has no ERC-1271 path, and its isLegacy flag is false at the block.

## Reviewer notes

### Mechanism

trade (lines 141-197) is open to any sender. It requires isLegacy == false and now <= the order's expiry (143), checks the maker's and taker's available balances in the balance contract (149), then requires ecrecover over the maker's order hash to equal _arr1[2] (the maker) and ecrecover over the taker's fill hash to equal _arr1[3] (the taker), and that the filled amount stays within the order (155-159). It then moves both balances through IBalance.modifyBalance (167-175). The balance contract 0x9287db1d745e630399cad0e275071a244be50257 lets only its loan contract and contractBiLinkExchange call modifyBalance, and its contractBiLinkExchange is this address at the block. The exchange has no other trade function, and no ERC-1271 check: a trader whose account has real code makes ecrecover return no address and the require fails. Deposits and withdrawals happen in the balance contract by direct call, not here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: direct-path / signed-shortcut-lost (the row's old issue): the contract's functions are transferOwnership, setThisContractAsLegacy, setBalanceContract and trade (lines 69-197); no function trades without both signatures, so this is an entry notice, not a lost shortcut.
- Ruled out: erc1271: the code has no isValidSignature selector; the recovered address is compared directly (155-157).
- Ruled out: own-signature-only-exit: the exchange holds 0 ETH; traders' balances sit in the separate balance contract, which has its own withdraw functions by direct call; that contract needs its own reading.
- Ruled out: rechecked-later: both signatures are checked in the same call that settles the trade.
- Ruled out: path-closed: isLegacy is false and the balance contract still names this exchange; the owner 0xe4e3627034a97b75d899ee7525d446bf2d42ad66 (an account without code) can set it legacy, which is not done.
- Ruled out: gas / breaks-by-itself: ecrecover is the Solidity builtin with all gas; the dossier lists no replays.
- Ruled out: unused-implementation: not a proxy; the address runs its own code with state set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

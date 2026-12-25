---
id: relayadapt7702-ac5185db-7702-own-key-only
format: 2
title: Account's funds lock if it takes its RelayAdapt7702 logic as real code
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
  address: '0xac5185db1a0fb911fdbc238d9273cbcc9e963287'
  name: RelayAdapt7702
  project: railgun
  code: verified
  code_url: https://etherscan.io/address/0x1f74b4339990db761bc0168f20d294a3a141497e#code
  copies: 3964
  family: '0x032c754ef5ac9cd72fc452696b63fa5207ae76726402e33ad4e522270848743c'
value:
  usd: 129
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Tell RelayAdapt7702 users to keep the EIP-7702 delegation, or move to logic with another key, before taking
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0xac5185db1a0fb911fdbc238d9273cbcc9e963287'
  is: delegation
  target: '0x1f74b4339990db761bc0168f20d294a3a141497e'
  says: the account's code is an EIP-7702 delegation to the verified RelayAdapt7702 logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xac5185db1a0fb911fdbc238d9273cbcc9e963287'
  is: 1
  says: 'the account has nonce 1: an EOA whose delegation was set'
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xac5185db1a0fb911fdbc238d9273cbcc9e963287'
  is: '71264420000000000'
  says: the account holds 0.0713 ETH
  for:
  - evidence-3
- id: adaptnonce
  call: '0xac5185db1a0fb911fdbc238d9273cbcc9e963287'
  fn: nonce()(uint256)
  is: '1'
  says: 'the logic''s signed-call nonce in this account''s storage is 1: one signed call has run'
  for:
  - evidence-3
- id: name
  source: '0x1f74b4339990db761bc0168f20d294a3a141497e'
  file: contracts/adapt/RelayAdapt7702.sol
  line: 27
  has: contract RelayAdapt7702 {
  says: the verified logic is RelayAdapt7702
  for:
  - action
  - name
  - what
- id: author
  source: '0x1f74b4339990db761bc0168f20d294a3a141497e'
  file: contracts/adapt/RelayAdapt7702.sol
  line: 23
  has: '@author Railgun Contributors'
  says: the verified logic is written by Railgun Contributors
  for:
  - notes
  - project
- id: own-multi
  source: '0x1f74b4339990db761bc0168f20d294a3a141497e'
  file: contracts/adapt/RelayAdapt7702.sol
  line: 296
  has: 'require(ECDSA.recover(hash, _signature) == address(this), "RelayAdapt: Invalid signature");'
  says: multicall runs only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: own-exec
  source: '0x1f74b4339990db761bc0168f20d294a3a141497e'
  file: contracts/adapt/RelayAdapt7702.sol
  line: 355
  has: 'require(ECDSA.recover(hash, _signature) == address(this), "RelayAdapt: Invalid signature");'
  says: execute runs only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0x1f74b4339990db761bc0168f20d294a3a141497e'
  file: contracts/adapt/RelayAdapt7702.sol
  lines:
  - 67
  - 70
  has: 'require(msg.sender == address(this), "RelayAdapt: External call to onlySelf function");'
  says: onlySelf functions accept only calls from the account itself
  for:
  - evidence-2
  - what
- id: shield
  source: '0x1f74b4339990db761bc0168f20d294a3a141497e'
  file: contracts/adapt/RelayAdapt7702.sol
  line: 96
  has: function shield(ShieldRequest[] calldata _shieldRequests) external onlySelf {
  says: shield is onlySelf
  for:
  - evidence-2
- id: transfer
  source: '0x1f74b4339990db761bc0168f20d294a3a141497e'
  file: contracts/adapt/RelayAdapt7702.sol
  line: 177
  has: function transfer(TokenTransfer[] calldata _transfers) external onlySelf {
  says: transfer, which sends ETH and tokens out, is onlySelf
  for:
  - evidence-2
- id: wrap
  source: '0x1f74b4339990db761bc0168f20d294a3a141497e'
  file: contracts/adapt/RelayAdapt7702.sol
  line: 221
  has: function wrapBase(uint256 _amount) external onlySelf {
  says: wrapBase is onlySelf
  for:
  - evidence-2
- id: unwrap
  source: '0x1f74b4339990db761bc0168f20d294a3a141497e'
  file: contracts/adapt/RelayAdapt7702.sol
  line: 233
  has: function unwrapBase(uint256 _amount) external onlySelf {
  says: unwrapBase is onlySelf
  for:
  - evidence-2
- id: no1271
  selector: '0x1f74b4339990db761bc0168f20d294a3a141497e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: execsel
  selector: '0x1f74b4339990db761bc0168f20d294a3a141497e'
  fn: execute((((uint256,uint256),(uint256[2],uint256[2]),(uint256,uint256)),bytes32,bytes32[],bytes32[],(uint16,uint72,uint8,uint64,address,bytes32,(bytes32[4],bytes32,bytes32,bytes,bytes)[]),(bytes32,(uint8,address,uint256),uint120))[],(bool,uint256,(address,bytes,uint256)[]),uint256,bytes)
  says: the logic's execute function has selector 0x3e12cc2e, the one the cited transaction calls
  for:
  - evidence-3
- id: tx
  tx: '0x2aa0eb4a3e9a5fd99ddae1da72768e5cfe033388f47694360d9f49c70d64228f'
  to: '0xac5185db1a0fb911fdbc238d9273cbcc9e963287'
  ok: true
  says: a relayer's transaction calling execute on this account succeeded
  for:
  - evidence-3
- id: richest
  code: '0xfd69c47f368a3daa54596c6981fd4b36b764c2c7'
  is: delegation
  target: '0x1f74b4339990db761bc0168f20d294a3a141497e'
  says: the study's richest copy also delegates to this logic
  for:
  - notes
- id: replay1
  replay: '0x39961b95949d53f87f3adcaedd249a38d0b5b4beaafae6989b33ef7405f0242e'
  run: eip8151
  ok: true
  says: a family execute succeeds under EIP-8151 with the delegation
  for:
  - notes
- id: replay2
  replay: '0x601c6bd880e027b13bb84303964655bbe267efe0844b4db58a5e1c9214f7d767'
  run: eip8151
  ok: true
  says: a second family execute succeeds under EIP-8151 with the delegation
  for:
  - notes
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ac5185db, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 delegation to RelayAdapt7702 0x1f74...497e (3,966 accounts; richest 0xfd69...c2c7).
    multicall/execute require ECDSA.recover == address(this); shield/transfer/wrapBase/unwrapBase are self-only;
    no ERC-1271. As real code the account could neither sign nor send: re-rated LOW/liveness -> INFORMATIONAL PQ-20,
    funds-locked, consistent with relayadapt7702-b395c947. Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team railgun rests on `author`: contracts/adapt/RelayAdapt7702.sol lines 23-23: * @author Railgun Contributors"
  claims: "5af367dd86d8dc6d4ab7502ff9fd5a8d0be9c64e630f3a0b66bcdf903d56cb1b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3,964, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "77c952dbf64ed71456dc9cbcbd6e1f4662dec7fc06c43e42b2f5dc1feee9d686"
related: []
---

## What happens

This account runs RelayAdapt7702 logic through an EIP-7702 delegation, which keeps working. Its signed multicall and execute count only if the signature recovers to the account itself. As real code, this logic could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0x1f74b4339990db761bc0168f20d294a3a141497e#code) runs multicall and execute only when ECDSA recovers the account's own address; it has no ERC-1271 reply.
- Its [shield, transfer, wrapBase and unwrapBase functions](https://etherscan.io/address/0x1f74b4339990db761bc0168f20d294a3a141497e#code) accept only calls from the account itself.
- The [account](https://etherscan.io/address/0xac5185db1a0fb911fdbc238d9273cbcc9e963287) delegates to this logic, holds 0.0713 ETH, and a relayer [ran its signed execute](https://etherscan.io/tx/0x2aa0eb4a3e9a5fd99ddae1da72768e5cfe033388f47694360d9f49c70d64228f).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to RelayAdapt7702 0x1f74b4339990db761bc0168f20d294a3a141497e (verified, author Railgun Contributors, no owner). multicall (lines 284-300) and execute (lines 337-368) take a nonce kept in the account's storage (1 at the block) and an EIP-712 signature, and require OpenZeppelin ECDSA.recover of the hash to equal address(this) (lines 296, 355); nothing else is compared. shield, transfer, wrapBase and unwrapBase carry onlySelf (lines 67-70): msg.sender must be the account, which happens only in its own transaction or inside a signed multicall or execute. receive (line 372) only accepts ETH. No isValidSignature, so no ERC-1271 reply. As a delegation the account's key still recovers under EIP-8151. As real code, ECDSA.recover would return nothing for it, the signed calls would revert, and EIP-3607 stops it from sending, so nothing could call the onlySelf exits. The cited transaction is a type-4 transaction from relayer 0x1ed98663fd1000002e283a0402bd531c54ce6abc that set the delegation and called execute (0x3e12cc2e).

### Checks

- Header facts: this address alone, at block 26,438,999; 3,964 accounts delegate to this code.
- Ruled out: a stored key or an ERC-1271 path: multicall and execute compare the recovered address only with address(this) (lines 296, 355), and the runtime code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a direct path for another party: shield, transfer, wrapBase and unwrapBase accept only the account itself (onlySelf, lines 67-70); multicall and execute need the account's own signature.
- Ruled out: breaks-by-itself: the recovery is OpenZeppelin ECDSA.recover, which calls the precompile with the gas the call forwards; the family's two replays (0x39961b95949d53f87f3adcaedd249a38d0b5b4beaafae6989b33ef7405f0242e, 0x601c6bd880e027b13bb84303964655bbe267efe0844b4db58a5e1c9214f7d767) are other accounts' execute calls and succeed under EIP-8151.
- Ruled out: unused: this row is a live account with a delegation and 0.0713 ETH, not the logic; the family's 3,966 delegating accounts share this card, and the study's richest copy 0xfd69c47f368a3daa54596c6981fd4b36b764c2c7 also delegates to this logic.
- Ruled out: earlier cards: the filed format-1 card relayadapt7702-ac5185db-7702-own-key-only rated this LOW with impact liveness before the migration-notice rule; this card replaces it as INFORMATIONAL, funds-locked, matching the filed relayadapt7702-b395c947-7702-own-key-only card for the other RelayAdapt7702 logic 0x05ae73c5925d843864ae6f261f3175de2ebcd963, whose own-key lines are the same.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3,966 -> 3,964, every account on the delegate at block 26,438,999 (#3670).

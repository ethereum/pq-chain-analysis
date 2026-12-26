---
id: fluyezsmartaccount-b6d0b8cd-7702-own-key-only
format: 2
title: Account's signed batches stop if it takes FluyezSmartAccount as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes real code; as an EIP-7702 delegation its own signatures keep counting.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6d0b8cd227126920336373fe833c9f02c1f4e9f'
  name: FluyezSmartAccount
  code: verified
  code_url: https://etherscan.io/address/0x196351c4752bc755f5d559ec8192072cf9a5c8d0#code
  copies: 5
  family: '0xbf1cff1d182a56f43f18338b50ae0e8601d489495b635cd6442ffa4e91cf6f1b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: source
checks:
- id: deleg
  code: '0xb6d0b8cd227126920336373fe833c9f02c1f4e9f'
  is: delegation
  target: '0x196351c4752bc755f5d559ec8192072cf9a5c8d0'
  says: the account's code is an EIP-7702 delegation to the verified FluyezSmartAccount logic
  for:
  - action
  - evidence-3
  - justification
  - name
  - what
- id: used
  call: '0xb6d0b8cd227126920336373fe833c9f02c1f4e9f'
  fn: getNonce()(uint256)
  is: 1
  says: the account's batch counter is 1, and each signed batch raises it by one
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb6d0b8cd227126920336373fe833c9f02c1f4e9f'
  is: 0
  says: the account holds 0 ETH
  for:
  - evidence-3
  - what
- id: name
  source: '0x196351c4752bc755f5d559ec8192072cf9a5c8d0'
  file: src/FluyezSmartAccount.sol
  line: 18
  has: contract FluyezSmartAccount is IERC1155Receiver, IERC721Receiver, IERC1271 {
  says: the verified logic is named FluyezSmartAccount
  for:
  - name
  - what
- id: own
  source: '0x196351c4752bc755f5d559ec8192072cf9a5c8d0'
  file: src/FluyezSmartAccount.sol
  line: 55
  has: require(address(this) == digest.recover(bytes32(r), bytes32(vs)), InvalidSignature());
  says: handleOps runs a batch only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bump
  source: '0x196351c4752bc755f5d559ec8192072cf9a5c8d0'
  file: src/FluyezSmartAccount.sol
  lines:
  - 55
  - 60
  has: $.nonce = nonce + 1;
  says: the nonce rises by one after the signature check of each batch
  for:
  - evidence-3
- id: exec
  source: '0x196351c4752bc755f5d559ec8192072cf9a5c8d0'
  file: src/FluyezSmartAccount.sol
  line: 85
  has: let success := call(gas(), to, value, data, dataLength, 0, 0)
  says: the batch's calls run after the signature check, in handleOps, the logic's only executor
  for:
  - evidence-1
  - what
- id: store
  source: '0x196351c4752bc755f5d559ec8192072cf9a5c8d0'
  file: src/FluyezSmartAccount.sol
  lines:
  - 24
  - 26
  has: struct Storage { uint256 nonce; }
  says: 'the logic''s storage is one nonce: it keeps no key, owner or signer'
  for:
  - action
  - evidence-1
  - evidence-2
- id: erc1271
  source: '0x196351c4752bc755f5d559ec8192072cf9a5c8d0'
  file: src/FluyezSmartAccount.sol
  line: 104
  has: 'return address(this) == hash.recover(signature) ? this.isValidSignature.selector : bytes4(0);'
  says: ERC-1271 replies come from the same own-key recovery
  for:
  - evidence-2
  - what
- id: zero
  source: '0x196351c4752bc755f5d559ec8192072cf9a5c8d0'
  file: ECDSA.sol
  lines:
  - 190
  - 192
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {
  says: the recovery is the ecrecover builtin with no gas amount set, and an empty answer is an error
  for:
  - what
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6d0b8cd, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 account delegated to FluyezSmartAccount, whose signed batches and ERC-1271 replies
    count only when the signature recovers to the account itself. Re-rated from LOW to INFORMATIONAL (PQ-20): it
    stops only if the account takes that logic as real code (impact liveness). Fix: keep the delegation or move
    to logic with another key first. Which tokens it has received stays a question for logs. The refuter agreed;
    no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: handleOps and isValidSignature accept only the account's own recovery (own, exec, erc1271); delegation and 0 ETH read at the block"
  claims: "9f7a846b4dbaf9b02e4606e09ed835b3ad7daedfb3d9a86a87540d40763ff8a9"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: verified source requires recovery to equal address(this) for batches (line 55) and ERC-1271 (line 104), storage is one nonce, batch counter 1; no other finding filed."
  claims: "a93d4190b8a77dab32ea9374597c67bff0cdd3a289a15acc6120a2b624c05d71"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 5, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "1b46560df0740428272f2fe482c0b628c12687d45e3b60330fb0f76d7a403b19"
related: []
---

## What happens

This account runs FluyezSmartAccount through an EIP-7702 delegation, which keeps working. Its signed batches and ERC-1271 replies count only if the signature recovers to the account itself. As real code its own key would recover nothing and it could not send transactions. It holds 0 ETH.

## Evidence

- [handleOps](https://etherscan.io/address/0x196351c4752bc755f5d559ec8192072cf9a5c8d0#code) runs a batch only when ECDSA recovers the account's own address; the logic stores only a nonce.
- Its [ERC-1271 reply](https://etherscan.io/address/0x196351c4752bc755f5d559ec8192072cf9a5c8d0#code) uses the same own-key recovery, with no other signer.
- The [account](https://etherscan.io/address/0xb6d0b8cd227126920336373fe833c9f02c1f4e9f) delegates to this logic, its batch counter is 1 and it holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an account whose code is the EIP-7702 indicator to FluyezSmartAccount 0x196351c4752bc755f5d559ec8192072cf9a5c8d0 (verified, no owner). handleOps is open to any caller. It builds an EIP-712 digest over the chain id, address(this), the batch's hash, the stored nonce and msg.sender as sponsor (lines 50-52) and requires ECDSA.recover of it to equal address(this) (line 55). Only then it adds one to the nonce (line 59) and runs each call with all gas (line 85). Its guards are that signature, the nonce it covers, a non-zero target and the batch's bounds (lines 69-82): no pause, window, cap, caller list or setter. isValidSignature (line 104) returns the magic value only when the hash recovers to address(this). No other function makes calls. At the block the delegation is set, getNonce (line 113) returns 1 and the balance is 0 ETH: the path is live; no flag or setter closes it, only the key holder by changing its delegation. The key holder's own transactions are the other way to act. As a delegation the account keeps recovering under EIP-8151. As real code, ecrecover would return nothing for it and OpenZeppelin's recover reverts on the zero address (ECDSA.sol lines 190-192), so no batch or ERC-1271 reply could pass, and EIP-3607 stops it sending transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 accounts delegate to this code.
- Ruled out: another key, owner or ERC-1271 signer: lines 55 and 104 compare the recovered address with address(this) only; storage is one nonce (lines 24-26).
- Ruled out: a second executor or an unsigned call: handleOps alone makes calls; the rest are views, token receivers and receive (lines 103-138).
- Ruled out: fails with nobody migrating: ecrecover builtin, no gas amount (ECDSA.sol line 190). The family's one replay (0x34dd3509...6cb0) is another account's (0xacde5ae0...4db2) and passes under EIP-8151 alone; not cited.
- Ruled out: a signature checked later for another party: handleOps checks it in the call that uses it.
- Ruled out: unused implementation: this is an account with a delegation, not the logic; the 5 other accounts are their own rows.
- Ruled out: funds-locked: 0 ETH and no priced token at the block, so liveness; unpriced tokens are the open question.
- Ruled out: whose money and the project: unset; the source names the contract and its Dfns origin (lines 2-5), not its deployer.
- Ruled out: the old rating LOW: a change that needs the account to take real code first is INFORMATIONAL.

- Ruled out: further holdings: the card claims the ETH and priced tokens it reads; the impact stays liveness as filed, and an unpriced or non-fungible holding would change the impact, not the finding's shape.

### History

- 2026-11-19: reported.
- 2026-12-12: reviewed again; checks re-run.
- 2026-12-18: confirmed; the holdings question settled.
- 2026-12-24: copies 6 -> 5 (#3670).

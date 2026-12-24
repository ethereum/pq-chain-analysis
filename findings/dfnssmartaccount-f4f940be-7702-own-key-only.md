---
id: dfnssmartaccount-f4f940be-7702-own-key-only
format: 2
title: Dfns account's funds lock if it takes its wallet logic as real code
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
  address: '0xf4f940be199e9aec295788fd7fd7d94efda6a03f'
  name: DfnsSmartAccount
  project: dfns
  code: verified
  code_url: https://etherscan.io/address/0xa34e1e389097409aa65ff374af50b402e4a8f5c3#code
  copies: 12435
  family: '0x7d6e9699865e663707386c3d872cdb75648438ed0f48af2f4709caf7296d7951'
value:
  usd: 2089690
  whose: users
  basis: held
activity:
  txs_90d: 1518
impact: funds-locked
action: Tell Dfns account holders to keep the EIP-7702 delegation, or move to logic with another key, before taking
  real code.
evidence_level: source
checks:
- id: deleg
  code: '0xf4f940be199e9aec295788fd7fd7d94efda6a03f'
  is: delegation
  target: '0xa34e1e389097409aa65ff374af50b402e4a8f5c3'
  says: the account's code is an EIP-7702 delegation to the verified DfnsSmartAccount logic
  for:
  - evidence-3
  - justification
  - name
  - what
  - whose
- id: nonce
  nonce: '0xf4f940be199e9aec295788fd7fd7d94efda6a03f'
  is: 1
  says: 'the account has a nonce of 1: it is an EOA'
  for:
  - whose
- id: used
  call: '0xf4f940be199e9aec295788fd7fd7d94efda6a03f'
  fn: getNonce()(uint256)
  is: '1292'
  says: the account has run 1,292 batches signed by its own key
  for:
  - evidence-3
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf4f940be199e9aec295788fd7fd7d94efda6a03f'
  is: '535843487045341608684'
  says: the account holds 535.84 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf4f940be199e9aec295788fd7fd7d94efda6a03f'
  is: '463070007490'
  says: the account holds 463,070.01 USDC
  for:
  - evidence-3
- id: name
  source: '0xa34e1e389097409aa65ff374af50b402e4a8f5c3'
  file: src/DfnsSmartAccount.sol
  line: 14
  has: contract DfnsSmartAccount is IERC1155Receiver, IERC721Receiver, IERC1271 {
  says: the verified logic is Dfns's smart account
  for:
  - action
  - name
  - what
- id: own
  source: '0xa34e1e389097409aa65ff374af50b402e4a8f5c3'
  file: src/DfnsSmartAccount.sol
  line: 48
  has: require(address(this) == digest.recover(bytes32(r), bytes32(vs)), InvalidSignature());
  says: handleOps runs a batch only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: exec
  source: '0xa34e1e389097409aa65ff374af50b402e4a8f5c3'
  file: src/DfnsSmartAccount.sol
  line: 78
  has: let success := call(gas(), to, value, data, dataLength, 0, 0)
  says: the batch's calls run after the signature check, in handleOps, the logic's only executor
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0xa34e1e389097409aa65ff374af50b402e4a8f5c3'
  file: src/DfnsSmartAccount.sol
  line: 97
  has: 'return address(this) == hash.recover(signature) ? this.isValidSignature.selector : bytes4(0);'
  says: ERC-1271 replies come from the same own-key recovery
  for:
  - action
  - evidence-2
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
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f4f940be, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Live EOA (1,292 signed batches; 535.84 ETH and 463,070 USDC) delegated by EIP-7702 to the verified
    DfnsSmartAccount 0xa34e...f5c3. handleOps (line 48) and isValidSignature (line 97) accept only a recovery equal
    to the account itself; the logic stores only a nonce, has no second signer or other execute path (refuter: unsigned
    and foreign-key calls revert). Re-rated LOW -> INFORMATIONAL PQ-20 migration notice, impact funds-locked. Action:
    keep the delegation or move to logic with another key first. Refuter agreed with no objection; reader read the
    sheet.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (12,439 to 12,435) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "a3ae2ebee304624877198de8ed77e74f4076504fb8c393bd300859109f2c045b"
related: []
---

## What happens

This account runs Dfns's wallet logic through an EIP-7702 delegation, which keeps working. Its signed batches and ERC-1271 replies count only if the signature recovers to the account itself. As real code, this logic could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [verified logic](https://etherscan.io/address/0xa34e1e389097409aa65ff374af50b402e4a8f5c3#code) runs a batch only when ECDSA recovers the account's own address; no stored key stands beside it.
- Its [ERC-1271 reply](https://etherscan.io/address/0xa34e1e389097409aa65ff374af50b402e4a8f5c3#code) uses the same own-key recovery, with no other signer.
- The [account](https://etherscan.io/address/0xf4f940be199e9aec295788fd7fd7d94efda6a03f) delegates to this logic, has run 1,292 signed batches and holds 535.8 ETH and 463,070 USDC.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to DfnsSmartAccount 0xa34e...f5c3 (verified, no admin; its only storage is a nonce at a fixed slot, 1,292 at the block). handleOps(userOps, r, vs) (lines 38-88) builds an EIP-712 digest over the batch, the stored nonce and msg.sender as sponsor (lines 43-45), and requires ECDSA.recover of it to equal address(this) (line 48); only then it bumps the nonce and runs each call with all gas (line 78). Anyone may submit the batch; the signature is the only gate. isValidSignature (line 97) returns the magic value only when ECDSA.recover equals address(this). The logic has no other execute function, no fallback, no owner and no second signer; the account's own transactions are the only other way to move its funds. As a delegation the account keeps signing under EIP-8151. If it took this logic as real code, ECDSA.recover would return no address for it, so no batch or ERC-1271 signature could pass, and EIP-3607 stops an account with code from sending transactions: what it holds would be locked.

### Checks

- Header facts: this address alone, at block 26,438,999; 12,435 accounts delegate to this code.
- Ruled out: a second signer or an ERC-1271 route: handleOps (line 48) and isValidSignature (line 97) compare the recovered address only with address(this); the logic keeps no owner, signer or guardian, only a nonce (lines 17-19).
- Ruled out: unnamed call of the recovery's shape (scan target_unknown 1): the only other call is the batch executor's call(gas(), to, ...) at line 78, which runs the signed operations.
- Ruled out: unused-implementation: this address is a live account (1,292 signed batches, 535.8 ETH, 463,070 USDC; 140 own-key recoveries by it in the two-week trace window, 1,518 transactions calling it in 90 days), not the logic; the other 12,438 accounts delegating to this logic are their own rows and are not described here.
- Ruled out: breaks-by-itself, gas: the recovery is OpenZeppelin ECDSA.recover, a precompile call that forwards all gas; no fixed amount.
- Ruled out: breaks-by-itself, replay 0xee4012f6...f32e (handleOps of account 0xfa35...2808 of this logic): succeeds under EIP-8151 alone (+200 gas) and reverts with the logic as real code at that account. Not cited: it is another account.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 12,439 -> 12,435, every account on the delegate at block 26,438,999 (#3670).

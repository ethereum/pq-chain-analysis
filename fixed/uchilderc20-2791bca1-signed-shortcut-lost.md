---
id: uchilderc20-2791bca1-signed-shortcut-lost
format: 2
title: Holders lose relayed meta-transactions once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses only the relayed path; the same calls stay open directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2791bca1f2de4661ed88a30c99a7a9449aa84174'
  name: UChildERC20
  code: verified
  code_url: https://etherscan.io/address/0x2791bca1f2de4661ed88a30c99a7a9449aa84174#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 47715
  basis: held
activity: {}
impact: liveness
action: Send transfers, approvals and withdrawals directly, not by meta-transaction, from accounts that take real
  code.
evidence_level: source
checks:
- id: verify
  source: '0x2791bca1f2de4661ed88a30c99a7a9449aa84174'
  file: browser/UChildERC20.sol
  lines:
  - 1422
  - 1429
  has: signer ==
  says: the named user must equal the ECDSA-recovered address
  for:
  - evidence-1
  - justification
  - what
- id: metatx
  source: '0x2791bca1f2de4661ed88a30c99a7a9449aa84174'
  file: browser/UChildERC20.sol
  lines:
  - 1371
  - 1388
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check the contract calls itself with the user's address appended
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x2791bca1f2de4661ed88a30c99a7a9449aa84174'
  file: browser/UChildERC20.sol
  lines:
  - 1457
  - 1468
  has: if (msg.sender == address(this)) {
  says: on a self-call the acting address is the appended user
  for:
  - evidence-1
  - what
- id: direct
  source: '0x2791bca1f2de4661ed88a30c99a7a9449aa84174'
  file: browser/UChildERC20.sol
  lines:
  - 552
  - 553
  has: _transfer(_msgSender(), recipient, amount);
  says: a holder can transfer directly without a signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x2791bca1f2de4661ed88a30c99a7a9449aa84174'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: depositor
  call: '0x2791bca1f2de4661ed88a30c99a7a9449aa84174'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x8f4f2da22e8ac8f11e15f9fc141cddbb5deea8800186560abb6e68c5496619a9'
  - '0'
  is: '0x23469796b3677c322e33a12b5d86eb14157d0dad'
  says: the minting role is held by this account
  for:
  - what
- id: depnonce
  nonce: '0x23469796b3677c322e33a12b5d86eb14157d0dad'
  is: 132
  says: the minting account has sent transactions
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
- who: r-2791bca1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An initialized UChildERC20 (the copy in use of the code of the removed 0xcf97bc85): executeMetaTransaction
    runs any of its functions for the holder whose ECDSA signature it recovers, and every public function also takes
    the holder''s direct call through _msgSender(); no ERC-1271 selector. A holder whose account takes real code
    loses only the relayed path: a migration notice (PQ-19), INFORMATIONAL (a row added in review). Its supply is
    zero at the block; one live account (no code) holds the depositor and admin roles and could mint. The 45,830
    USDC held at the address is not reachable by any function of this contract, so whose stays empty. The refuter
    agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires signer==ecrecover(user) (UChildERC20.sol:1422-1429) then self-calls as that user; transfer/approve/withdraw stay open directly with no admin override"
  claims: "8baad011327d454725311bd92a50a6bc10470058f27662a0e74ab42e671d4da3"
related: []
---

## What happens

This token lets a relayer run any of its functions for a holder whose ECDSA signature it recovers. A holder whose account takes real code loses that path and keeps direct calls; an EIP-7702 delegation keeps working. Its supply is zero; one live account can mint.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x2791bca1f2de4661ed88a30c99a7a9449aa84174#code) requires the ECDSA-recovered signer to equal the named user, then runs the call as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1358-1392) builds a MetaTransaction from the user's nonce, requires verify() (lines 1414-1430: the user must equal ecrecover of the EIP-712 hash), then calls itself with the user's address appended; _msgSender (ContextMixin, lines 1452-1471) reads that address when the caller is the contract itself. transfer, approve and withdraw (lines 552-553, 571-572, 1552-1553) are open to the holder directly. At the block totalSupply is 0; DEPOSITOR_ROLE and DEFAULT_ADMIN_ROLE each have one member, the EOA 0x23469796b3677c322e33a12b5d86eb14157d0dad (nonce 132), which can mint through deposit (lines 1538-1545).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify has none (lines 1414-1430).
- Ruled out: a lost act: every function a meta-transaction runs is also callable directly.
- Ruled out: the 45,830 USDC this address holds in the USDC token: no function of this contract can move it, by signature or otherwise, so the signed path does not touch it; whose it is is not shown.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

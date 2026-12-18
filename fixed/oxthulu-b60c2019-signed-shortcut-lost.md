---
id: oxthulu-b60c2019-signed-shortcut-lost
format: 2
title: 0xTHULU NFT holders lose relayed transfers once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for a holder whose account takes real code; direct transfers and approvals
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb60c2019ddb48623ed1d134b2bb42f437c6a0202'
  name: Oxthulu
  code: verified
  code_url: https://etherscan.io/address/0xb60c2019ddb48623ed1d134b2bb42f437c6a0202#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd9b742af6b388e31898e77877b4dcd458bd9efdb'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 31
impact: liveness
action: Tell holders whose accounts take real code to transfer and approve by direct calls; relayed calls stop for
  them.
evidence_level: source
checks:
- id: relay
  source: '0xb60c2019ddb48623ed1d134b2bb42f437c6a0202'
  file: Oxthulu.sol
  line: 385
  has: function executeMetaTransaction(
  says: the contract exposes a relayed-call entry point
  for:
  - what
- id: verify
  source: '0xb60c2019ddb48623ed1d134b2bb42f437c6a0202'
  file: Oxthulu.sol
  lines:
  - 450
  - 451
  has: signer ==
  says: verify() accepts the relayed call only if ecrecover returns the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self-call
  source: '0xb60c2019ddb48623ed1d134b2bb42f437c6a0202'
  file: Oxthulu.sol
  line: 413
  has: address(this).call(
  says: after the signature check the contract calls itself with the user's function data
  for:
  - evidence-1
  - what
- id: direct-sender
  source: '0xb60c2019ddb48623ed1d134b2bb42f437c6a0202'
  file: Oxthulu.sol
  line: 117
  has: sender = payable(msg.sender);
  says: for any caller other than the contract itself, the sender is the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-gate
  source: '0xb60c2019ddb48623ed1d134b2bb42f437c6a0202'
  file: Oxthulu.sol
  line: 1339
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the token owner or an approved caller move the token, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve-gate
  source: '0xb60c2019ddb48623ed1d134b2bb42f437c6a0202'
  file: Oxthulu.sol
  line: 1300
  has: _msgSender() == owner || isApprovedForAll(owner, _msgSender()),
  says: approve lets the token owner act as the direct caller
  for:
  - action
  - what
- id: no-1271
  bytecode: '0xb60c2019ddb48623ed1d134b2bb42f437c6a0202'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0xb60c2019ddb48623ed1d134b2bb42f437c6a0202'
  has: 0b135d3f
  absent: true
  says: the runtime code does not contain the shifted ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: not-paused
  call: '0xb60c2019ddb48623ed1d134b2bb42f437c6a0202'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: supply
  call: '0xb60c2019ddb48623ed1d134b2bb42f437c6a0202'
  fn: totalSupply()(uint256)
  is: 7341
  says: 7,341 tokens have been minted at the block
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b60c2019, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0xTHULU: executeMetaTransaction runs a relayed call only when ecrecover matches the named user (no
    ERC-1271), and the call acts for the signer (appended sender read by msgSender); a holder whose account takes
    real code loses the relay but can still transfer and approve directly. Minting is never relayed. PQ-19, INFORMATIONAL.
    Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify requires signer == ecrecover (Oxthulu.sol:450-451); _msgSender is msg.sender for direct callers (117, 1736), so transferFrom (1339) and approve (1300) stay direct."
  claims: "5c593dc48da595f477c12ce6a7643cb896cf9c0a984bcc7979c215dc3fe87298"
related: []
---

## What happens

This NFT contract, with 7,341 tokens minted, runs a relayed call for a holder when the holder signs it with ECDSA. A holder whose account takes real code loses that relayed path; an EIP-7702 delegation keeps working. The holder can still transfer and approve by calling the contract directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xb60c2019ddb48623ed1d134b2bb42f437c6a0202#code) runs a call only if ecrecover returns the user named in it; there is no ERC-1271 path.
- [transferFrom](https://etherscan.io/address/0xb60c2019ddb48623ed1d134b2bb42f437c6a0202#code) accepts the token owner as the direct caller, without a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 385-419) builds a MetaTransaction from the stored nonce of userAddress, requires verify() and then calls address(this) with the function data and userAddress appended. verify() (lines 441-459) returns signer == ecrecover(EIP-712 hash, v, r, s). The self-call sets msg.sender to the contract, so ContextMixin.msgSender (lines 101-120) reads the appended user; any other caller is msg.sender itself (line 117). ERC721Tradable overrides _msgSender with it (line 1736), so transferFrom, safeTransferFrom, approve and setApprovalForAll, and the owner's onlyOwner settings, work for a direct caller and for a relayed user alike. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so verify() fails and only the relayed path is lost. The mint functions use msg.sender directly, so they do not go through the relay at all.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has neither 1626ba7e nor 0b135d3f.
- Ruled out: a lock: the direct functions use the same sender check and need no signature (lines 117, 1300, 1339).
- Ruled out: a fixed gas amount or a rechecked signature: the recovery is a plain ecrecover on the call's own signature, used once with a per-user nonce.
- Ruled out: funds held by the contract: its ETH balance is 0 at the block; the tokens at stake are the holders' NFTs.
- Ruled out: a dormant path: the contract is not paused at the block and the relay has no pause guard.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

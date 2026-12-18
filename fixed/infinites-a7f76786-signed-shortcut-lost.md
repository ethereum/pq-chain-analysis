---
id: infinites-a7f76786-signed-shortcut-lost
format: 2
title: Infinites NFT users whose accounts take real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only a user who moves the account to real code loses the relayed path; a direct call still does the
  same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7f767865fce8236f71adda56c60cf2e91dadc00'
  name: Infinites
  code: verified
  code_url: https://etherscan.io/address/0xa7f767865fce8236f71adda56c60cf2e91dadc00#code
  copies: 1
  upgradeable: 'no'
  admin: '0x91fdc1fcfe9a0e1cd8fd3654a82809c6df0061ca'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Tell holders and relayers that accounts with real code must call the contract directly instead of signing
  relayed requests.
evidence_level: source
checks:
- id: meta-exec
  source: '0xa7f767865fce8236f71adda56c60cf2e91dadc00'
  file: NativeMetaTransaction.sol
  line: 34
  has: function executeMetaTransaction(
  says: anyone can submit a user's signed request through executeMetaTransaction
  for:
  - evidence-1
  - what
- id: meta-verify
  source: '0xa7f767865fce8236f71adda56c60cf2e91dadc00'
  file: NativeMetaTransaction.sol
  lines:
  - 97
  - 100
  has: ecrecover(
  says: the request runs only if the named user is non-zero and equals the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: meta-relay
  source: '0xa7f767865fce8236f71adda56c60cf2e91dadc00'
  file: NativeMetaTransaction.sol
  lines:
  - 62
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with the signed call data and the user's address appended
  for:
  - what
- id: msgsender
  source: '0xa7f767865fce8236f71adda56c60cf2e91dadc00'
  file: ContentMixin.sol
  lines:
  - 11
  - 22
  has: sender = payable(msg.sender);
  says: a self-call acts as the appended user; any other call acts as its caller, so the user can call every function
    directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: override
  source: '0xa7f767865fce8236f71adda56c60cf2e91dadc00'
  file: Infinites.sol
  lines:
  - 248
  - 249
  has: return ContextMixin.msgSender();
  says: Infinites takes the sender of every call from that rule
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xa7f767865fce8236f71adda56c60cf2e91dadc00'
  fn: totalSupply()(uint256)
  args: []
  is: 512
  says: 512 Infinites tokens exist at the block, so the collection is in use
  for:
  - evidence-3
- id: cap
  source: '0xa7f767865fce8236f71adda56c60cf2e91dadc00'
  file: Infinites.sol
  line: 75
  has: require(tokenId <= maxMints
  says: mint stops once the token id passes maxMints, set to 512 with no setter
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7f76786, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Infinites NFT: signed relayed requests run only when ecrecover returns the named user, and a
    direct call does the same act; all 512 tokens are minted. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration
    notice; confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction runs only if ecrecover returns the user (meta-exec, meta-verify); a direct call acts for the caller (msgsender, override); 512 minted, the cap (supply, cap)"
  claims: "18d76b202c0306ea79fee894bbda06f87727e8bad25be65a63b7e2a665d0eaa1"
related: []
---

## What happens

Infinites, an NFT collection, runs a function for a user when a relayer submits that user's ECDSA-signed request. A user whose account takes real code can no longer sign one; a direct call still does the same act, and an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xa7f767865fce8236f71adda56c60cf2e91dadc00#code) runs a request only if ecrecover returns the user named in it.
- [The sender rule](https://etherscan.io/address/0xa7f767865fce8236f71adda56c60cf2e91dadc00#code) treats a relayed request as its named user and any other call as its caller.
- [totalSupply](https://etherscan.io/address/0xa7f767865fce8236f71adda56c60cf2e91dadc00#readContract) is 512 at the block, the most the collection can mint, so its tokens have holders.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction, lines 34-68) builds an EIP-712 hash of the user's nonce, the user address named in the call and the function call data, and verify (lines 91-107) requires that named user to be non-zero and equal to ecrecover of the signature. It then bumps the user's nonce and calls the contract itself with the call data plus the user address appended (lines 62-63). _msgSender (Infinites line 248, ContextMixin lines 11-22) reads that appended address when the caller is the contract itself, and otherwise returns msg.sender. So every function that uses _msgSender (transfers, approvals, setApprovalForAll, and the owner-only functions through onlyOwner) can be called either by the user directly or through a signed request a relayer submits. Under EIP-8151 ecrecover returns nothing for a signer whose account has real code, the comparison fails and the request reverts; the same user can still call the function directly. All 512 tokens exist at the block and mint stops at 512 (line 75), a cap with no setter and no public burn, so minting is closed and the signed path serves transfers and approvals. There is no pause or other guard on the signed path beyond the signature, the non-zero user and the per-user nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify has none, and no source file calls isValidSignature.
- Ruled out: a fixed gas amount for the recovery: the recovery is the compiler's built-in ecrecover, and the scan records no gas constant for this code.
- Ruled out: a voided signature another party relies on: the signature is checked in the same call that uses it.
- Ruled out: a replay: the dossier lists none for this code family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

---
id: tnc-3bbfea56-signed-shortcut-lost
format: 2
title: Nemesis Companions holders with real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost; holders keep direct transfers and approvals, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bbfea5632490f4d09b9a167633929bd17356e18'
  name: TNC
  code: verified
  code_url: https://etherscan.io/address/0x3bbfea5632490f4d09b9a167633929bd17356e18#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0841e6e6fbe001d621fe45293531630babe48375'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 46
impact: liveness
action: Tell holders to send transfers and approvals directly, not as signed relayed calls, once their accounts
  take real code.
evidence_level: source
checks:
- id: name
  source: '0x3bbfea5632490f4d09b9a167633929bd17356e18'
  file: contracts/TNC.sol
  line: 7
  has: contract TNC is ERC721Tradable
  says: the verified contract is named TNC
  for:
  - name
- id: ecdsa
  source: '0x3bbfea5632490f4d09b9a167633929bd17356e18'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify() requires the user named in the call to equal the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: require
  source: '0x3bbfea5632490f4d09b9a167633929bd17356e18'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the signature of userAddress
  for:
  - evidence-1
  - what
- id: relay
  source: '0x3bbfea5632490f4d09b9a167633929bd17356e18'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: the signed call then runs any function of the contract as that user
  for:
  - evidence-1
  - what
- id: domain
  storage: '0x3bbfea5632490f4d09b9a167633929bd17356e18'
  slot: '0xb'
  is: '0x1bcbf8409866672b1c84a8b7b7bf55382bf4113c65c130def07758ad13da5125'
  says: the EIP-712 domain separator is set, so signed calls can verify
  for:
  - what
- id: direct
  source: '0x3bbfea5632490f4d09b9a167633929bd17356e18'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 218
  has: return (spender == owner || getApproved(tokenId) == spender || isApprovedForAll(owner, spender));
  says: a token's owner, its approved address or an approved operator can transfer it by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0x3bbfea5632490f4d09b9a167633929bd17356e18'
  fn: totalSupply()(uint256)
  is: '8000'
  says: 8,000 tokens exist, held by their owners
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3bbfea56, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TNC NFT: executeMetaTransaction is a live ECDSA relayed-call shortcut; every function it reaches
    is also callable directly. PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TNC NFT: executeMetaTransaction is a live ECDSA shortcut; every function it reaches is also callable directly. Checks back each part. PQ-19 INFORMATIONAL."
  claims: "cc9544e857787e01e583899efe44151621b5bd7f02f1a185aa13ed8216d14d5e"
related: []
---

## What happens

This NFT runs any of its functions for a holder through a relayed call the holder signs with ECDSA; the path is live, with no pause or switch. A holder whose account takes real code loses that shortcut (an EIP-7702 delegation keeps it); its direct calls and approved operators still move its tokens.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x3bbfea5632490f4d09b9a167633929bd17356e18#code) requires that ecrecover returns the user named in the call, then calls the contract as that user.
- [transferFrom](https://etherscan.io/address/0x3bbfea5632490f4d09b9a167633929bd17356e18#code) lets the owner of a token or an approved operator move it directly, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds an EIP-712 hash of (nonce, userAddress, functionSignature) under the domain separator stored at construction (slot 11, set), requires verify(), which checks userAddress == ecrecover(hash, v, r, s) (lines 98-99), bumps the nonce and calls address(this) with userAddress appended; ContextMixin.msgSender then treats userAddress as the caller. No flag, pause or window guards it: the only guards are the signature and the per-user nonce. The same functions (transferFrom, safeTransferFrom, approve, setApprovalForAll) take msg.sender directly when called by the holder; transferFrom allows the owner, an approved address or an operator (_isApprovedOrOwner, ERC721.sol lines 215-218), and isApprovedForAll also whitelists the holder's proxy in the OpenSea proxy registry stored in slot 14 (ERC721Tradable.sol line 81). The key is each holder's own; nobody can replace it. The owner can only mint (mintTo is onlyOwner) and cannot move holders' tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature call.
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover, which forwards all gas; the dossier lists no replays.
- Ruled out: a signature rechecked later: a relayer submits the signed call and it executes in the same transaction, so no party relies on a stored signature.
- Ruled out: a closed path: totalSupply is 8,000 at the block, the domain separator is set, and the dossier counts 46 transactions to this address in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

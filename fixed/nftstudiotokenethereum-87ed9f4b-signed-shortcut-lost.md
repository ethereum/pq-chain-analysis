---
id: nftstudiotokenethereum-87ed9f4b-signed-shortcut-lost
format: 2
title: NFTStudio holders whose accounts take real code lose permit and relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Signed approvals and relayed calls fail once a holder moves to real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87ed9f4bec311793307f369d84d422593d1d539d'
  name: NFTStudioTokenEthereum
  code: verified
  code_url: https://etherscan.io/address/0x87ed9f4bec311793307f369d84d422593d1d539d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ae79e646e150832983611f903485a7344a26cd4'
value:
  usd: 143
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve and transfer by direct call, not permit or meta-transactions, once their accounts
  take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x87ed9f4bec311793307f369d84d422593d1d539d'
  file: contracts/erc/ERC721Permit.sol
  line: 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 message with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x87ed9f4bec311793307f369d84d422593d1d539d'
  file: contracts/erc/ERC721Permit.sol
  lines:
  - 68
  - 71
  has: 'require(signer == owner, "ERC721Permit: invalid signature");'
  says: permit approves the spender only if the recovered signer is the named owner
  for:
  - evidence-1
  - justification
  - what
- id: meta-recover
  source: '0x87ed9f4bec311793307f369d84d422593d1d539d'
  file: contracts/matic/NativeMetaTransaction.sol
  lines:
  - 94
  - 102
  has: ecrecover(
  says: verify compares the user with the address ecrecover returns
  for:
  - evidence-2
  - what
- id: meta-verify
  source: '0x87ed9f4bec311793307f369d84d422593d1d539d'
  file: contracts/matic/NativeMetaTransaction.sol
  lines:
  - 44
  - 47
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the user's signature before running the call as that user
  for:
  - evidence-2
  - justification
  - what
- id: meta-sender
  source: '0x87ed9f4bec311793307f369d84d422593d1d539d'
  file: contracts/matic/ContextMixin.sol
  lines:
  - 11
  - 23
  has: sender = msg.sender;
  says: outside a meta-transaction, the acting account is the direct caller
  for:
  - action
  - what
- id: approve-direct
  source: '0x87ed9f4bec311793307f369d84d422593d1d539d'
  file: contracts/erc/ERC721.sol
  line: 115
  has: require(_msgSender() == owner || ERC721.isApprovedForAll(owner, _msgSender()),
  says: approve lets the owner act by calling it directly, with no signature
  for:
  - action
  - justification
  - what
- id: transfer-direct
  source: '0x87ed9f4bec311793307f369d84d422593d1d539d'
  file: contracts/erc/ERC721.sol
  line: 153
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom lets the owner or an approved caller transfer directly
  for:
  - action
  - what
- id: not-paused
  call: '0x87ed9f4bec311793307f369d84d422593d1d539d'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: pause-setter
  source: '0x87ed9f4bec311793307f369d84d422593d1d539d'
  file: contracts/roles/Operatable.sol
  lines:
  - 67
  - 75
  has: function pause() public onlyOperator() whenNotPaused()
  says: an operator can pause and unpause the contract
  for:
  - notes
- id: owner-operator
  call: '0x87ed9f4bec311793307f369d84d422593d1d539d'
  fn: isOperator(address)(bool)
  args:
  - '0x2ae79e646e150832983611f903485a7344a26cd4'
  is: true
  says: the owner is an operator
  for:
  - notes
- id: owner-eoa
  code: '0x2ae79e646e150832983611f903485a7344a26cd4'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0x2ae79e646e150832983611f903485a7344a26cd4'
  min: 8
  says: the owner has sent transactions
  for:
  - notes
- id: holder
  call: '0x87ed9f4bec311793307f369d84d422593d1d539d'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x3d6b1d286817062ece9db3274c72f434d4e3fc39'
  says: token 1 exists and has a holder
  for:
  - notes
- id: holder-eoa
  code: '0x3d6b1d286817062ece9db3274c72f434d4e3fc39'
  is: empty
  says: that holder's account has no code
  for:
  - notes
- id: no-proxy
  storage: '0x87ed9f4bec311793307f369d84d422593d1d539d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-proxy-set
  call: '0x87ed9f4bec311793307f369d84d422593d1d539d'
  fn: approvalProxy()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no approval proxy is set
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-87ed9f4b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFTStudio token (verified): permit and executeMetaTransaction accept only the holder''s ECDSA signature,
    no ERC-1271; open (not paused, and pausing never blocks permit; approvalProxy unset); approve and transferFrom
    work directly. Holds 143.51 USDT, which no code can move; whose not established. PQ-19, INFORMATIONAL. Refuter
    agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NFTStudio token (verified): permit and executeMetaTransaction accept only the holder's ECDSA signature, no ERC-1271; open (not paused, and pausing never blocks permit; approvalProxy unset); approve..."
  claims: "69a10fb34ae1ab98835bef1c9d24349ebaaee747bde9b3822e5f9dec432cd8ef"
related: []
---

## What happens

This NFT contract lets a holder approve a spender with an ECDSA permit, or act through a relayed meta-transaction it signed. A holder whose account takes real code loses both; direct approve and transfer calls keep working, as does an EIP-7702 delegation. It is not paused at the block.

## Evidence

- [permit](https://etherscan.io/address/0x87ed9f4bec311793307f369d84d422593d1d539d#code) recovers the signer with ECDSA and requires it to be the named owner.
- [executeMetaTransaction](https://etherscan.io/address/0x87ed9f4bec311793307f369d84d422593d1d539d#code) runs a call as the user only if ecrecover returns that user.

## Reviewer notes

### Mechanism

permit (ERC721Permit.sol, lines 43-72) checks that the named owner owns the token or is approved for all, recovers the EIP-712 signature with OpenZeppelin ECDSA.recover and requires it to equal the owner, then calls ERC721._approve; the main contract does not override permit, approve or _approve. executeMetaTransaction (NativeMetaTransaction.sol, lines 31-65) requires ecrecover of the typed meta-transaction to equal userAddress, then calls itself with userAddress appended; _msgSender (ContextMixin.msgSender, via the override in ERC721MetaTransaction) reads that address only when msg.sender is the contract, else returns msg.sender. approve, setApprovalForAll and transferFrom use _msgSender, so a holder calling directly is not asked for a signature. Guards at the block: paused() is false; pause() and unpause() are operator-only, and the owner 0x2ae79e646e150832983611f903485a7344a26cd4 (an account without code, nonce 8) is an operator. Per-token pause is held by token pausers; approvalProxy is unset (zero), and an operator can set it, which changes isApprovedForAll used by permit and approve. The signed paths are open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit (lines 65-68) and verify (lines 87-103) compare the recovered address only.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty.
- Ruled out: a closed path: paused() is false at the block, and tokens exist (token 1 is held by 0x3d6b1d286817062ece9db3274c72f434d4e3fc39, an account without code).
- Ruled out: a project slug: the source has no author or copyright line naming a team; the token name alone is not used.
- Ruled out: a rated issue: neither path gives the precompile a fixed gas amount, and no signature is checked again after another party acted on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

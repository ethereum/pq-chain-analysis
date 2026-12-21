---
id: loopringioexchangeowner-6b937a59-signed-shortcut-lost
format: 2
title: 'DeGate exchange owner: signers with real code lose ERC-1271, not approval'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing locks: the owner approves the same exchange transaction by a direct call through this contract.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b937a5920726e70c5bf1d4d4e18eeeed46fae83'
  name: LoopringIOExchangeOwner
  code: verified
  code_url: https://etherscan.io/address/0x6b937a5920726e70c5bf1d4d4e18eeeed46fae83#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2028834b2c0a36a918c10937eea71be4f932da52'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve the exchange's transactions with approveTransaction through this contract once a signer's account
  takes real code.
evidence_level: source
checks:
- id: rec
  source: '0x6b937a5920726e70c5bf1d4d4e18eeeed46fae83'
  file: contracts/aux/access/LoopringIOExchangeOwner.sol
  has: signHash.recoverECDSASigner(signature),
  says: the signer is recovered with ECDSA
  lines:
  - 77
  - 80
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x6b937a5920726e70c5bf1d4d4e18eeeed46fae83'
  file: contracts/lib/SignatureUtil.sol
  has: return ecrecover(signHash, v, r, s);
  says: recoverECDSASigner uses ecrecover
  line: 99
  for:
  - what
- id: access
  source: '0x6b937a5920726e70c5bf1d4d4e18eeeed46fae83'
  file: contracts/aux/access/SelectorBasedAccessManager.sol
  has: return user == owner || permissions[user][selector];
  says: the owner or a permitted account counts
  line: 85
  for:
  - what
- id: fb
  source: '0x6b937a5920726e70c5bf1d4d4e18eeeed46fae83'
  file: contracts/aux/access/SelectorBasedAccessManager.sol
  has: transact(msg.data);
  says: the fallback forwards calls the caller may make
  line: 62
  for:
  - justification
- id: approve
  source: '0xe63602a9b3dfe983187525ac985fec4f57b24ed5'
  file: contracts/core/impl/ExchangeV3.sol
  has: state.approvedTx[from][transactionHash] = true;
  says: approveTransaction records an approval
  lines:
  - 557
  - 566
  for:
  - action
  - evidence-1
  - justification
  - what
- id: used
  source: '0xe63602a9b3dfe983187525ac985fec4f57b24ed5'
  file: contracts/core/impl/libexchange/ExchangeSignatures.sol
  has: require(S.approvedTx[signer][txHash], "TX_NOT_APPROVED");
  says: an approval replaces the signature
  line: 32
  for:
  - what
- id: direct
  call: '0x6b937a5920726e70c5bf1d4d4e18eeeed46fae83'
  data: '0xd59acd250000000000000000000000006b937a5920726e70c5bf1d4d4e18eeeed46fae830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2028834b2c0a36a918c10937eea71be4f932da52'
  is: 0x
  says: the owner's direct approveTransaction through this contract succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x6b937a5920726e70c5bf1d4d4e18eeeed46fae83'
  fn: owner()(address)
  is: '0x2028834b2c0a36a918c10937eea71be4f932da52'
  says: the owner
  for:
  - notes
- id: ownercode
  code: '0x2028834b2c0a36a918c10937eea71be4f932da52'
  is: contract
  says: the owner's code
  for:
  - notes
- id: target
  call: '0x6b937a5920726e70c5bf1d4d4e18eeeed46fae83'
  fn: target()(address)
  is: '0xe63602a9b3dfe983187525ac985fec4f57b24ed5'
  says: the exchange it owns
  for:
  - what
- id: shut
  call: '0xe63602a9b3dfe983187525ac985fec4f57b24ed5'
  fn: isShutdown()(bool)
  is: 'true'
  says: the exchange is shut down
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6b937a59-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ''DeGate exchange owner: signers with real code lose ERC-1271, not approval''. It answers ERC-1271
    for a DeGate exchange: a signature counts when its ECDSA signer is the owner or holds the isValidSignature permission.
    A signer whose account takes real code stops counting; the owner can still approve the same transaction by a
    direct call. The exchange is shut down. Approve the exchange''s transactions with approveTransaction through
    this contract once a signer''s account INFORMATIONAL PQ-19 (candidate), moved from the old INFORMATIONAL entry.
    Refuter agreed.'
related: []
---

## What happens

It answers ERC-1271 for a DeGate exchange: a signature counts when its ECDSA signer is the owner or holds the isValidSignature permission. A signer whose account takes real code stops counting; the owner can still approve the same transaction by a direct call. The exchange is shut down.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x6b937a5920726e70c5bf1d4d4e18eeeed46fae83#code) recovers the signer with ECDSA; approveTransaction, called through this contract, authorises the same transaction.

## Reviewer notes

### Mechanism

isValidSignature (LoopringIOExchangeOwner.sol 67-81) recovers the signer with recoverECDSASigner (ecrecover) and returns the magic value when hasAccessTo holds (owner or granted selector). The fallback forwards any call the caller has access to (transact, SelectorBasedAccessManager 58-78); the exchange's approveTransaction (ExchangeV3 557-568) records an approval that requireAuthorizedTx accepts instead of a signature (ExchangeSignatures 29-33).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a lock once every signer has code: the owner's direct approveTransaction call succeeds at the block (simulated).

### Questions

- Which addresses hold the isValidSignature permission (PermissionUpdate events of 0x6b937a5920726e70c5bf1d4d4e18eeeed46fae83)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

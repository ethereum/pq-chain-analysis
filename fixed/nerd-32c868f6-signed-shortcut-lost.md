---
id: nerd-32c868f6-signed-shortcut-lost
format: 2
title: N3RDz holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  name: Nerd
  code: verified
  code_url: https://etherscan.io/address/0x32c868f6318d6334b2250f323d914bc2239e4eee#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf4a08fdd3d76233b3c181b6f05985f908edcd505'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 69
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: code
  code: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  is: contract
  bytes: 16487
  says: this address runs its own 16,487 bytes of code, not a proxy
  for:
  - notes
- id: not-proxy
  storage: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not an upgradeable proxy
  for:
  - notes
- id: bysig-fn
  selector: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: bysig-body
  source: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  file: Nerd.sol
  lines:
  - 6964
  - 6971
  has: function delegateBySig(
  says: delegateBySig is defined here, taking the signature as v, r and s
  for:
  - evidence-1
  - what
- id: bysig-recover
  source: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  file: Nerd.sol
  line: 6989
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with the ECDSA precompile and never asks the signer's account
  for:
  - evidence-1
  - justification
  - what
- id: bysig-zero
  source: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  file: Nerd.sol
  lines:
  - 6990
  - 6993
  has: signatory != address(0),
  says: a recovery that returns no address is refused, so the call reverts for a signer with real code
  for:
  - action
  - what
- id: bysig-acts
  source: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  file: Nerd.sol
  line: 6999
  has: return _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
- id: delegate-body
  source: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  file: Nerd.sol
  lines:
  - 6951
  - 6953
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-acts
  source: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  file: Nerd.sol
  lines:
  - 7061
  - 7069
  has: _delegates[delegator] = delegatee;
  says: both entries run the same routine, which writes the delegator's own delegation
  for:
  - evidence-2
  - what
- id: symbol
  call: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  fn: symbol()(string)
  is: N3RDz
  says: the token at this address is N3RDz
  for:
  - what
- id: supply
  call: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  fn: totalSupply()(uint256)
  is: 21000000000000000000000
  says: '21,000 tokens exist at this address: it is in use'
  for:
  - notes
- id: lge-approver
  call: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  fn: lgeApprover()(address)
  is: '0x5050a8176e2c653defe25202f3ae179550124eb3'
  says: the stored presale approval key at the block
  for:
  - notes
- id: lge-window
  call: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  fn: liquidityGenerationOngoing()(bool)
  is: false
  says: the presale window is closed at the block
  for:
  - notes
- id: lge-start
  call: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  fn: contractStartTimestamp()(uint256)
  is: 1606415159
  says: the presale start is 2020-11-26, fixed at construction
  for:
  - notes
- id: lge-duration
  call: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  fn: LGE_DURATION()(uint256)
  is: 604800
  says: the presale lasts seven days, fixed at construction
  for:
  - notes
- id: lge-internal
  source: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  file: Nerd.sol
  lines:
  - 6329
  - 6335
  has: ) internal {
  says: initialSetup, which writes the approval key and the presale start, is internal
  for:
  - notes
- id: lge-write
  source: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  file: Nerd.sol
  line: 6363
  has: lgeApprover = _lgeApprover;
  says: the approval key is written only here, in initialSetup
  for:
  - notes
- id: ctor
  source: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  file: Nerd.sol
  line: 6879
  has: initialSetup(router, factory, _devFund, _lgePeriod, _lgeApprover);
  says: the constructor calls initialSetup once, so no function can replace the approval key later
  for:
  - notes
- id: lge-gate
  source: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  file: Nerd.sol
  lines:
  - 6512
  - 6524
  has: return contractStartTimestamp.add(LGE_DURATION) > block.timestamp;
  says: the presale window is the fixed start plus the fixed duration
  for:
  - notes
- id: register
  source: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  file: Nerd.sol
  lines:
  - 6384
  - 6391
  has: alreadyPlayGameUsers[msg.sender] = true;
  says: the approval signature only sets a flag
  for:
  - notes
- id: joined
  source: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  file: Nerd.sol
  lines:
  - 6380
  - 6382
  has: return ethContributed[_joiner] > 0 || alreadyPlayGameUsers[_joiner];
  says: that flag is read by isJoinedLGE
  for:
  - notes
- id: precond
  source: '0x32c868f6318d6334b2250f323d914bc2239e4eee'
  file: Nerd.sol
  lines:
  - 6578
  - 6584
  has: liquidityGenerationOngoing(),
  says: the presale functions require the presale window to be open
  for:
  - notes
- id: approver-code
  code: '0x5050a8176e2c653defe25202f3ae179550124eb3'
  is: empty
  says: the approval key's account has no code at the block
  for:
  - notes
- id: approver-nonce
  nonce: '0x5050a8176e2c653defe25202f3ae179550124eb3'
  is: 0
  says: the approval key has never sent a transaction, so it is presumed live
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-32c868f6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: N3RDz (Nerd) 0x32c868f6, verified source read at the block: the stored signer lgeApprover is written
    only in the internal initialSetup the constructor calls once, and the presale window it gates (contractStartTimestamp
    1,606,415,159 plus LGE_DURATION 604,800, both fixed at construction) is closed, so the row''s stored-key path
    cannot run and the root issue is not rotate-signer. The live signed path is delegateBySig, which recovers the
    holder''s own ECDSA signature beside the direct delegate(); a holder whose account takes real code loses delegateBySig
    and keeps delegate. The card is filed as PQ-19, INFORMATIONAL rather than the study''s LOW: only the signed
    route stops, by the holder''s own move to real code. The refuter re-read the presale window, the recovery and
    the delegate path, signed a delegation over the contract''s own digest and saw it accepted at the block, and
    agreed with no objection, including the move. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover and delegates the signer's votes with no ERC-1271 path, a signed delegation is accepted at the block, and the direct delegate does the same act."
  claims: "389bf11d6a2419e3030ce20102df7abd4d967ceacc42de9959785e2955df9db4"
related: []
---

## What happens

The N3RDz token lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. The direct delegate call still works, so nothing is locked.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x32c868f6318d6334b2250f323d914bc2239e4eee#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0x32c868f6318d6334b2250f323d914bc2239e4eee#code) delegates the caller's own votes without a signature, through the same routine.

## Reviewer notes

### Mechanism

delegateBySig (Nerd.sol 6964-7000) builds an EIP-712 digest from DOMAIN_TYPEHASH, name(), the chain id and this address, recovers the signer with ecrecover (6989), refuses a zero address (6990-6993), checks the signer's nonce (6994-6997) and expiry (6998), then calls _delegate(signatory, delegatee) (6999), which records that signer's own balance as its votes (7061-7069). delegate (6951-6953) calls the same _delegate with msg.sender, so the act stays open without a signature, and nothing in the contract's state stops delegateBySig: its only guards are the signature's own nonce and expiry. No ERC-1271 selector is in the 16,487-byte runtime code and no delegatecall is in it, so neither the holder's account nor an upgrade is ever asked. The other recovery, isApprovedBySignature (6366-6378), compares with lgeApprover, which only the internal initialSetup writes (6335, 6363) and the constructor calls once (6879); the presale window its signature gates compares contractStartTimestamp plus LGE_DURATION with now (6512-6524), both fixed at construction, so that window cannot reopen.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a holder with code: neither isValidSignature selector is in the runtime code, and delegateBySig has no branch on the signer's code (6964-7000).
- Ruled out: a key-rotation notice on the presale approval key, the row's original claim: lgeApprover is written only in the internal initialSetup (6329-6335, 6363) that the constructor calls once (6879), so no function replaces it, and the presale window its signature gates is closed for good (liquidityGenerationOngoing, 6512-6524, with contractStartTimestamp 1,606,415,159 and LGE_DURATION 604,800 both fixed at construction). registerLGE (6384-6391) still accepts that signature, but it only sets alreadyPlayGameUsers, which isJoinedLGE returns (6380-6382) and only the two presale functions read (6608-6610, 6640), both behind that closed window.
- Ruled out: a break on activation day with nobody migrating: the dossier records no replay for this code, and the source fixes no gas amount on either recovery; both are the ecrecover builtin, reached with the remaining gas in the runtime code.
- Ruled out: a second signed path left out: the source calls ecrecover at 6377 and 6989 only.
- Ruled out: an unused address or an unused copy: symbol() is N3RDz, totalSupply() is 21,000 tokens, the address got 69 calls in the 90 days to the block, and the study's family table lists this address alone.
- Ruled out: the presale approval key's holder: 0x5050a8176e2c653defe25202f3ae179550124eb3 has no code and has never sent a transaction, so its key is presumed live; the window it gates is closed regardless.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

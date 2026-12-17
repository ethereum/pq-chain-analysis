---
id: yfcentraltoken-f42f1aa6-signed-shortcut-lost
format: 2
title: YFCentral holders whose accounts take real code lose the signed delegate path
status: confirmed
severity: INFORMATIONAL
justification: A signatory loses the shortcut only by taking real code, nothing is locked, and the direct call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf42f1aa69834aee97683e74da3c0053f7986797c'
  name: YfcentralToken
  code: verified
  code_url: https://etherscan.io/address/0xf42f1aa69834aee97683e74da3c0053f7986797c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x73912a551f2a588652e0c2fc73d96f828e4d60cb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Tell the owner: holders whose accounts take real code lose delegateBySig if the token ever mints; a direct
  delegate call still works.'
evidence_level: source
checks:
- id: sig-path
  source: '0xf42f1aa69834aee97683e74da3c0053f7986797c'
  file: YfcentralToken.sol
  lines:
  - 916
  - 920
  has: return _delegate(signatory, delegatee);
  says: delegateBySig recovers the signatory with ECDSA and delegates for that signatory
  for:
  - evidence-1
  - what
- id: sig-zero-revert
  source: '0xf42f1aa69834aee97683e74da3c0053f7986797c'
  file: YfcentralToken.sol
  line: 917
  has: 'require(signatory != address(0), "YFCENTRAL::delegateBySig: invalid signature");'
  says: delegateBySig reverts unless ecrecover returned an address
  for:
  - evidence-1
  - justification
  - what
- id: delegate-direct
  source: '0xf42f1aa69834aee97683e74da3c0053f7986797c'
  file: YfcentralToken.sol
  lines:
  - 867
  - 868
  has: return _delegate(msg.sender, delegatee);
  says: delegate sets the caller's own delegate with no signature
  for:
  - evidence-2
  - justification
  - what
- id: mint-owner
  source: '0xf42f1aa69834aee97683e74da3c0053f7986797c'
  file: YfcentralToken.sol
  line: 806
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: only the owner can mint, so supply can return only through the owner key
  for:
  - action
  - what
- id: no-1271
  selector: '0xf42f1aa69834aee97683e74da3c0053f7986797c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no final ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0xf42f1aa69834aee97683e74da3c0053f7986797c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - notes
- id: supply
  call: '0xf42f1aa69834aee97683e74da3c0053f7986797c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block, so no account can hold any
  for:
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xf42f1aa69834aee97683e74da3c0053f7986797c'
  fn: owner()(address)
  is: '0x73912a551f2a588652e0c2fc73d96f828e4d60cb'
  says: an owner is set, so the owner-only mint is callable by this key
  for:
  - action
  - evidence-3
  - what
- id: owner-code
  code: '0x73912a551f2a588652e0c2fc73d96f828e4d60cb'
  is: empty
  says: the owner account holds no code
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x73912a551f2a588652e0c2fc73d96f828e4d60cb'
  min: 1
  says: the owner key has sent transactions, so it is not a fresh unused address
  for:
  - notes
- id: eip1967
  storage: '0xf42f1aa69834aee97683e74da3c0053f7986797c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: no proxy, no upgrade set'
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xf42f1aa6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The YFCentral token: its delegateBySig recovers the signatory with ECDSA and reverts for a signatory
    whose account takes real code (a live call with a ground-truth signature succeeds for an EOA while a zero recovery
    reverts with the token''s own message), while the direct delegate call keeps working; no ERC-1271 selector or
    second path in the code, and the builtin ecrecover forwards all gas, so no fixed-gas angle. PQ-19 (signed-shortcut-lost)
    re-rated LOW to INFORMATIONAL as a migration notice. Dormant, not closed: the token had zero supply at the block
    (no holder exists today) and mint is owner-only with the owner a live EOA (3 transactions), so only a mint by
    that key can bring the signed path back into use. whose stays empty (nothing held) and project unstated (the
    source names only the token, no team check). Author and refuter agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks in brief.md returned ok and the cited lines match: delegateBySig reverts on a zero signatory (917), the direct delegate call (867) remains, no ERC-1271 and no duplicate filed."
  claims: "7d0251fb32275f9e2904542d4dee7e479b27470e11276864f85db74b5bbe8842"
related: []
---

## What happens

The token sets a holder's voting delegate by direct call or through delegateBySig. A signatory whose account takes real code recovers as address zero, so delegateBySig reverts; the direct call still works, and an EIP-7702 delegation still recovers. No tokens exist at the block; the owner can mint.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xf42f1aa69834aee97683e74da3c0053f7986797c#code) recovers the signatory with ECDSA and reverts unless the recovery returns an address.
- [delegate](https://etherscan.io/address/0xf42f1aa69834aee97683e74da3c0053f7986797c#code) sets the caller's own delegate with no signature.
- [The token](https://etherscan.io/address/0xf42f1aa69834aee97683e74da3c0053f7986797c#readContract) has no supply at the block, and its owner account holds no code.

## Reviewer notes

### Mechanism

YfcentralToken is an OpenZeppelin 0.6 ERC20 with Compound-style voting checkpoints, copied from YAM. delegate (line 867) sets the caller's own delegate through _delegate. delegateBySig (lines 880-921) hashes the EIP-712 domain (the token name, the chain id, this address) with the Delegation struct, recovers the signatory with the ecrecover builtin, which forwards all remaining gas to the precompile, requires a non-zero signatory (line 917), the next nonce and an unexpired deadline, and delegates for the signatory (line 920). Under EIP-8151 a recovery whose account holds real code returns nothing, so the signatory is the zero address and line 917 reverts; an EIP-7702 delegation indicator still recovers. There is no ERC-1271 branch and no stored signer set: the recovered address is the delegator itself, beside the direct call. At block 26,438,999 totalSupply is 0, so no holder exists to lose the signed path; mint (line 806) is owner-only, owner() is an account without code that has sent three transactions, so minting can bring delegation back into use.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signatories with real code: delegateBySig has none, and neither isValidSignature selector is in the runtime code.
- Ruled out: a failure with nobody migrating: the ecrecover call is Solidity's builtin, which forwards all remaining gas to the precompile, so no fixed gas amount sits under the new recovery price.
- Ruled out: a stored or fixed signer compared with the recovery: the recovered address is not compared with anything, it becomes the delegator itself, so this is a signed shortcut beside a direct call, not a signer set.
- Ruled out: a signature another party holds and the contract checks later: delegateBySig acts at once on the signatory's own delegation, nothing is owed to anyone.
- Ruled out: the path closed for good: mint (line 806, owner-only) can create supply again, and owner() is an account without code that has sent transactions, so nothing here is dead.
- Ruled out: unused implementation code: the address is the token itself, not a proxy, and the dossier reads one copy with no dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

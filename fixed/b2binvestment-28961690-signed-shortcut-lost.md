---
id: b2binvestment-28961690-signed-shortcut-lost
format: 2
title: Vault maintainer loses signed relayed calls once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relayed call is lost, and only if the maintainer's account takes real code; direct
  calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28961690f7761f584898c2a6c9e720ff9f3db17b'
  name: B2bInvestment
  project: cenoa
  code: verified
  code_url: https://etherscan.io/address/0x6860062fd884036fe814b675fef5c449f6724d27#code
  proxy_of: '0x6860062fd884036fe814b675fef5c449f6724d27'
  copies: 4
  family: 8d33442811dde34f321bc2b72f70889f
  upgradeable: 'yes'
  admin: '0x5f07289a47447486df75353ffa9119913a27ee62'
value:
  usd: 8395
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the maintainer call maintain directly instead of by signed relay before its account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x6860062fd884036fe814b675fef5c449f6724d27'
  file: contracts/abstracts/NativeMetaTransaction.sol
  lines:
  - 109
  - 115
  has: _hashTypedDataV4(hashMetaTransaction(metaTx)).recover(
  says: verify recovers the signer with ECDSA and compares it with the named user
  for:
  - evidence-1
  - justification
  - what
- id: verify-call
  source: '0x6860062fd884036fe814b675fef5c449f6724d27'
  file: contracts/abstracts/NativeMetaTransaction.sol
  lines:
  - 57
  - 60
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: executeMetaTransaction requires the recovered signer to be userAddress
  for:
  - evidence-1
  - what
- id: relay-sender
  source: '0x6860062fd884036fe814b675fef5c449f6724d27'
  file: contracts/B2bInvestment.sol
  line: 535
  has: return NativeMetaTransaction.msgSender();
  says: the vault's sender is the relayed user on a self-call
  for:
  - justification
  - what
- id: checkrole
  source: '0x6860062fd884036fe814b675fef5c449f6724d27'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 104
  has: _checkRole(role, _msgSender());
  says: role checks use the relayed sender
  for:
  - what
- id: maintain-fn
  source: '0x6860062fd884036fe814b675fef5c449f6724d27'
  file: contracts/B2bInvestment.sol
  line: 154
  has: function maintain(MaintainInput memory maintainInput) external onlyRole(MAINTAIN_ROLE)
  says: maintain is an external function for maintainer role holders
  for:
  - action
  - evidence-2
  - what
- id: withdraw-investor
  source: '0x6860062fd884036fe814b675fef5c449f6724d27'
  file: contracts/B2bInvestment.sol
  line: 407
  has: if (_msgSender() != investor)
  says: withdraw is for the investor, by direct or relayed call
  for:
  - notes
- id: maintain-role
  call: '0x28961690f7761f584898c2a6c9e720ff9f3db17b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x27878d6fd2352e8c530d873016f67bb748d79859c781b7c2453cc2caffa896ff'
  - '0x24e1b1f4e9ef78cfb345c5c1096d1e45109b9ca4'
  is: true
  says: 0x24e1b1f4 holds the maintainer role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: maintainer-eoa
  code: '0x24e1b1f4e9ef78cfb345c5c1096d1e45109b9ca4'
  is: empty
  says: the maintainer account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: investor
  call: '0x28961690f7761f584898c2a6c9e720ff9f3db17b'
  fn: investor()(address)
  is: '0x5f07289a47447486DF75353ffA9119913a27eE62'
  says: the investor is the Safe 0x5f07289a
  for:
  - whose
- id: admin-role
  call: '0x28961690f7761f584898c2a6c9e720ff9f3db17b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x5f07289a47447486df75353ffa9119913a27ee62'
  is: true
  says: the same Safe holds the admin role
  for:
  - whose
- id: safe-version
  call: '0x5f07289a47447486df75353ffa9119913a27ee62'
  fn: VERSION()(string)
  is: 1.3.0
  says: the investor and admin is a Safe 1.3.0
  for:
  - notes
- id: owner-slot
  storage: '0x28961690f7761f584898c2a6c9e720ff9f3db17b'
  slot: '0xa70e4adad54efeb91debe9075288ce332b8d0038c41ef590e91504c8a8b5331f'
  is: '0x0000000000000000000000005f07289a47447486df75353ffa9119913a27ee62'
  says: the proxy owner is the same Safe
  for:
  - admin
  - upgradeable
  - whose
- id: upgrade-fn
  source: '0x28961690f7761f584898c2a6c9e720ff9f3db17b'
  file: contracts/CenoaCustomProxy.sol
  lines:
  - 77
  - 80
  has: function upgradeTo(address newImplementation) external onlyOwner
  says: the proxy owner can upgrade to a proposed implementation
  for:
  - admin
  - upgradeable
- id: team
  source: '0x28961690f7761f584898c2a6c9e720ff9f3db17b'
  file: contracts/CenoaCustomProxy.sol
  line: 11
  has: contract CenoaCustomProxy is Proxy
  says: the verified proxy source names Cenoa
  for:
  - project
- id: no-1271
  bytecode: '0x6860062fd884036fe814b675fef5c449f6724d27'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x6860062fd884036fe814b675fef5c449f6724d27'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: meta-nonce
  call: '0x28961690f7761f584898c2a6c9e720ff9f3db17b'
  fn: getNonce(address)(uint256)
  args:
  - '0x24e1b1f4e9ef78cfb345c5c1096d1e45109b9ca4'
  is: 0
  says: the maintainer has never used the relayed path
  for:
  - notes
- id: investor-is
  call: '0x28961690f7761f584898c2a6c9e720ff9f3db17b'
  fn: investor()(address)
  is: '0x5f07289a47447486DF75353ffA9119913a27eE62'
  says: the investor is the Safe 0x5f07289a
  for:
  - what
- id: investor-code
  code: '0x5f07289a47447486df75353ffa9119913a27ee62'
  is: contract
  says: the investor account has code
  for:
  - what
- id: safe-threshold
  call: '0x5f07289a47447486df75353ffa9119913a27ee62'
  fn: getThreshold()(uint256)
  is: 3
  says: the investor is a Safe that needs 3 owners; it has no key of its own
  for:
  - what
- id: last-calc
  call: '0x28961690f7761f584898c2a6c9e720ff9f3db17b'
  fn: lastInterestCalculationTime()(uint256)
  is: 1717059299
  says: no deposit or withdrawal accounting since 2024-05-30
  for:
  - what
- id: interest-end
  call: '0x28961690f7761f584898c2a6c9e720ff9f3db17b'
  fn: interestEndTime()(uint256)
  is: 1719640547
  says: the interest period ended on 2024-06-29
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-28961690, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the investor (also the admin) is a Safe with code, which cannot sign a relayed call;
    the card should say only the maintainer can act both ways, and that the investor and admin Safe acts by direct
    call; what-happens: the card should state that the vault looks idle, with no deposit or withdrawal since May
    2024 and its interest period ended in June 2024 (the card was edited after this answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). The Cenoa B2bInvestment vault accepts ECDSA-signed
    relayed calls (NativeMetaTransaction) beside direct calls. Its maintainer 0x24e1b1f4, an account without code,
    loses only the relayed way if it takes real code. Corrections by the reader, on both of the refuter''s objections:
    What happens now says only the maintainer has both ways, because the investor and admin is a Safe with code
    (threshold 3) that cannot sign; and that the vault looks idle, since its interest period ended (dates in the
    notes only). I added the refuter''s investor-is, investor-code, safe-threshold, last-calc and interest-end checks.
    Rating and action unchanged.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol:109-115) requires the ECDSA signer to equal userAddress; maintain (B2bInvestment.sol:154) stays open by direct call; maintainer 0x24e1b1f4 has no code"
  claims: "00a11af68debb13861c7802cf1208e48fdc7cf50781e52274b44dde61d8ea42c"
related: []
---

## What happens

The vault's maintainer can act by an ECDSA-signed relayed call or directly; its investor, a multi-owner Safe, acts only directly. The vault looks idle. The maintainer, an ordinary account, loses the relayed way if it takes real code; its direct call keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x6860062fd884036fe814b675fef5c449f6724d27#code) recovers the signer with ECDSA and requires it to be the user named in the call.
- [maintain](https://etherscan.io/address/0x6860062fd884036fe814b675fef5c449f6724d27#code) is open to holders of the maintainer role by a direct call; the account holding that role has no code.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 44-78) builds an EIP-712 hash over the user's nonce, address and call data, and verify (lines 100-117) requires the address that ECDSA recovers to equal the userAddress argument. The contract then calls itself with the user's address appended, and msgSender (lines 119-134), which B2bInvestment's _msgSender returns (line 535), reads that address. AccessControl's onlyRole checks use _msgSender (line 104), so maintain (MAINTAIN_ROLE, line 154) and the admin functions can be relayed this way, and withdraw checks _msgSender against investor (line 407). The same functions take a direct call from the role holder. At the block the investor, the admin roles and the proxy owner are a Safe 1.3.0 (code, 3 of 7), which cannot sign with ECDSA, so nothing changes for it. MAINTAIN_ROLE is also held by 0x24e1b1f4e9ef78cfb345c5c1096d1e45109b9ca4, an account without code (nonce 116), which the deployment transaction granted it. If that account takes real code, the recovery no longer returns it and its relayed calls fail; its direct calls work. Nothing is locked: no fund movement needs a signature. The vault looks idle: lastInterestCalculationTime is 1717059299 (2024-05-30) and interestEndTime 1719640547 (2024-06-29).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation code holds neither isValidSignature selector.
- Ruled out: a loss for the investor or admin: both are a Safe 1.3.0 with code, which cannot produce an ECDSA signature for its own address today.
- Ruled out: a gas amount fixed in code: the recovery is OpenZeppelin's ECDSA library, which calls the precompile with all remaining gas.
- Ruled out: use of the relayed path: getNonce is 0 for both the maintainer and the Safe at the block, so neither has used it.
- Ruled out: other role holders: only RoleGranted logs of the deployment block range were read; later grants were not scanned. hasRole is read at the block for the two named accounts.
- Ruled out: copies: the dossier counts four addresses with this code; this card covers only this proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

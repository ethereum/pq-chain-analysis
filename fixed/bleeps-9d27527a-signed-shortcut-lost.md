---
id: bleeps-9d27527a-signed-shortcut-lost
format: 2
title: Bleeps holders whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Signed vote delegation stops for an account with real code; the direct delegate call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d27527ada2cf29fbdab2973cfa243845a08bd3f'
  name: Bleeps
  code: verified
  code_url: https://etherscan.io/address/0x9d27527ada2cf29fbdab2973cfa243845a08bd3f#code
  copies: 1
  admin: '0x7773ae67403d2e30102a84c48cc939919c4c881c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Set the vote delegate with delegate() before moving the account to real code; delegateBySig then stops counting.
evidence_level: source
checks:
- id: sig
  source: '0x9d27527ada2cf29fbdab2973cfa243845a08bd3f'
  file: src/base/ERC721Checkpointable.sol
  line: 138
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: apply
  source: '0x9d27527ada2cf29fbdab2973cfa243845a08bd3f'
  file: src/base/ERC721Checkpointable.sol
  line: 142
  has: return _delegate(signatory, delegatee);
  says: the recovered address is the one whose votes are delegated
  for:
  - evidence-1
- id: todo
  source: '0x9d27527ada2cf29fbdab2973cfa243845a08bd3f'
  file: src/base/ERC721Checkpointable.sol
  line: 137
  has: TODO support smart contract wallet
  says: the code has no smart-contract-wallet path for delegateBySig
  for:
  - what
- id: direct
  source: '0x9d27527ada2cf29fbdab2973cfa243845a08bd3f'
  file: src/base/ERC721Checkpointable.sol
  lines:
  - 108
  - 110
  has: function delegate(address delegatee) public {
  says: delegate() sets the delegate for the caller with no signature
  for:
  - action
  - justification
  - what
- id: selector
  selector: '0x9d27527ada2cf29fbdab2973cfa243845a08bd3f'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the delegateBySig function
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
- who: r-9d27527a, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Bleeps holders whose accounts take real code lose delegation by signature. Bleeps lets a holder
    set a vote delegate with a signature (delegateBySig). The signature is recovered with ECDSA; the account is
    never asked through ERC-1271. A holder whose account takes real code loses it; an EIP-7702 delegation keeps
    working, and delegate() still works. Set the vote delegate with delegate() before moving the account to real
    code; delegateBySig then stops counting. INFORMATIONAL PQ-19 (confirmed), moved from the old entry. Refuter
    agree. Reader (overnight rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

Bleeps lets a holder set a vote delegate with a signature (delegateBySig). The signature is recovered with ECDSA; the account is never asked through ERC-1271. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working, and delegate() still works.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x9d27527ada2cf29fbdab2973cfa243845a08bd3f#code) recovers the signer with ecrecover and delegates for that address.

## Reviewer notes

### Mechanism

ERC721Checkpointable.delegateBySig (lines 122-143) builds the EIP-712 digest, calls ecrecover (line 138) and passes the recovered address to _delegate (line 142), with no branch for an account with code; a TODO at line 137 says smart-contract wallets are not supported. delegate(address) (line 108) does the same act for msg.sender. No stored signer is involved: the recovered address is the token holder's own, so this is a holder's signed shortcut, not a replaceable key. Checkpointing is still enabled at the block (the disabler address is set; disableTheUseOfCheckpoints zeroes it).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old claim of a replaceable signer key (setGuardian, setMinter): those set role addresses that never sign anything here; the only recovery compared to a signer is delegateBySig, which compares to the holder.
- Ruled out: permit and permitForAll: they use SignatureChecker.isValidSignatureNow, which asks a signer with code through ERC-1271 (SignatureChecker.sol lines 25-35), so they are not affected.
- Ruled out: a failure with nobody migrating: the code gives ecrecover no fixed gas amount, and the single call in the last 90 days is a safeTransferFrom, not a signature.
- Ruled out: use of delegateBySig: not known; event logs cannot be read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.

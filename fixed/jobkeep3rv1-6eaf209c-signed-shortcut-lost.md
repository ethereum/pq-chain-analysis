---
id: jobkeep3rv1-6eaf209c-signed-shortcut-lost
format: 2
title: JBK3R holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6eaf209c9198336ba3c17af7491d68051e351906'
  name: Jobkeep3rV1
  code: verified
  code_url: https://etherscan.io/address/0x6eaf209c9198336ba3c17af7491d68051e351906#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x6eaf209c9198336ba3c17af7491d68051e351906'
  file: Jobkeep3rV1.sol
  lines:
  - 1842
  - 1843
  has: address signatory = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA and requires a non-zero result
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x6eaf209c9198336ba3c17af7491d68051e351906'
  file: Jobkeep3rV1.sol
  line: 1844
  has: 'require(signatory == owner, "permit: unauthorized");'
  says: the recovered address must be the holder
  for:
  - evidence-1
- id: deleg-recover
  source: '0x6eaf209c9198336ba3c17af7491d68051e351906'
  file: Jobkeep3rV1.sol
  lines:
  - 789
  - 790
  has: 'require(signatory != address(0), "delegateBySig: sig");'
  says: delegateBySig recovers the signatory with ECDSA and requires a non-zero result
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x6eaf209c9198336ba3c17af7491d68051e351906'
  file: Jobkeep3rV1.sol
  lines:
  - 1803
  - 1804
  has: allowances[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0x6eaf209c9198336ba3c17af7491d68051e351906'
  file: Jobkeep3rV1.sol
  lines:
  - 762
  - 763
  has: _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x6eaf209c9198336ba3c17af7491d68051e351906'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6eaf209c9198336ba3c17af7491d68051e351906'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x6eaf209c9198336ba3c17af7491d68051e351906'
  fn: symbol()(string)
  is: JBK3R
  says: the token's symbol is JBK3R
  for:
  - what
- id: supply
  call: '0x6eaf209c9198336ba3c17af7491d68051e351906'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000'
  says: the token has a supply of 100,000 at this address
  for:
  - what
- id: gov-balance
  call: '0x6eaf209c9198336ba3c17af7491d68051e351906'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa36e447f9538cd72f9a0714d8818c9937b86d9b0'
  is: '40020000000000000000000'
  says: the governance address holds 40,020 JBK3R
  for:
  - notes
- id: gov
  call: '0x6eaf209c9198336ba3c17af7491d68051e351906'
  fn: governance()(address)
  is: '0xa36e447f9538cd72f9a0714d8818c9937b86d9b0'
  says: governance at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6eaf209c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: JBK3R permit and delegateBySig ECDSA-only, approve and delegate open; supply 100,000.
    LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: jobkeep3rv1-6eaf209c-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "f5984b82d1047f9a8032b757206c7ff0d3df0c70193e8f4a9dca46657f505e94"
related: []
---

## What happens

The JBK3R token lets a holder approve a spender by an ECDSA-signed permit or a direct approve, and delegate votes by delegateBySig or a direct delegate call. A holder whose account takes real code loses both signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6eaf209c9198336ba3c17af7491d68051e351906#code) and delegateBySig recover the signer with ECDSA and never ask the holder's account.
- [approve and delegate](https://etherscan.io/address/0x6eaf209c9198336ba3c17af7491d68051e351906#code) act for the caller itself without a signature.

## Reviewer notes

### Mechanism

permit (lines 1820-1849) hashes the owner's data with nonces[owner]++, recovers the signer with ecrecover (line 1842), requires it non-zero, equal to owner and the deadline not passed (lines 1843-1845), then sets the allowance. delegateBySig (lines 775-795) recovers the signatory (line 789), requires it non-zero, the nonce to match and the expiry not passed (lines 790-792), then delegates the signatory's votes. No pause flag, role or modifier guards either function. Under EIP-8151 ecrecover returns nothing for an account with real code, so both revert on the non-zero check; an EIP-7702 delegated account still recovers. approve (line 1803) and delegate (line 762) act for msg.sender with no signature. Neither ERC-1271 selector is in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the runtime code, and permit and delegateBySig have no such branch.
- Ruled out: another signed function: ecrecover appears only in delegateBySig (line 789) and permit (line 1842).
- Ruled out: an unused address: totalSupply() is 100,000 JBK3R (1e23 base units) at the block, and the governance address holds 40,020 of it.
- Ruled out: a rated issue beside this notice: the recovery is a plain ecrecover with all gas forwarded, no fixed gas amount; the dossier lists no replays and no transactions in the 90 days to the block.
- Ruled out: a pause or role on the signed paths: neither function has a modifier or a governance check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

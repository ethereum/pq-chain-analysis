---
id: t-cdf7028c-signed-shortcut-lost
format: 2
title: T token holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcuts stop for holders with real code; approve and delegate still work by direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdf7028ceab81fa0c6971208e83fa7872994bee5'
  name: T
  project: threshold-network
  label: 'Threshold Network: T Token'
  code: verified
  code_url: https://etherscan.io/address/0xcdf7028ceab81fa0c6971208e83fa7872994bee5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x87f005317692d05baa4193ab0c961c69e175f45f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 52031
impact: liveness
action: Tell holders to use approve and delegate directly, not permit or delegateBySig, once their accounts take
  real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xcdf7028ceab81fa0c6971208e83fa7872994bee5'
  file: '@thesis/solidity-contracts/contracts/token/ERC20WithPermit.sol'
  lines:
  - 150
  - 153
  has: recoveredAddress != address(0) && recoveredAddress == owner
  says: permit accepts the signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xcdf7028ceab81fa0c6971208e83fa7872994bee5'
  file: '@thesis/solidity-contracts/contracts/token/ERC20WithPermit.sol'
  line: 155
  has: _approve(owner, spender, amount);
  says: a valid permit sets the holder's own allowance
  for:
  - what
  - whose
- id: delegate-recover
  source: '0xcdf7028ceab81fa0c6971208e83fa7872994bee5'
  file: contracts/token/T.sol
  lines:
  - 81
  - 84
  has: recoveredAddress != address(0) && recoveredAddress == signatory
  says: delegateBySig accepts the signature only when ecrecover returns the signatory
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xcdf7028ceab81fa0c6971208e83fa7872994bee5'
  file: '@thesis/solidity-contracts/contracts/token/ERC20WithPermit.sol'
  line: 240
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  source: '0xcdf7028ceab81fa0c6971208e83fa7872994bee5'
  file: contracts/token/T.sol
  line: 93
  has: return delegate(msg.sender, delegatee);
  says: delegate(address) delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0xcdf7028ceab81fa0c6971208e83fa7872994bee5'
  file: contracts/token/T.sol
  line: 24
  has: Threshold Network T token
  says: the verified source names the Threshold Network
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cdf7028c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Threshold Network''s T token: permit and delegateBySig accept only an ECDSA match with no ERC-1271
    path; direct approve and delegate still work, so a holder whose account takes real code loses only the signed
    shortcuts. Kept as an INFORMATIONAL PQ-19 migration notice on verified source; project from the source line
    naming the Threshold Network T token. Not upgradeable; the owner cannot change the signature check. The refuter
    agreed; no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit and delegateBySig require ecrecover to return owner/signatory (ERC20WithPermit.sol:150-153, T.sol:81-84) while approve and delegate act for msg.sender: PQ-19 fits"
  claims: "bd1e25bc0a9a875fc9b297697aa2743855117da9f7cf136a71900d005e117fcc"
related: []
---

## What happens

The Threshold Network T token lets a holder approve a spender or delegate votes with an ECDSA signature (permit, delegateBySig). Once a holder's account takes real code, these signatures stop counting; an EIP-7702 delegation keeps working, and approve and delegate by direct call still work.

## Evidence

- [permit](https://etherscan.io/address/0xcdf7028ceab81fa0c6971208e83fa7872994bee5#code) approves only when ecrecover returns the owner; delegateBySig does the same for the signatory.
- [approve and delegate](https://etherscan.io/address/0xcdf7028ceab81fa0c6971208e83fa7872994bee5#code) act for msg.sender with no signature.

## Reviewer notes

### Mechanism

permit (ERC20WithPermit.sol, lines 112-156) builds the EIP-712 digest, recovers it with ecrecover and requires the result to equal owner before _approve(owner, spender, amount). delegateBySig (T.sol, lines 45-88) does the same with the signatory before delegate(signatory, delegatee). Under EIP-8151 ecrecover returns nothing for an account with real code, so both revert with 'Invalid signature' for such a holder. approve (lines 235-242) and delegate(address) (T.sol, lines 92-94) act for msg.sender with no signature, so the holder keeps both acts. The contract is not a proxy and has no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig have none (lines 150-154 and 81-85).
- Ruled out: breaks by itself: the replay of tx 0xe22bcead (a CoW settlement) passes under EIP-8151 alone and with a 7702 delegation; it reverts only with real code at the signer, and it bundles other signed steps (the CoW order), so it is not cited.
- Ruled out: fixed gas: ecrecover is called as a Solidity builtin with all gas; no constant gas amount.
- Ruled out: the owner (0x87f005317692d05baa4193ab0c961c69e175f45f) can only mint and recover misfunded tokens; it cannot change the signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: nexlum-580080a1-signed-shortcut-lost
format: 2
title: NEXLUM holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcuts stop for a holder who moves to real code; approve and delegate still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  name: NEXLUM
  code: verified
  code_url: https://etherscan.io/address/0x580080a1a55da9082af823c634a4d4c6154bd660#code
  copies: 3
  family: 4a80a96ca4f3db1d478189a9f5529431
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop working once their account takes real code; approve and
  delegate still work.
evidence_level: source
checks:
- id: name
  source: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  file: contracts/NEXLUM.sol
  line: 88
  has: contract NEXLUM is ERC20, ERC20Permit, ERC20Votes, IERC165, IERC1046 {
  says: the verified contract is named NEXLUM and inherits permit and votes
  for:
  - name
- id: src-recover
  source: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-owner
  source: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); } _approve(owner, spender, value);
  says: permit approves only when the recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: src-dbs
  source: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 153
  - 160
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: src-delegate
  source: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 134
  - 137
  has: address account = _msgSender(); _delegate(account, delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: src-approve
  source: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 134
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve lets the caller approve a spender without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: src-ecrecover
  source: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 fallback
  for:
  - evidence-3
  - what
- id: permit-ok
  call: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001cc438dd96e54aca23bd54b2ef33d5495a5a1c2543f07b470a350b1f4275f2636d2c3f4705be95dbaf4d26488eb2d5697a99052210d5b74b229db91944d850ce21'
  is: 0x
  says: a permit signed with ECDSA by test key 0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a for its own address is
    accepted
  for:
  - evidence-1
- id: permit-wrong
  call: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001cc438dd96e54aca23bd54b2ef33d5495a5a1c2543f07b470a350b1f4275f2636d2c3f4705be95dbaf4d26488eb2d5697a99052210d5b74b229db91944d850ce21'
  reverts_with: '0x4b800e46'
  says: 'the same signature with another owner reverts with ERC2612InvalidSigner: the recovered address must equal
    the owner'
  for:
  - evidence-1
- id: dbs-ok
  call: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001c9f043343ebb8267388d2335c454ef2fdee404abfd9405732b233e9a0cc74e3893aab5a1dba60a398d20168778f9fb001bbec4ea1b437e59207c28a63c2ce0f73'
  is: 0x
  says: delegateBySig with an ECDSA signature from the test key is accepted
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-3
  - what
- id: no-1271-shifted
  bytecode: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - action
  - evidence-3
  - what
- id: approve-direct
  call: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: true
  says: a holder can approve by a direct call without a signature
  for:
  - notes
- id: delegate-direct
  call: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: 0x
  says: a holder can delegate by a direct call without a signature
  for:
  - notes
- id: supply
  call: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: one billion NXL (18 decimals) exist, held by holders' accounts
  for:
  - what
- id: no-proxy
  storage: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: treasury
  call: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  fn: TREASURY()(address)
  is: '0x41a1b6c950cdAE487562141C1a63b55b59702CAa'
  says: the team's treasury address
  for:
  - whose
- id: treasury-balance
  call: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  fn: treasuryBalance()(uint256)
  is: '1000000000000000000000000000'
  says: the treasury holds the whole supply
  for:
  - whose
- id: distributed
  call: '0x580080a1a55da9082af823c634a4d4c6154bd660'
  fn: distributedSupply()(uint256)
  is: '0'
  says: no NXL has left the treasury
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-580080a1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the address holds $0 and the entire NXL supply is in the team''s TREASURY EOA (distributedSupply()
    is 0), so whose should be operator, not users (the card was edited after this answer)'
- who: reader-73, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NEXLUM (verified, OpenZeppelin 5.0.2 ERC20Permit and ERC20Votes): permit and delegateBySig recover
    the signer with ECDSA only, so a holder whose account takes real code loses both; direct approve and delegate
    still work. PQ-19, INFORMATIONAL, from source. The dossier was rebuilt after the code was verified and the card
    redone from source. The second refuter''s one objection was taken: whose is operator, since the team''s treasury
    account holds the whole supply and none has been distributed (checks added); the card was corrected after its
    refuter answered.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.sol 61-66 and Votes.sol 153-160 recover by ecrecover only; approve and delegate act for msg.sender; calls at the block confirm"
  claims: "f13a6383a291452e302a1d68bd9209af5b0dbbf0ec2afb38398fb9527dec1d2e"
related: []
---

## What happens

NEXLUM is a token whose holders can approve a spender with an ECDSA-signed permit and delegate votes with delegateBySig. A holder whose account takes real code loses both signed paths; an EIP-7702 delegation keeps them, and approve and delegate still work.

## Evidence

- [permit](https://etherscan.io/address/0x580080a1a55da9082af823c634a4d4c6154bd660#code) recovers the signer with ECDSA and approves only if it equals the owner.
- [delegateBySig](https://etherscan.io/address/0x580080a1a55da9082af823c634a4d4c6154bd660#code) delegates the votes of the ECDSA signer; approve and delegate need no signature.
- The [verified code](https://etherscan.io/address/0x580080a1a55da9082af823c634a4d4c6154bd660#code) calls the ecrecover precompile and never asks a holder's account through ERC-1271.

## Reviewer notes

### Mechanism

NEXLUM (OpenZeppelin 5.0.2 ERC20Permit and ERC20Votes) has two signed paths. permit (ERC20Permit.sol 44-67) recovers the signer with ECDSA.recover, reverts with ERC2612InvalidSigner unless it equals owner, then approves. delegateBySig (Votes.sol 142-161) recovers the signer, consumes its nonce and delegates the signer's votes. ECDSA.recover calls ecrecover (ECDSA.sol 142) and has no ERC-1271 fallback, so under EIP-8151 a holder whose account has real code recovers nothing and both paths revert; an EIP-7702 delegation still recovers. approve (ERC20.sol 132-135) and delegate (Votes.sol 134-137) act for msg.sender without a signature. Read-only calls at the block confirm: a test-key permit and delegateBySig succeed, and the same permit for another owner reverts with ERC2612InvalidSigner. The contract has no owner, proxy or upgrade function (source header, empty EIP-1967 slot, no upgradeTo selector).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the verified source has no isValidSignature call, and neither 0x1626ba7e nor 0x0b135d3f is in the runtime code.
- Ruled out: a lost right: approve and delegate called directly by the holder succeed at the block.
- Ruled out: a rated issue: the recovery forwards gas through GAS before STATICCALL (no fixed amount is pushed), and the dossier lists no replay that fails under EIP-8151.
- Ruled out: an upgrade path: the EIP-1967 implementation slot is empty and upgradeTo(address), upgradeToAndCall and owner() selectors are absent.
- Ruled out: copies: the dossier counts two more addresses in this code family; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

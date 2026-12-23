---
id: boringvault-669abe85-signed-shortcut-lost
format: 2
title: beatUSD holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1'
  name: BoringVault
  code: verified
  code_url: https://etherscan.io/address/0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1#code
  copies: 31
  family: 2155ee7947b2cf0419386c1a12c63252
  upgradeable: 'no'
  admin: '0x0000000000417626ef34d62c4dc189b021603f2f'
value:
  usd: 24247
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 116
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: match
  source: '0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares exist at the block
  for:
  - what
- id: supply-a
  call: '0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares at block 24,500,000
  at: 24500000
  for:
  - what
- id: supply-b
  call: '0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares at block 25,500,000
  at: 25500000
  for:
  - what
- id: supply-c
  call: '0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares at block 26,200,000
  at: 26200000
  for:
  - what
- id: supply-d
  call: '0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares at block 26,400,000
  at: 26400000
  for:
  - what
- id: name
  call: '0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1'
  fn: name()(string)
  is: Hyperbeat USD
  says: the token is Hyperbeat USD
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
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner match (ERC20.sol:130,154); no ERC-1271 selector in the code; direct approve (line 68) remains, as PQ-19 defines."
  claims: "1109c1b121770e2d7be2a153d26a34c33e044d79d084045d306821f2519576ce"
related: []
---

## What happens

Hyperbeat USD shares let a holder approve a spender by ECDSA permit or by a direct approve. No shares exist: the supply is zero, as at four earlier blocks. Once minted, a holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x669abe85f96a9e3b34723f7be9bc6f250abc0cc1#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solmate/src/tokens/ERC20.sol, line 116) recovers the signer on line 130; the recovered address must equal the holder (line 154) before the allowance is set. approve (line 68) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers. Same code as the filed copy; this address's share supply is zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 31 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code and permit has no such branch.
- Ruled out: a holder today: totalSupply() is 0 at the block and at four earlier blocks, so no one can lose permit until an authorised party mints shares; who may mint is not read (question).

### Questions

- Who holds the role to call enter (mint shares) through the authority 0x368b75a32db53332bd9916cf27272bf9696bcc45? Only event logs show it; the card says shares do not exist now.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

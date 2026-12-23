---
id: settledethxytoken-c52fafdc-signed-shortcut-lost
format: 2
title: SEXY token holders whose accounts take real code lose permit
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
  address: '0xc52fafdc900cb92ae01e6e4f8979af7f436e2eb2'
  name: SettledEthXYToken
  code: verified
  code_url: https://etherscan.io/address/0xc52fafdc900cb92ae01e6e4f8979af7f436e2eb2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1207
  basis: held
activity:
  txs_90d: 102
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xc52fafdc900cb92ae01e6e4f8979af7f436e2eb2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc52fafdc900cb92ae01e6e4f8979af7f436e2eb2'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: recover-permit
  source: '0xc52fafdc900cb92ae01e6e4f8979af7f436e2eb2'
  file: SettledEthXYToken.vy
  line: 124
  has: assert owner == ecrecover(hash, v, r, s)
  says: permit recovers the signer with ECDSA and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc52fafdc900cb92ae01e6e4f8979af7f436e2eb2'
  file: SettledEthXYToken.vy
  lines:
  - 48
  - 49
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc52fafdc900cb92ae01e6e4f8979af7f436e2eb2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc52fafdc900cb92ae01e6e4f8979af7f436e2eb2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xc52fafdc900cb92ae01e6e4f8979af7f436e2eb2'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c52fafdc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SEXY token holders whose accounts take real code lose permit. The SEXY token lets a holder approve
    a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code
    can no longer use permit; an EIP-7702 delegation keeps working. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost),
    impact liveness, whose None. Refuter: agree. Moved from the row''s PQ-17 (the minter is the dead address, so
    the minter-key notice is closed) to PQ-19.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover (line 124), no 1271 selector, direct approve at line 48 remains; matches PQ-19"
  claims: "8d6ab4c612aa761349c36101b2bcf7315d9b573d927636a9aab156b55e1e08fb"
related: []
---

## What happens

The SEXY token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc52fafdc900cb92ae01e6e4f8979af7f436e2eb2#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc52fafdc900cb92ae01e6e4f8979af7f436e2eb2#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (SettledEthXYToken.vy, line 106) builds its EIP-712 digest and requires owner == ecrecover(...) on line 124 before setting the allowance; it never calls the owner's account, and neither isValidSignature selector is in the bytecode. approve (line 48) sets the caller's own allowance. Under EIP-8151 the recovery returns no address for an account with real code, so its permit is refused; a delegated account still recovers. The row's old claim (a replaceable minter key) does not hold: mint_by_sig compares the recovered address with the stored minter, which is the dead address 0x...dEaD at the block, and set_minter and mint accept only that address as caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old rotate-the-minter-key notice (PQ-17): minter() is 0x000000000000000000000000000000000000dEaD at the block, so mint_by_sig can be satisfied by no signer and set_minter by no caller; no key can be rotated or lost (lines 43-45, 82, 146).
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the bytecode and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: the only other ecrecover in the source is mint_by_sig (line 146), whose minter is the dead address.
- Ruled out: an unused copy: totalSupply() is 1e26 base units at the block and the contract was called 102 times in the 90 days before it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

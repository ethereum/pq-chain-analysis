---
id: contract-c4e32be8-signed-shortcut-lost
format: 2
title: 'A token named Tether USDT: holders whose accounts take real code lose permit'
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4e32be80d4ff77b13a3882bb4a7179a31082469'
  code: bytecode
  code_url: https://etherscan.io/address/0xc4e32be80d4ff77b13a3882bb4a7179a31082469#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1bdf8beed7350beb5506d51dc50e536f1885c328'
value:
  usd: 39
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0xc4e32be80d4ff77b13a3882bb4a7179a31082469'
  fn: name()(string)
  is: Tether USDT
  says: the token's name is Tether USDT
  for:
  - what
- id: permit-fn
  selector: '0xc4e32be80d4ff77b13a3882bb4a7179a31082469'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xc4e32be80d4ff77b13a3882bb4a7179a31082469'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc4e32be80d4ff77b13a3882bb4a7179a31082469'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc4e32be80d4ff77b13a3882bb4a7179a31082469'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-rev
  call: '0xc4e32be80d4ff77b13a3882bb4a7179a31082469'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x3404ecdd6a705b0c39a22b30340e0d07be67b559'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 115792089237316195423570985008687907853269984665640564039457584007913129639935
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46000000000000000000000000a20950b73fe5bcf4fe6987c7bed0dbb1fae4bda80000000000000000000000003404ecdd6a705b0c39a22b30340e0d07be67b559'
  says: a bad signature recovers an address and the call reverts naming it and the holder it must equal
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xc4e32be80d4ff77b13a3882bb4a7179a31082469'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  from: '0x3404ecdd6a705b0c39a22b30340e0d07be67b559'
  is: true
  says: a holder's own approve call succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c4e32be8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified standalone token naming itself Tether USDT: permit recovers with ECDSA and requires
    the owner, no ERC-1271 path; approve does the same act by a direct call, so PQ-19, re-rated from the old LOW
    to INFORMATIONAL; a candidate. whose stays empty (nothing shows whose the 39 USDT it holds are). The refuter
    agreed. The dossier names no other copy.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-rev shows ERC2612InvalidSigner(recovered, owner) from ECDSA recovery, no 1271 selectors, and approve-call succeeds unsigned; paused() is false; no other card."
  claims: "3ed01aee4aa8aa10c1af4a6785dfbcb83264744ced7bffa83d892606e7fb2b1b"
related: []
---

## What happens

The token, named Tether USDT, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc4e32be80d4ff77b13a3882bb4a7179a31082469#code) with a bad signature reverts naming the address it recovered and the holder it must equal; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc4e32be80d4ff77b13a3882bb4a7179a31082469#code) called by a holder succeeds with no signature.

## Reviewer notes

### Mechanism

The code is not verified. permit(owner, spender, value, deadline, v, r, s) with an unexpired deadline and a garbage signature reverts with ERC2612InvalidSigner(recovered, owner) (selector 0x4b800e46): the signer is recovered with ECDSA and compared with the holder argument. Neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, so a holder with code is never asked. approve(spender, value) called by a holder succeeds with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so its permit is refused; a delegated account still recovers. The token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the code.
- Ruled out: a gas fixed in the code for the recovery: the scan found one recovery site with no constant gas, so the card is a notice only.
- Ruled out: a transaction that fails under the change with nobody migrating: no call to this address in the 90 days to the block, so no replay exists.
- Ruled out: the paused or blacklist state blocking approve: paused() is false and the largest holder is not blacklisted at the block; approve from that holder succeeds.
- Ruled out: the 39 dollars of USDT the token contract holds: not a permit matter; no check here shows whose it is, so whose is left empty.

### Questions

- The code is unverified, so the compare of the recovered address with the holder is read from the revert, not from source; a second reading of the code would confirm it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

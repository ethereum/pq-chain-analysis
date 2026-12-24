---
id: contract-5fe5b545-fixed-signer
format: 2
title: NFTCup2022 giveaway coupons stop working if its fixed signer takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5fe5b545d9f44eb19dd6f589e3e6adca597ce12b'
  code: bytecode
  code_url: https://etherscan.io/address/0x5fe5b545d9f44eb19dd6f589e3e6adca597ce12b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x956bb027149ce08f430a56f7a7a6af4d8b28abbc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x5fe5b545d9f44eb19dd6f589e3e6adca597ce12b'
  has: 7745434453413a20696e76616c6964207369676e617475726560401b60448201526064016107d7565b6001600160a01b03167364c28c9f8854fde4672909c93260e333b37932b914
  says: after the ECDSA recovery the code compares the recovered address with the constant 0x64c28c9f…32b9 (PUSH20
    then EQ)
  for:
  - evidence-1
  - justification
  - what
- id: coupon
  call: '0x5fe5b545d9f44eb19dd6f589e3e6adca597ce12b'
  data: '0xca8ee3e7000000000000000000000000000000000000000000000000000000000000000179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid coupon
  says: the giveaway mint with a coupon signed by another key reverts with Invalid coupon
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: signer
  call: '0x5fe5b545d9f44eb19dd6f589e3e6adca597ce12b'
  data: '0x02a786ef'
  is: '0x00000000000000000000000064c28c9f8854fde4672909c93260e333b37932b9'
  says: the contract reports 0x64c28c9f…32b9 as its signer
  for:
  - evidence-1
  - justification
  - what
- id: cap
  bytecode: '0x5fe5b545d9f44eb19dd6f589e3e6adca597ce12b'
  has: 457863656564732074686520726573657276656420737570706c79206f662067
  says: the code holds the revert text Exceeds the reserved supply of giveaway
  for:
  - what
- id: signer-code
  code: '0x64c28c9f8854fde4672909c93260e333b37932b9'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x64c28c9f8854fde4672909c93260e333b37932b9'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: no1271
  selector: '0x5fe5b545d9f44eb19dd6f589e3e6adca597ce12b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 path for a signer with code
  for:
  - what
- id: supply
  call: '0x5fe5b545d9f44eb19dd6f589e3e6adca597ce12b'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token has been minted
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5fe5b545d9f44eb19dd6f589e3e6adca597ce12b'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: paused
  call: '0x5fe5b545d9f44eb19dd6f589e3e6adca597ce12b'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-5fe5b545, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFTCup2022: the 100-token giveaway mint accepts only coupons recovered to a constant
    signer 0x64c2...32b9 (no code, nonce 0), with no setter and no ERC-1271. Re-rated MEDIUM to INFORMATIONAL, PQ-17
    (a migration notice). The old note described other code. The action is empty because who holds the key is not
    established (an open question). Refuter agreed; no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified NFTCup2022: the 100-token giveaway mint accepts only coupons recovered to a constant signer 0x64c2...32b9 (no code, nonce 0), with no setter and no ERC-1271. Re-rated MEDIUM to INFORMATI..."
  claims: "ce15f86587f90c3bf800db7aa4b0352bc2e0a8611326378752a996388721be79"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "2b315214d6d5c505ba4ff1d5e8ca302c3c7180e19c6117d08293a848ddc08586"
related: []
---

## What happens

NFTCup2022 mints up to 100 giveaway tokens to callers with a coupon signed by one key fixed in the code; nothing can replace it. If that key's account takes real code, every coupon fails and claimants cannot make it vouch; a 7702 delegation still works. No token is minted yet; it holds nothing.

## Evidence

- The [contract's code](https://etherscan.io/address/0x5fe5b545d9f44eb19dd6f589e3e6adca597ce12b#code) compares the recovered signer with the constant 0x64c28c9f…32b9 and reverts with "Invalid coupon" otherwise.

## Reviewer notes

### Mechanism

Selector 0xca8ee3e7 (uint8, then a coupon r, s, v) jumps to 0x0f48: it hashes abi.encode(coupon type 0, msg.sender), then the routine at 0x18da calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x1935), reverts "ECDSA: invalid signature" on a zero result, and returns recovered == 0x64c28c9f8854fde4672909c93260e333b37932b9, a PUSH20 constant at 0x19af. A false result reverts "Invalid coupon". Then a per-caller claimed flag (slot 0x0e mapping, "Coupon already claimed") and a cap of 100 on slot 0x0d ("Exceeds the reserved supply of giveaway") apply before the mint. The signer is not in storage, there is no setter, and the code has no DELEGATECALL or upgrade selector, so only a new deployment changes the key. The view 0x02a786ef returns the same constant. Amended text: claimants send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a signature another party already acted on: a coupon is checked in the same call that mints, so it is a notice, not a rated finding.
- Ruled out: a closed path: paused() is false and the giveaway counter (slot 0x0d) is 0, so the coupon mint is open at the block; the paid mintPlayer path takes no coupon (read from the decompiled code only, not on the card).
- Ruled out: the signer already having code: 0x64c28c9f8854fde4672909c93260e333b37932b9 has no code and nonce 0 at the block.

### Questions

- Who holds the coupon signer key 0x64c28c9f8854fde4672909c93260e333b37932b9 (it has never sent a transaction)? The action is left empty until that is known.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).

---
id: solverpaymaster-24561a63-rotate-signer-before-migrating
format: 2
title: Solver paymaster signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Collateral requests stop passing if the signer's account takes real code; the owner can replace the
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24561a639089126addae7c63c66df668404f94fa'
  name: SolverPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x24561a639089126addae7c63c66df668404f94fa#code
  copies: 2
  family: df9c4c2a8aa98e548177db89c2756f75
  upgradeable: 'no'
  admin: '0x56d0573c786d3dbad5669f6ded961031ad5badd9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the owner add a new signer with setSigner, and remove the old one, before the current signer's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x24561a639089126addae7c63c66df668404f94fa'
  file: contracts/paymaster/SolverPaymaster.sol
  line: 129
  has: address solver = ECDSA.recover(
  says: the signer is recovered from the signed hash with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: issigner
  source: '0x24561a639089126addae7c63c66df668404f94fa'
  file: contracts/paymaster/SolverPaymaster.sol
  line: 134
  has: if (!isSigner[solver]) revert InvalidSigner(solver);
  says: the recovered address must be in the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x24561a639089126addae7c63c66df668404f94fa'
  file: contracts/paymaster/SolverPaymaster.sol
  lines:
  - 85
  - 92
  has: function setSigner(address signer, bool status) external onlyOwner
  says: the owner can add or remove a signer
  for:
  - action
  - justification
- id: owner
  call: '0x24561a639089126addae7c63c66df668404f94fa'
  fn: owner()(address)
  is: '0x56d0573C786d3DBAd5669F6deD961031AD5baDD9'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-code
  code: '0x56d0573c786d3dbad5669f6ded961031ad5badd9'
  is: empty
  says: the owner is an account with no code, so it can call setSigner
  for:
  - action
- id: signer-set
  call: '0x24561a639089126addae7c63c66df668404f94fa'
  fn: isSigner(address)(bool)
  args:
  - '0x69de80984aefe2010daef7b027c50796447ca4aa'
  is: 'true'
  says: this address is a signer at the block
  for:
  - justification
  - what
- id: signer-code
  code: '0x69de80984aefe2010daef7b027c50796447ca4aa'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x24561a639089126addae7c63c66df668404f94fa'
  is: 0
  says: the paymaster holds no ETH at the block
  for:
  - what
- id: eth-earlier
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x24561a639089126addae7c63c66df668404f94fa'
  at: 25000000
  is: 0
  says: the paymaster held no ETH 1.4 million blocks earlier
  for:
  - what
- id: signer-earlier
  call: '0x24561a639089126addae7c63c66df668404f94fa'
  fn: isSigner(address)(bool)
  args:
  - '0x69de80984aefe2010daef7b027c50796447ca4aa'
  at: 25000000
  is: 'true'
  says: the same signer was set 1.4 million blocks earlier
  for:
  - what
- id: usdc-zero
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x24561a639089126addae7c63c66df668404f94fa'
  is: 0
  says: the paymaster holds no USDC
  for:
  - what
- id: weth-zero
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x24561a639089126addae7c63c66df668404f94fa'
  is: 0
  says: the paymaster holds no WETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-24561a63, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: owner can pay the same collateral by direct withdrawToken/transferNativeValue, so PQ-19
    (not PQ-17) per precedent; what-3: says only no ETH; the card should say the paymaster holds nothing (no ETH,
    USDC, USDT or WETH) and is dormant (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Solver paymaster signer must be replaced before its account takes real code. The solver paymaster
    pays collateral to a smart account when a stored signer''s ECDSA signature approves the request. The signer
    is a plain account; with real code its signatures stop counting (7702 keeps working). It held no ETH at block
    25M, with the same signer, and holds no USDC or WETH. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating),
    impact liveness, whose None. Refuter: disagree. Idleness wording extended with the refuter''s USDC and WETH
    checks. Kept PQ-17 against the refuter: the owner''s withdrawToken is another party''s act, not the signer''s
    (tools/verify_card.md: an owner''s withdrawal does not replace a signed path that others take with an operator''s
    signature).'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferCollateral recovers with ECDSA (SolverPaymaster.sol:129) and requires isSigner[solver] (134); owner EOA can rotate via setSigner (85-92); checks pass."
  claims: "90926b5618d33635d822f64df71845855a6c7b222d99ca71383f2f9987b459ae"
related: []
---

## What happens

The solver paymaster pays collateral to a smart account when a stored signer's ECDSA signature approves the request. The signer is a plain account; with real code its signatures stop counting (7702 keeps working). It held no ETH at block 25M, with the same signer, and holds no USDC or WETH.

## Evidence

- [transferCollateral](https://etherscan.io/address/0x24561a639089126addae7c63c66df668404f94fa#code) recovers the signer with ECDSA and requires isSigner[solver].

## Reviewer notes

### Mechanism

transferCollateral (SolverPaymaster.sol 113-153) requires msg.sender to be the smartAccount named in the signed request, recovers the signer from the signed hash with OpenZeppelin ECDSA.recover (library v5.1.0, ECDSA only, no ERC-1271 fallback) and requires isSigner[solver]. setSigner (onlyOwner, lines 85-92) adds or removes signers; the owner is an EOA (no code). The SetSigner event for 0x69de80984aefe2010daef7b027c50796447ca4aa is in tx 0xb4fa45ad7ac7a138b001711e196d4b92782756fe860a143c74f6acd3b0a48599 (block 22442909), sent by the owner; isSigner is still true at the pinned block and the signer has no code. Other signers may have been added later (only the 2,000 blocks after creation were read). The owner's direct paths (withdrawToken, transferNativeValue) move funds but are not the signed act (collateral sent to a solver's smart account), so this is PQ-17, not PQ-19.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: transferCollateral calls ECDSA.recover only (lines 129-132); OpenZeppelin ECDSA v5.1.0 has no ERC-1271 fallback.
- Ruled out: an owner function that does the same act without a signature: withdrawToken and transferNativeValue send funds to a receiver the owner chooses, not collateral to a solver's smart account.
- Ruled out: use: no transaction history was read for this address (the dossier has no use leads), so the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

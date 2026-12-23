---
id: contract-70b7c919-fixed-signer
format: 2
title: NFT coupon claims stop if the coupon signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70b7c91980cc44e2e3a7a3be28f8603815cc3b8e'
  code: bytecode
  code_url: https://etherscan.io/address/0x70b7c91980cc44e2e3a7a3be28f8603815cc3b8e#code
  copies: 2
  family: 4d9580b703f3183b08a1b8db5c153511
  upgradeable: 'no'
  admin: '0xa95fc390f5cc8feb712b86cb693b2bbfdac35c00'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the coupon signer's account free of real code while coupons are redeemed; only a new deployment can
  change the signer.
evidence_level: bytecode
checks:
- id: signer
  bytecode: '0x70b7c91980cc44e2e3a7a3be28f8603815cc3b8e'
  has: 7f000000000000000000000000fb4c5a218552f77793aa49d482b8fba529eca2786001600160a01b0316816001600160a01b031614
  says: the recovered address is compared with the fixed address 0xfb4c5a218552f77793aa49d482b8fba529eca278 pushed
    from the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: coupon-open
  call: '0x70b7c91980cc44e2e3a7a3be28f8603815cc3b8e'
  data: '0x7ef673f20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817982222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid coupon
  says: a coupon claim by anyone passes the pause and supply checks and is refused only because the recovered signer
    is not the fixed one
  for:
  - justification
  - notes
  - what
- id: not-paused
  call: '0x70b7c91980cc44e2e3a7a3be28f8603815cc3b8e'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: minted
  call: '0x70b7c91980cc44e2e3a7a3be28f8603815cc3b8e'
  fn: tokenCount()(uint256)
  is: 0
  says: no token has been minted
  for:
  - what
- id: signer-eoa
  code: '0xfb4c5a218552f77793aa49d482b8fba529eca278'
  is: empty
  says: the coupon signer has no code at the block
  for:
  - what
- id: no-proxy
  storage: '0x70b7c91980cc44e2e3a7a3be28f8603815cc3b8e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - evidence-1
  - justification
- id: no-upgrade
  selector: '0x70b7c91980cc44e2e3a7a3be28f8603815cc3b8e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-1
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x70b7c91980cc44e2e3a7a3be28f8603815cc3b8e'
  is: 0
  says: the contract holds no ETH
  for:
  - justification
- id: presale-closed
  call: '0x70b7c91980cc44e2e3a7a3be28f8603815cc3b8e'
  fn: phase()(uint8)
  is: 2
  says: the sale is in phase 2, past the presale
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
- who: r-70b7c919, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Unicorn Wonderland UniPass NFT: the open coupon claim (0x7ef673f2) recovers with full
    gas and compares with the constant 0xfb4c5a21... (nonce 0), no setter, no ERC-1271, no proxy; presale already
    closed (phase 2), nothing minted. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). Refuter agreed;
    no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified Unicorn Wonderland UniPass NFT: the open coupon claim (0x7ef673f2) recovers with full gas and compares with the constant 0xfb4c5a21... (nonce 0), no setter, no ERC-1271, no proxy; presal..."
  claims: "0ead60012ed51238dd52ee5e66ec9eebec064c58f53367d872c345fb672949d2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "3b33a7a2fd04c40a15eb7915a01e841b1e40e13ae2d6b8b61ac6c46e79242113"
related: []
---

## What happens

This NFT contract mints tokens to a caller who presents a coupon signed by one key written into its code. The coupon claim is open and nothing is minted yet. If that key's account takes real code, every coupon fails. Claimants cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [deployed code](https://etherscan.io/address/0x70b7c91980cc44e2e3a7a3be28f8603815cc3b8e#code) compares the recovered coupon signer with a fixed address and has no proxy or upgrade function.

## Reviewer notes

### Mechanism

Selector 0x7ef673f2 (nonpayable; args amount, allotted, coupon (r, s, v)) checks paused (slot 6), available supply, then hashes (type, allotted, msg.sender) and calls the routine at 0x2712. That routine calls ecrecover via STATICCALL with all gas, reverts 'ECDSA: invalid signature' on zero, and returns whether the result equals the immutable 0xfb4c5a218552f77793aa49d482b8fba529eca278 (PUSH32 at 0x27e3); a mismatch reverts 'Invalid coupon'. It then checks addressToMints[msg.sender] + amount <= allotted and mints. mintPresale (0xcd923b84) uses the same routine but also requires phase == 1; the phase is 2, so only the coupon claim is open. The signer address appears once in the code and no function writes it. Amended text: claimants send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the routine at 0x2712 only compares the ecrecover result with the fixed address.
- Ruled out: a closed path: a test call of the coupon claim from 0x...dEaD at the block passes the pause and supply checks and reverts only with 'Invalid coupon'.
- Ruled out: a gas finding: the recovery forwards all gas (GAS STATICCALL), so EIP-8151 by itself breaks nothing.
- Ruled out: presale minting (mintPresale) is closed at the block: phase() is 2 and the call reverts 'Presale event is not active'. The public mint at 2.5 ETH is a paid path, not a coupon claim.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).

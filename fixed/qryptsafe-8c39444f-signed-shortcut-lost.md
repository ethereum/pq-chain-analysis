---
id: qryptsafe-8c39444f-signed-shortcut-lost
format: 2
title: QryptSafe owner's vouchers stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code; it can still pay and reclaim by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c39444f1c6e4b7b9639f4325765c8426b4d1cd1'
  name: QryptSafe
  code: verified
  code_url: https://etherscan.io/address/0x9e73602079fcbb918d22a7a8b57c2d99f5d701b4#code
  proxy_of: '0x9e73602079fcbb918d22a7a8b57c2d99f5d701b4'
  copies: 14
  family: c514b39734ebe1a90f74c7bdde1c70d0
  upgradeable: 'no'
  admin: '0x6343f99abd188bc34063a2f6bf6713b843eeaa18'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Redeem or reclaim open vouchers and pay recipients by direct transfer before moving the vault owner's account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9e73602079fcbb918d22a7a8b57c2d99f5d701b4'
  file: QryptSafe.sol
  lines:
  - 1954
  - 1955
  has: require(signer == owner, "Sig not from vault owner");
  says: a voucher counts only if its ECDSA signer is the vault owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: reclaim
  source: '0x9e73602079fcbb918d22a7a8b57c2d99f5d701b4'
  file: QryptSafe.sol
  lines:
  - 1902
  - 1913
  has: airBags[token] = 0;
  says: the owner empties the voucher budget of a token and gets it back as its own balance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: finalize
  source: '0x9e73602079fcbb918d22a7a8b57c2d99f5d701b4'
  file: QryptSafe.sol
  lines:
  - 1837
  - 1863
  has: IERC20(tokenAddress).safeTransfer(to, amount);
  says: the owner pays any recipient by direct call
  for:
  - action
  - justification
  - what
- id: onlyowner
  source: '0x9e73602079fcbb918d22a7a8b57c2d99f5d701b4'
  file: QryptSafe.sol
  line: 1726
  has: require(msg.sender == owner, "Not vault owner");
  says: owner functions check the caller, not a signature
  for:
  - evidence-2
  - justification
  - what
- id: unqrypt
  source: '0x9e73602079fcbb918d22a7a8b57c2d99f5d701b4'
  file: QryptSafe.sol
  line: 1816
  has: IERC20(tokenAddress).safeTransfer(owner, amount);
  says: 'withdrawals go to the owner: the tokens are the owner''s'
  for:
  - whose
- id: owner
  call: '0x8c39444f1c6e4b7b9639f4325765c8426b4d1cd1'
  fn: owner()(address)
  is: '0x6343f99abd188bc34063a2f6bf6713b843eeaa18'
  says: the vault's owner
  for:
  - whose
- id: owner-eoa
  code: '0x6343f99abd188bc34063a2f6bf6713b843eeaa18'
  is: empty
  says: the owner has no code at the block
  for:
  - justification
- id: airbags
  call: '0x8c39444f1c6e4b7b9639f4325765c8426b4d1cd1'
  fn: getAirBags(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: no USDC is set aside for vouchers
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8c39444f1c6e4b7b9639f4325765c8426b4d1cd1'
  is: 1000000
  says: the vault holds 1 USDC
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-8c39444f, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: QryptSafe vault proxy: the owner signs offline QryptAir vouchers that a recipient redeems later
    with claimAirVoucher, but the owner can take back the voucher budget with reclaimOffToken and pay anyone by
    finalizeTransfer, both direct calls, so a recipient holds nothing the signer cannot take back: not PQ-15. Moved
    to signed-shortcut-lost, INFORMATIONAL (PQ-19). Holds 1 USDC, nothing set aside, no calls in the 90 days. Refuter
    agreed with no objection.'
related: []
---

## What happens

The vault's owner signs vouchers that let a recipient take tokens set aside in the vault; the vault checks each with ECDSA against its owner. If the owner's account takes real code, its vouchers stop working; an EIP-7702 delegation keeps working. The owner still pays and reclaims by direct call.

## Evidence

- [claimAirVoucher](https://etherscan.io/address/0x9e73602079fcbb918d22a7a8b57c2d99f5d701b4#code) requires the ECDSA signer to be the vault's owner.
- [reclaimOffToken](https://etherscan.io/address/0x9e73602079fcbb918d22a7a8b57c2d99f5d701b4#code) lets the owner take back set-aside tokens by direct call; none are set aside for USDC now.

## Reviewer notes

### Mechanism

The address is a clone of QryptSafe. claimAirVoucher (lines 1920-1963) rebuilds an EIP-712 voucher digest, recovers it with OpenZeppelin ECDSA and requires the signer to equal the stored owner, then pays the recipient from airBags. The owner is set once in initialize (lines 1735-1740); no function changes it. The owner can, by direct calls checked on msg.sender, take back the airBags budget (reclaimOffToken, lines 1902-1917) and pay any recipient (finalizeTransfer, lines 1837-1867), so a voucher's recipient never holds anything the owner cannot take back. Under EIP-8151 an owner whose account has real code makes its vouchers fail, while its direct calls keep working. At the block the owner is an account without code (nonce 41), the vault holds 1 USDC and has no USDC set aside for vouchers.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: A rated finding for a relied-on voucher: the owner can already reclaim the set-aside tokens by direct call (lines 1902-1917), so migrating adds nothing for the recipient.
- Ruled out: An ERC-1271 path for an owner with code: claimAirVoucher has none (lines 1954-1955).
- Ruled out: Other copies of this code: this card is about this address's own owner and holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.

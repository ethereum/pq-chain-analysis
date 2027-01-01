---
id: usdcescrow-ad21686d-withdrawal-signer
format: 2
title: "One forged key pays out all USDC in this escrow, and the check can't change"
status: candidate
severity: CRITICAL
justification: "One forged signature takes the pool; the code can't change, and its admin can only name another key of the same kind."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-31
block: 26752100
contract:
  address: "0xad21686d1820db593aa1ac6c15f5a336e8e4b961"
  name: "USDCEscrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xad21686d1820db593aa1ac6c15f5a336e8e4b961#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 547
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Pay every user out and close the escrow; open a new one whose claim check takes post-quantum signatures."
evidence_level: executed
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: signer
  call: "0xad21686d1820db593aa1ac6c15f5a336e8e4b961"
  fn: "claimSigner()(address)"
  is: "0x958df8e683b05140eb97999a5b00be0ff06ef976"
  says: "one account signs every claim"
  for: [what, evidence-1]
- id: signer-key
  code: "0x958df8e683b05140eb97999a5b00be0ff06ef976"
  is: empty
  says: "it has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: takes-all
  call: "0xad21686d1820db593aa1ac6c15f5a336e8e4b961"
  data: "0x1847237c0000000000000000000000004f3afea6905a64d2018c4a392aeb234527df51db00000000000000000000000000000000000000000000000000000000209f130000000000000000000000000000000000000000000000000000000000ffffffff999999999999999999999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041a1148b9d96d31c7a97286d894804cf4ca260f3ca9fcf1bd0680348210c47cad15627ef30d596caa1a5b7b13057d77f88cad47b299775eb2b6eff3db9ccf0b5a51c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x4f3afea6905a64d2018c4a392aeb234527df51db"
  override:
    "0xad21686d1820db593aa1ac6c15f5a336e8e4b961":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x0000000000000000000000000e13fff9a3821b7a5aba2f016d131bc6a5c66f48"
  is: "0x"
  says: "with a claim signed by a test key in the signer's place, a user takes the whole balance"
  for: [what, evidence-2, justification]
- id: wrong-key
  call: "0xad21686d1820db593aa1ac6c15f5a336e8e4b961"
  data: "0x1847237c0000000000000000000000004f3afea6905a64d2018c4a392aeb234527df51db00000000000000000000000000000000000000000000000000000000209f130000000000000000000000000000000000000000000000000000000000ffffffff999999999999999999999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041a1148b9d96d31c7a97286d894804cf4ca260f3ca9fcf1bd0680348210c47cad15627ef30d596caa1a5b7b13057d77f88cad47b299775eb2b6eff3db9ccf0b5a51c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x4f3afea6905a64d2018c4a392aeb234527df51db"
  reverts: true
  says: "the same claim is refused while the real signer is in place"
  for: [evidence-2, notes]
- id: stranger
  call: "0xad21686d1820db593aa1ac6c15f5a336e8e4b961"
  data: "0x1847237c0000000000000000000000004f3afea6905a64d2018c4a392aeb234527df51db00000000000000000000000000000000000000000000000000000000209f130000000000000000000000000000000000000000000000000000000000ffffffff999999999999999999999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041a1148b9d96d31c7a97286d894804cf4ca260f3ca9fcf1bd0680348210c47cad15627ef30d596caa1a5b7b13057d77f88cad47b299775eb2b6eff3db9ccf0b5a51c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7777777777777777777777777777777777777777"
  override:
    "0xad21686d1820db593aa1ac6c15f5a336e8e4b961":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x0000000000000000000000000e13fff9a3821b7a5aba2f016d131bc6a5c66f48"
  reverts: true
  says: "an account without the user role is refused"
  for: [notes]
- id: role
  call: "0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc"
  fn: "getTargetFunctionRole(address,bytes4)(uint64)"
  args: ["0xad21686d1820db593aa1ac6c15f5a336e8e4b961", "0x1847237c"]
  is: 1
  says: "claims are open to accounts with role 1"
  for: [what, notes]
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xad21686d1820db593aa1ac6c15f5a336e8e4b961"]
  is: 547296000
  says: "the escrow holds 547.30 USDC"
  for: [what, notes]
- id: recover
  source: "0xad21686d1820db593aa1ac6c15f5a336e8e4b961"
  file: USDCEscrow.sol
  line: 148
  has: "ECDSA.recover(digest, signature)"
  says: "the claim is checked with ECDSA alone"
  for: [justification, action, notes]
- id: no-rescue
  source: "0xad21686d1820db593aa1ac6c15f5a336e8e4b961"
  file: USDCEscrow.sol
  lines: [210, 216]
  has: "Cannot rescue USDC below escrow balance"
  says: "the rescue function can't touch the USDC in escrow"
  for: [justification, evidence-3]
- id: user-deposit
  tx: "0x7058a04b1245488061edcba1bde7aec0221cb35837899a336e7182aa5dc8506b"
  to: "0xad21686d1820db593aa1ac6c15f5a336e8e4b961"
  ok: true
  says: "a user's deposit"
  for: [whose]
---

## What happens

Users put USDC in this escrow and claim it back with a signature by one account, an ECDSA key. A quantum attacker who derives that key signs himself a claim for everything in it. He needs an account with the user role to send it.

## Evidence

- [One account](https://etherscan.io/address/0x958df8e683b05140eb97999a5b00be0ff06ef976) signs every claim. It has no code, so it's a plain ECDSA key.
- In a simulated call, a user takes the whole balance of [the escrow](https://etherscan.io/address/0xad21686d1820db593aa1ac6c15f5a336e8e4b961) with a claim signed by a test key in the signer's place. With the real signer in place, the same claim is refused.
- [The code](https://etherscan.io/address/0xad21686d1820db593aa1ac6c15f5a336e8e4b961#code) can't be upgraded, and its rescue function refuses to move the USDC in escrow.

## Reviewer notes

### Mechanism

claimUSDC(recipient, amount, expiration, nonce, signature) recovers the signer of an EIP-712 claim with OpenZeppelin's ECDSA.recover and compares it with claimSigner. The call is restricted: the access manager 0xcc44e7f3 lets accounts with role 1 send it. The recipient is free.

The manager's role 202 can name another claimSigner. That is always an ECDSA key, because the code never asks a signer with code (ERC-1271). Users have no other way out.

Rating: one operator key, pooled money of users, no fix: the code is fixed and the users can't withdraw without that key. CRITICAL, whatever it holds.

### Checks

- eth_getCode at block 26,752,100: 5,856 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,752,100: no answer
- Sourcify for 0xad21686d1820db593aa1ac6c15f5a336e8e4b961: verified, name USDCEscrow
- value at block 26,752,100: 0.00 ETH + 1 priced token = $547
- The forger needs role 1 too. Users hold it, and their keys are ECDSA keys as well; the simulation sends the claim from an account that has the role.
- Whose money: users'. Thirteen accounts paid in and eight were paid (Etherscan's transfer list, which also shows a false token).
- Not checked: who may hand out role 1.

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26752100.
- 2026-12-31: found by the scan of code created or first called since block 26,731,354 (#209).

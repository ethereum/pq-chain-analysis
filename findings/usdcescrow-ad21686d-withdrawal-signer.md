---
id: usdcescrow-ad21686d-withdrawal-signer
format: 2
title: "One forged key pays out all USDC in this escrow, and the check can't change"
status: confirmed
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
reviews:
- who: "skylenet:T-01a2cae1-61fd-7188-b1af-3e74b5fad06c, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,752,100: the ECDSA-only claimUSDC (role 1, held by the signer's account) pays the whole 547.30 USDC with a test key; the code is immutable and the role-202 Safe can only set another ECDSA signer."
  claims: "70d376c7a47cb6c2aec79bf26c4699d2622acfd6f0b657cdf4bdec958263fcba"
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
- id: no-impl-slot
  storage: "0xad21686d1820db593aa1ac6c15f5a336e8e4b961"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "no implementation is stored: it is not an EIP-1967 proxy"
  for: [justification, evidence-3, notes]
- id: no-upgrade-to
  selector: "0xad21686d1820db593aa1ac6c15f5a336e8e4b961"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [justification, evidence-3, notes]
- id: no-upgrade-call
  selector: "0xad21686d1820db593aa1ac6c15f5a336e8e4b961"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [justification, evidence-3, notes]
- id: no-delegatecall
  bytecode: "0xad21686d1820db593aa1ac6c15f5a336e8e4b961"
  has: "5af4"
  absent: true
  says: "its code never hands a call over to other code (no GAS, DELEGATECALL in it)"
  for: [justification, evidence-3, notes]
- id: role-admin
  call: "0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc"
  fn: "getRoleAdmin(uint64)(uint64)"
  args: [1]
  is: 101
  says: "role 1's admin is role 101"
  for: [justification, notes]
- id: setter-admin
  call: "0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc"
  fn: "getRoleAdmin(uint64)(uint64)"
  args: [202]
  is: 0
  says: "role 202's admin is role 0"
  for: [justification, notes]
- id: safe-role-0
  call: "0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc"
  fn: "hasRole(uint64,address)(bool,uint32)"
  args: [0, "0xa9ad5519766306fb997901b75f6e32034b6d649f"]
  is: [true, 0]
  says: "the Safe 0xa9ad...649f holds role 0 with no delay"
  for: [justification, notes]
- id: safe-role-101
  call: "0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc"
  fn: "hasRole(uint64,address)(bool,uint32)"
  args: [101, "0xa9ad5519766306fb997901b75f6e32034b6d649f"]
  is: [true, 0]
  says: "it also holds role 101, which hands out role 1"
  for: [justification, notes]
- id: safe-role-202
  call: "0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc"
  fn: "hasRole(uint64,address)(bool,uint32)"
  args: [202, "0xa9ad5519766306fb997901b75f6e32034b6d649f"]
  is: [true, 0]
  says: "and role 202, which names the claim signer"
  for: [justification, notes]
- id: safe-threshold
  call: "0xa9ad5519766306fb997901b75f6e32034b6d649f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the role holder is a Safe that needs three of its five owners"
  for: [notes]
- id: signer-role
  call: "0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc"
  fn: "hasRole(uint64,address)(bool,uint32)"
  args: [1, "0x958df8e683b05140eb97999a5b00be0ff06ef976"]
  is: [true, 0]
  says: "the claim signer's own account holds role 1, so a forger sends the claim from it"
  for: [what, notes]
- id: sig-digit
  call: "0xad21686d1820db593aa1ac6c15f5a336e8e4b961"
  data: "0x1847237c0000000000000000000000004f3afea6905a64d2018c4a392aeb234527df51db00000000000000000000000000000000000000000000000000000000209f130000000000000000000000000000000000000000000000000000000000ffffffff999999999999999999999999999999999999999999999999999999999999999900000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041a2148b9d96d31c7a97286d894804cf4ca260f3ca9fcf1bd0680348210c47cad15627ef30d596caa1a5b7b13057d77f88cad47b299775eb2b6eff3db9ccf0b5a51c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x4f3afea6905a64d2018c4a392aeb234527df51db"
  override:
    "0xad21686d1820db593aa1ac6c15f5a336e8e4b961":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000005": "0x0000000000000000000000000e13fff9a3821b7a5aba2f016d131bc6a5c66f48"
  reverts: true
  says: "the same claim with one digit of the signature changed is refused"
  for: [evidence-2, notes]
- id: setter-role
  call: "0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc"
  fn: "getTargetFunctionRole(address,bytes4)(uint64)"
  args: ["0xad21686d1820db593aa1ac6c15f5a336e8e4b961", "0xfed80d43"]
  is: 202
  says: "setClaimSigner needs role 202"
  for: [justification, notes]
- id: rescue-role
  call: "0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc"
  fn: "getTargetFunctionRole(address,bytes4)(uint64)"
  args: ["0xad21686d1820db593aa1ac6c15f5a336e8e4b961", "0xcea9d26f"]
  is: 202
  says: "rescueTokens needs role 202"
  for: [notes]
- id: admin-101
  call: "0xcc44e7f3bd1b8b50807a4915ca5b7590374b29bc"
  fn: "getRoleAdmin(uint64)(uint64)"
  args: [101]
  is: 0
  says: "role 101's admin is role 0"
  for: [justification, notes]
- id: safe-owners
  call: "0xa9ad5519766306fb997901b75f6e32034b6d649f"
  fn: "getOwners()(address[])"
  is: ["0x0bfde3a6932fb9f120e6dce15a421c2e37753bcf", "0xb99ffab651ed634bbb656f45b730bd4f8ef4e0db", "0x95d80121dbf73daed1916f93247e332dd39bc7ac", "0xc846645711a676a05ad1616e25781d6b7856a015", "0xa7e8473f8d92b11fd6be5c7739815dec77f6252d"]
  says: "the Safe has five owners"
  for: [notes]
- id: safe-modules
  call: "0xa9ad5519766306fb997901b75f6e32034b6d649f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: safe-guard
  storage: "0xa9ad5519766306fb997901b75f6e32034b6d649f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: user-deposit
  tx: "0x7058a04b1245488061edcba1bde7aec0221cb35837899a336e7182aa5dc8506b"
  to: "0xad21686d1820db593aa1ac6c15f5a336e8e4b961"
  ok: true
  says: "a user's deposit"
  for: [whose]
---

## What happens

Users put USDC in this escrow and claim it back with a signature by one account, an ECDSA key. A quantum attacker who derives that key signs himself a claim for everything in it. The signer's own account holds the user role, so the forger sends the claim from it.

## Evidence

- [One account](https://etherscan.io/address/0x958df8e683b05140eb97999a5b00be0ff06ef976) signs every claim. It has no code, so it's a plain ECDSA key.
- In a simulated call, a user takes the whole balance of [the escrow](https://etherscan.io/address/0xad21686d1820db593aa1ac6c15f5a336e8e4b961) with a claim signed by a test key in the signer's place. With the real signer in place, the same claim is refused.
- [The code](https://etherscan.io/address/0xad21686d1820db593aa1ac6c15f5a336e8e4b961#code) can't be upgraded, and its rescue function refuses to move the USDC in escrow.

## Reviewer notes

### Mechanism

claimUSDC(recipient, amount, expiration, nonce, signature) recovers the signer of an EIP-712 claim with OpenZeppelin's ECDSA.recover and compares it with claimSigner. The call is restricted: the access manager 0xcc44e7f3 lets accounts with role 1 send it. The recipient is free.

The access manager 0xcc44e7f3 maps claimUSDC to role 1 and setClaimSigner and rescueTokens to role 202. Role 202's admin is role 0 and role 1's admin is role 101, both held by Safe 0xa9ad...649f, a 3-of-5 Safe with no module or guard. The Safe can name another claimSigner, always an ECDSA address because the code never asks a signer with code (ERC-1271), or hand out roles; nothing changes the ECDSA.recover check. Users have no other way out.

Rating: one operator key, pooled money of users, no fix: the code is fixed and the users can't withdraw without that key. CRITICAL, whatever it holds.

### Checks

- eth_getCode at block 26,752,100: 5,856 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,752,100: no answer
- Sourcify for 0xad21686d1820db593aa1ac6c15f5a336e8e4b961: verified, name USDCEscrow
- value at block 26,752,100: 0.00 ETH + 1 priced token = $547
- The forger needs role 1 too. The claim signer's own account 0x958d...f976 holds it, and the simulation sends the claim from a user account 0x4f3a...51db that holds it; users' keys are ECDSA keys as well.
- Whose money: users'. Twelve accounts paid in 20,975.43 USDC: eleven users and the claim signer's own account, 20 USDC (0.1%). Eight were paid 20,428.13 USDC; 547.30 USDC is left.
- The claim path is live at the block: claimUSDC has no pause or end guard, and the simulation pays out the escrow's 547.30 USDC.
- Who may hand out role 1: role 101, held by the role-202 Safe 0xa9ad...649f, which also holds role 0 (the admin of role 101 and role 202), all with no delay. The Safe needs three of its five owners; it has no module or guard.

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26752100.
- 2026-12-31: found by the scan of code created or first called since block 26,731,354 (#209).
- 2027-01-01: read again for #7116: who may hand out role 1 (role 101, the role-202 Safe), the Safe's roles and threshold, the signer's own role 1, the upgrade checks, a changed signature digit refused, and whose counted from the deposit events (twelve accounts, the signer's 20 USDC of 20,975.43).

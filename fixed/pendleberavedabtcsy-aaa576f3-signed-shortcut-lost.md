---
id: pendleberavedabtcsy-aaa576f3-signed-shortcut-lost
format: 2
title: PendleBeraVedaBTCSY holders whose accounts take real code lose gasless permit
status: confirmed
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder who moves to real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaaa576f3c8b1f6f12afd37f3936ced36e1a6ab94'
  name: PendleBeraVedaBTCSY
  code: verified
  code_url: https://etherscan.io/address/0x13ab922d9139b30d169207d190cc734a9464afbe#code
  proxy_of: '0x13ab922d9139b30d169207d190cc734a9464afbe'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x13ab922d9139b30d169207d190cc734a9464afbe'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x13ab922d9139b30d169207d190cc734a9464afbe'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by direct call without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-mint
  source: '0x13ab922d9139b30d169207d190cc734a9464afbe'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 55
  - 60
  has: _mint(receiver, amountSharesOut);
  says: deposit takes the user's tokens and mints shares to the receiver
  for:
  - what
- id: tokens-in
  source: '0x13ab922d9139b30d169207d190cc734a9464afbe'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/EtherFi/PendleBeraVedaBTCSY.sol
  line: 24
  has: return token == liquidBeraBTC || token == EBTC || token == WBTC || token == LBTC || token == CBBTC;
  says: deposits accept liquidBeraBTC, eBTC, WBTC, LBTC and cbBTC
  for:
  - what
- id: owner
  call: '0xaaa576f3c8b1f6f12afd37f3936ced36e1a6ab94'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the proxy is initialized and has an owner at the block
  for:
  - what
- id: supply
  call: '0xaaa576f3c8b1f6f12afd37f3936ced36e1a6ab94'
  fn: totalSupply()(uint256)
  is: '22475776'
  says: 22,475,776 base units of shares are outstanding through the proxy at the block
  for:
  - what
- id: not-paused
  call: '0xaaa576f3c8b1f6f12afd37f3936ced36e1a6ab94'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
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
- who: r-aaa576f3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PendleBeraVedaBTCSY proxy: permit is ECDSA only, beside approve for the caller; initialized,
    with shares, not paused. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter
    agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only the ECDSA signer equal to the owner, no ERC-1271 (permit-ecdsa); approve is direct (approve-direct); owner set, shares out, not paused (owner, supply, not-paused)"
  claims: "87a62b5a122e210e276e250fcfbaf542d6118123f4caf0bab1980e7c71d94a0a"
related: []
---

## What happens

This proxy runs a share token for deposited BTC tokens; shares are outstanding and it is not paused. Its permit sets an allowance only when an ECDSA signature recovers the holder's address. A holder whose account takes real code loses permit; an EIP-7702 delegation and a direct approve still work.

## Evidence

- [permit](https://etherscan.io/address/0x13ab922d9139b30d169207d190cc734a9464afbe#code) recovers the signer with ECDSA and requires it to equal the owner; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x13ab922d9139b30d169207d190cc734a9464afbe#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose EIP-1967 implementation is PendleBeraVedaBTCSY (SYBaseUpg over PendleERC20PermitUpg). permit (PendleERC20PermitUpg.sol lines 36-55) builds the EIP-712 Permit hash with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover builtin, all gas forwarded) and requires signer == owner, then calls _approve. approve (PendleERC20Upg.sol lines 144-148) calls _approve for msg.sender. _approve (lines 272-278) has no pause guard; the pause hook guards transfers, mints and burns only (SYBaseUpg.sol line 178). Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts with an invalid signature; a direct approve from the same account sets the allowance. Nothing is locked: deposit, redeem and transfer take no signature. At the block the proxy is initialized (owner 0x2ad631f7...), 22,475,776 base units of shares are outstanding and it is not paused, so the permit path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (PendleERC20PermitUpg.sol lines 36-55), and the implementation calls isValidSignature nowhere.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin, which forwards all gas.
- Ruled out: a pause that closes the path: _approve takes no pause guard; whenNotPaused sits on _beforeTokenTransfer only.
- Ruled out: a rechecked signature: a permit is consumed when it is submitted; nobody holds it to check later.
- Ruled out: the implementation address alone: its constructor disables initializers (SYBaseUpg.sol line 28); this row is the proxy users call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

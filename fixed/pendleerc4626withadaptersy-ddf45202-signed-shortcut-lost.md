---
id: pendleerc4626withadaptersy-ddf45202-signed-shortcut-lost
format: 2
title: Share holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only after a holder moves to real code; a direct approve does the same, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddf452023b13903aee330a45ecd726487560047a'
  name: PendleERC4626WithAdapterSY
  code: verified
  code_url: https://etherscan.io/address/0x39304cd935cc4461d950e6410a0156e7fdd49cb7#code
  proxy_of: '0x39304cd935cc4461d950e6410a0156e7fdd49cb7'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders to use approve, not permit, once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: recover
  source: '0x39304cd935cc4461d950e6410a0156e7fdd49cb7'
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
- id: approve
  source: '0x39304cd935cc4461d950e6410a0156e7fdd49cb7'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 148
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x39304cd935cc4461d950e6410a0156e7fdd49cb7'
  file: contracts/sy/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 60
  has: _mint(receiver, amountSharesOut);
  says: deposits mint shares to the depositor's receiver, so shares are users' money
  for:
  - whose
- id: impl
  storage: '0xddf452023b13903aee330a45ecd726487560047a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x39304cd935cc4461d950e6410a0156e7fdd49cb7'
  says: the proxy runs the PendleERC4626WithAdapterSY implementation
  for:
  - what
- id: supply
  call: '0xddf452023b13903aee330a45ecd726487560047a'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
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
- who: r-ddf45202, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-19): the Pendle ERC4626 adapter vault proxy (verified source, added in review)
    accepts share permits only on an ECDSA signature from the holder, with no ERC-1271 path; approve works directly.
    Dormant at the block (0 shares, placeholder name) but initialized and not paused. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: the signature check accepts only ECDSA signatures from the expected key or keys with no ERC-1271 path, and the stated alternative (direct approve, or replacing the keys) works. A migration notice at INFORMATIONAL."
  claims: "12a2fbb987f14000c270d2354736e01df5b48b1b11cb15a26ed870959fb3ffc1"
related: []
---

## What happens

This vault wrapper issues shares whose permit accepts only an ECDSA signature from the holder. A holder whose account takes real code can no longer permit; an EIP-7702 delegation still can, and approve works for all. No shares exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x39304cd935cc4461d950e6410a0156e7fdd49cb7#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x39304cd935cc4461d950e6410a0156e7fdd49cb7#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to PendleERC4626WithAdapterSY. permit (PendleERC20PermitUpg.sol, lines 36-55) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 51), requires it to equal owner (line 52) and sets the allowance. There is no ERC-1271 branch. approve (PendleERC20Upg.sol, lines 144-148) sets the same allowance for msg.sender. At the block the share supply is 0, the vault is not paused, and owner and adapter are set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the implementation's source has no isValidSignature, and permit calls only ECDSA.recover (lines 51-52).
- Ruled out: an unused implementation: this address is an initialized proxy with its own owner and adapter, not paused.
- Ruled out: a rated issue: no fixed gas to the precompile; permit is a shortcut beside approve, not a signature another party relies on later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

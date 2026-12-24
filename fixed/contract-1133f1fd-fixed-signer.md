---
id: contract-1133f1fd-fixed-signer
format: 2
title: Aztec clone's refunds need a fixed key that must not take real code
status: confirmed
severity: INFORMATIONAL
justification: Refunds stop if the fixed recovery key moves to real code first; no function can replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1133f1fdc51cc4e61bdcfdc20813fdb6f09bd3f8'
  project: aztec
  name: "RegistrationSIPA"
  code: verified
  code_url: https://etherscan.io/address/0x1133f1fdc51cc4e61bdcfdc20813fdb6f09bd3f8#code
  copies: 9
  family: 182d3381f786a906fd6f555dde44cb85
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Recover any tokens sent to this address with the recovery key's signature before that key's account moves
  to real code.
evidence_level: source
checks:
- id: recover-erc20
  source: '0x129efe21db94d9b7004a542081b76edb9d578642'
  file: src/periphery/SIPABase.sol
  lines:
  - 120
  - 132
  has: require(ECDSA.recover(digest, signature) == _args().recoveryAddress, Errors.SIPA__InvalidSignature());
  says: recoverERC20 sends the token balance only when the signature recovers recoveryAddress
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-eth
  source: '0x129efe21db94d9b7004a542081b76edb9d578642'
  file: src/periphery/SIPABase.sol
  lines:
  - 134
  - 146
  has: '(bool success,) = target.call{value: balance}("");'
  says: recoverETH sends the ETH balance after the same recoveryAddress signature check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: args
  source: '0x129efe21db94d9b7004a542081b76edb9d578642'
  file: src/periphery/SIPABase.sol
  line: 150
  has: return abi.decode(Clones.fetchCloneArgs(address(this)), (Args));
  says: recoveryAddress is read from the clone's own code, which nothing can change
  for:
  - justification
  - what
- id: sweep-once
  source: '0x129efe21db94d9b7004a542081b76edb9d578642'
  file: src/periphery/SIPABase.sol
  lines:
  - 83
  - 86
  has: require(!swept, Errors.SIPA__AlreadySwept());
  says: a clone that is not resweepable sweeps only once
  for:
  - evidence-2
  - what
- id: team
  source: '0x129efe21db94d9b7004a542081b76edb9d578642'
  file: src/periphery/ThreePoolLib.sol
  line: 2
  has: Copyright 2026 Aztec Labs.
  says: the verified source names Aztec Labs
  for:
  - project
  - what
- id: recovery
  call: '0x1133f1fdc51cc4e61bdcfdc20813fdb6f09bd3f8'
  fn: recoveryAddress()(address)
  is: '0x93add41bdd8ee2677cb504ae345e85da82a1bc2c'
  says: the clone's recovery key
  for:
  - action
  - justification
  - what
- id: recovery-code
  code: '0x93add41bdd8ee2677cb504ae345e85da82a1bc2c'
  is: empty
  says: the recovery key has no code at the block, so it can sign today
  for:
  - justification
  - what
- id: swept
  call: '0x1133f1fdc51cc4e61bdcfdc20813fdb6f09bd3f8'
  fn: swept()(bool)
  is: 'true'
  says: the clone has swept
  for:
  - evidence-2
  - what
- id: resweep
  call: '0x1133f1fdc51cc4e61bdcfdc20813fdb6f09bd3f8'
  fn: resweepable()(bool)
  is: 'false'
  says: the clone cannot sweep again
  for:
  - evidence-2
- id: sweep-log
  logs: '0x1133f1fdc51cc4e61bdcfdc20813fdb6f09bd3f8'
  topic: '0x3e175a63b62c04fa5ad5d5cb69fdf8b957cd370c15e98551fc1b36040ae7a9f4'
  from: 25988538
  to: 25988538
  count: 1
  says: the clone emitted its Sweep event at block 25,988,538
  for:
  - what
- id: sweep-tx
  tx: '0x9350a8e51e893d31f294afa6c9affd2e2b4a952f817f8ea8aa56c62ffff9299a'
  ok: true
  says: the sweep transaction succeeded
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1133f1fdc51cc4e61bdcfdc20813fdb6f09bd3f8'
  is: '0'
  says: the clone holds no ETH
  for:
  - evidence-2
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1133f1fdc51cc4e61bdcfdc20813fdb6f09bd3f8'
  is: '0'
  says: the clone holds no DAI
  for:
  - evidence-2
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1133f1fdc51cc4e61bdcfdc20813fdb6f09bd3f8'
  is: '0'
  says: the clone holds no USDC
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1133f1fdc51cc4e61bdcfdc20813fdb6f09bd3f8'
  is: '0'
  says: the clone holds no USDT
  for:
  - evidence-2
- id: "amended"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
  - notes
- id: "own-key"
  call: "0x99dab6c96a539bbdf87e9ab6d31514e0c255ecc4"
  fn: "recoveryAddress()(address)"
  is: "0xfb692be62ab845cd2df738ca2e2fd3407285c5a7"
  says: "another clone of the same code has another recovery key, so the key belongs to one registration and not to an operator"
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1133f1fd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ETH cannot be sent to the clone (no receive/fallback; empty-data calls revert); say tokens
    sent later, and ETH only if forced in; action: drop ''or ETH sent to this address'' or say only force-sent ETH
    can arrive; the rest of the card holds (the card was edited after this answer)'
- who: reader-83, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost to fixed-signer, INFORMATIONAL PQ-17: this is an Aztec RegistrationSIPA
    clone (not a zkLink template as the bulk row said; source read from the implementation 0x129efe21... on Sourcify)
    that already made its one sweep; anything later in it comes out only with an ECDSA signature of a recovery key
    fixed in the clone''s arguments, with no direct path and no setter. Fix: recover with that key before its account
    takes real code. Correction after the refuter''s objection: the clone has no receive or fallback, so ETH can
    arrive only by force; What happens and Action now say tokens sent later (or ETH forced in). The other 8 clones
    of this code have their own arguments.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 15 checks pass: the clone's sweep has run once, ERC-20 and ETH recovery require an ECDSA signature of the recovery key fixed in the clone arguments, that key has no code, and nothing replaces it. Corrected to tokens or forced ETH. INFORMATIONAL PQ-17 fixed-signer fits."
  claims: "7abd15819308955b9fac2cf264b00f5ce9b5f038b6eb3b121a6aad2299563efb"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the fixed recovery key's signature is the only exit after the one sweep (swept, resweepable false), the key is code-less at the block, and the balances read zero"
  claims: "e921148f9cc484820e694753b1a1e1b1e20399a7d17f71bd0cc2e847f6c13004"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: anyone can send recoverERC20 or recoverETH, the holder of the recovery key included. It signs for its own refund, so its wallet vouches first and calls in the same transaction. Each clone read has its own key."
related: []
---

## What happens

This Aztec registration clone already made its one sweep into the deposit pool. Tokens sent to it later, or ETH forced in, come out only with an ECDSA signature of a recovery key fixed in the clone. If that key's account takes real code, they stay locked; an EIP-7702 delegation keeps working.

## Evidence

- [recoverERC20 and recoverETH](https://etherscan.io/address/0x129efe21db94d9b7004a542081b76edb9d578642#code) pay out only when the signature recovers the clone's recoveryAddress.
- [The sweep](https://etherscan.io/tx/0x9350a8e51e893d31f294afa6c9affd2e2b4a952f817f8ea8aa56c62ffff9299a) is done and cannot run again; at the block the clone holds no ETH, DAI, USDC or USDT.

## Reviewer notes

### Mechanism

The address is a clone (OpenZeppelin clone with immutable args) of RegistrationSIPA at 0x129efe21. Its args, read by _args() (SIPABase.sol line 150) from its own code, are intentHash, recoveryAddress 0x93add41b..., rollupVersion and resweepable=false. sweep (lines 79-92) runs once: resweepable is false and swept is true at the block, so it can never move funds again. recoverERC20 (lines 120-132) and recoverETH (lines 134-146) send the whole token or ETH balance to a target only when ECDSA.recover of a digest over (this, chainid, target, token, nonce) equals recoveryAddress (lines 128, 141). Anyone may submit the signature; msg.sender is not checked, so the key holder has no direct-call path. recoveryAddress lives in the clone's code and no function changes it. Amended text: covered. The one who loses is the holder of the recovery key, the only party that can take a refund. recoverERC20 and recoverETH check no caller, so the holder's wallet vouches and calls in one transaction. The key is one registration's own, not an operator's: the eight clones read on chain have eight different keys.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: a direct path for the recovery key: recoverERC20 and recoverETH never read msg.sender (lines 120-146), so a call from the key's own account still needs the signature.
- Ruled out: sweep as a second exit: swept is true and resweepable is false at the block, so sweep reverts (lines 83-86).
- Ruled out: an ERC-1271 path for a recovery key with code: SIPABase has none, only ECDSA.recover (lines 128, 141).
- Ruled out: a signed shortcut beside a direct call (the old root issue): no function does the same act without the signature.
- Ruled out: a rated issue: the recovery key has no code and nonce 0 at the block, and recovery forwards all gas; nothing here breaks unless that key moves to real code.
- Ruled out: the eight other clones of this code are separate addresses with their own args and are not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: moved to fixed/: the holder of the recovery key signs, sends and loses, and its wallet can vouch (#4943).

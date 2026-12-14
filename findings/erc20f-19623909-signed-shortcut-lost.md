---
id: erc20f-19623909-signed-shortcut-lost
format: 2
title: qivalis EUR holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19623909eac8e64eeb147283ced945eb23b15c36'
  name: ERC20F
  code: verified
  code_url: https://etherscan.io/address/0x14ab161959c2e7da9b18690c3be060f5b44277fe#code
  proxy_of: '0x14ab161959c2e7da9b18690c3be060f5b44277fe'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x19623909eac8e64eeb147283ced945eb23b15c36'
  fn: name()(string)
  is: qivalis EUR
  says: the token at this address is named qivalis EUR
  for:
  - what
- id: symbol
  call: '0x19623909eac8e64eeb147283ced945eb23b15c36'
  fn: symbol()(string)
  is: EURqi
  says: its symbol is EURqi
  for:
  - what
- id: supply
  call: '0x19623909eac8e64eeb147283ced945eb23b15c36'
  fn: totalSupply()(uint256)
  is: '0'
  says: its total supply is zero at the block
  for:
  - what
- id: permit-ok
  call: '0x19623909eac8e64eeb147283ced945eb23b15c36'
  data: '0xd505accf0000000000000000000000009270bf2e9e0031ac8496dc0ccb7bfc83537b968e000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b4555e42423e1e46c80c419ee24ce61bb2163a20f01e98520c696fb8b5a39489c51b03d37d43d16de3887c67c8ab3f7efd677ea9cb5f3fa639b588a3f479b0340'
  is: 0x
  says: a permit signed with the owner's ECDSA key succeeds
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0x19623909eac8e64eeb147283ced945eb23b15c36'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b4555e42423e1e46c80c419ee24ce61bb2163a20f01e98520c696fb8b5a39489c51b03d37d43d16de3887c67c8ab3f7efd677ea9cb5f3fa639b588a3f479b0340'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature for another owner is refused: the recovered signer must equal the owner'
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0x19623909eac8e64eeb147283ced945eb23b15c36'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000005'
  from: '0x9270bf2e9e0031ac8496dc0ccb7bfc83537b968e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a holder's direct approve call succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x14ab161959c2e7da9b18690c3be060f5b44277fe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x14ab161959c2e7da9b18690c3be060f5b44277fe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  source: '0x14ab161959c2e7da9b18690c3be060f5b44277fe'
  file: ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-ecdsa
  source: '0x14ab161959c2e7da9b18690c3be060f5b44277fe'
  file: ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: the signer comes from ECDSA recovery only
  for:
  - evidence-1
  - what
- id: permit-fn
  source: '0x14ab161959c2e7da9b18690c3be060f5b44277fe'
  file: contracts/ERC20F.sol
  lines:
  - 373
  - 374
  has: super.permit(owner, spender, value, deadline, v, r, s);
  says: the token's permit, when not paused, runs the standard ECDSA permit
  for:
  - what
  - whose
- id: approve-src
  source: '0x14ab161959c2e7da9b18690c3be060f5b44277fe'
  file: contracts/ERC20F.sol
  lines:
  - 397
  - 398
  has: function approve(address spender, uint256 amount) public virtual override whenNotPaused returns (bool) {
  says: the token has a direct approve that needs no signature, when not paused
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: paused
  call: '0x19623909eac8e64eeb147283ced945eb23b15c36'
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
- who: r-19623909-b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: qivalis EUR proxy (ERC20F, verified on Sourcify, as is its implementation 0x14ab1619): permit
    recovers with ECDSA and requires the owner, with no ERC-1271 path; approve works directly, the token is not
    paused and its supply is zero. LOW to INFORMATIONAL: a migration notice for holders. Redone from the verified
    source after the first dossier, built during a Blockscout outage, read the code as unverified. The refuter agreed;
    no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source shows permit recovering with ECDSA and requiring the owner with no ERC-1271 path, and approve needing no signature; calls at the block confirm permit accepts the holder's key and refuses another owner, approve succeeds, the token is not paused and supply is zero. INFORMATIONAL fits a holder-side notice."
  claims: "ab283e88d37ea01bbb27c5f0d0f6ca378625c7ee5a93b60fd40ad5dedf4b449c"
related: []
---

## What happens

The qivalis EUR token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call; its supply is zero at this block. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://repo.sourcify.dev/1/0x14ab161959c2e7da9b18690c3be060f5b44277fe) recovers the signer with ECDSA and requires it to equal the owner; no smart-account check is made.
- [approve](https://repo.sourcify.dev/1/0x14ab161959c2e7da9b18690c3be060f5b44277fe) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to 0x14ab1619 (EIP-1967 slot), verified on Sourcify as ERC20F. ERC20F.permit (lines 365-375) is whenNotPaused and calls ERC20PermitUpgradeable.permit, which recovers the signer with ECDSAUpgradeable.recover (line 71) and requires signer == owner (line 72) before _approve. No ERC-1271 call exists: neither selector is in the code. A permit signed by a throwaway key succeeds in eth_call at the block; the same signature with another owner reverts. ERC20F.approve (lines 397-399) is whenNotPaused and needs no signature; called from the holder it returns true. The token is not paused at the block. Under EIP-8151 the recovery returns nothing for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and the source calls no isValidSignature.
- Ruled out: another signed function: the only recover call in the verified source is in ERC20PermitUpgradeable.permit (line 71).
- Ruled out: an unused address: the proxy is initialized with its own name and symbol (qivalis EUR, EURqi), though its total supply is 0 at the block; the implementation itself was removed as not in use.
- Ruled out: a paused token: paused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

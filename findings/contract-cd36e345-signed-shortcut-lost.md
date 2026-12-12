---
id: contract-cd36e345-signed-shortcut-lost
format: 2
title: PNKSTRs holders whose accounts take real code lose signed permit approvals
status: candidate
severity: INFORMATIONAL
justification: Permit fails for a holder whose account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd36e345497ad76485d99d2a537c5b98a9832ee9'
  code: bytecode
  code_url: https://etherscan.io/address/0xcd36e345497ad76485d99d2a537c5b98a9832ee9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x08eb1889812b2c0c7f72366e6fbf8a28c4a703c8'
value:
  usd: 14
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Approve spenders with a direct approve call instead of a permit signature once your account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xcd36e345497ad76485d99d2a537c5b98a9832ee9'
  fn: symbol()(string)
  is: PNKSTRs
  says: the token's symbol is PNKSTRs
  for:
  - what
- id: permit
  selector: '0xcd36e345497ad76485d99d2a537c5b98a9832ee9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xcd36e345497ad76485d99d2a537c5b98a9832ee9'
  has: 60015afa8c3d51146115675763ddafbaef
  says: the code calls the ecrecover precompile with all gas, compares the result with the owner, and reverts with
    InvalidPermit on mismatch
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  call: '0xcd36e345497ad76485d99d2a537c5b98a9832ee9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  says: a permit whose signature does not recover to the holder reverts with InvalidPermit
  for:
  - evidence-1
  - what
- id: approve
  selector: '0xcd36e345497ad76485d99d2a537c5b98a9832ee9'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xcd36e345497ad76485d99d2a537c5b98a9832ee9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can call approve directly, with no signature
  for:
  - evidence-2
- id: sweep-code
  bytecode: '0xcd36e345497ad76485d99d2a537c5b98a9832ee9'
  has: 5b61117e6119b9565b610fe4334761182f56
  says: withdrawAllFees runs the owner check then sends SELFBALANCE to CALLER
  for:
  - whose
- id: sweep-not-others
  call: '0xcd36e345497ad76485d99d2a537c5b98a9832ee9'
  data: '0xaf236af4'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x82b42900'
  says: withdrawAllFees reverts Unauthorized for anyone but the owner
  for:
  - whose
- id: sweep-owner
  call: '0xcd36e345497ad76485d99d2a537c5b98a9832ee9'
  data: '0xaf236af4'
  from: '0x08eb1889812b2c0c7f72366e6fbf8a28c4a703c8'
  is: 0x
  says: the owner's withdrawAllFees succeeds
  for:
  - whose
- id: owner
  call: '0xcd36e345497ad76485d99d2a537c5b98a9832ee9'
  fn: owner()(address)
  is: '0x08eb1889812b2c0c7f72366e6fbf8a28c4a703c8'
  says: the owner
  for:
  - whose
- id: owner-live
  nonce: '0x08eb1889812b2c0c7f72366e6fbf8a28c4a703c8'
  min: 42
  says: the owner is a key that has sent transactions
  for:
  - whose
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcd36e345497ad76485d99d2a537c5b98a9832ee9'
  is: '7964862083523620'
  says: the address holds 0.00796 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cd36e345, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the held ETH is the strategy''s fee pool that the owner sweeps alone via withdrawAllFees;
    the card should say operator, not users'' funds (the card was edited after this answer)'
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PNKSTRStrategy, an unverified ERC-20 whose permit recovers the holder''s ECDSA signature with
    all gas and reverts InvalidPermit unless it equals the owner named; no ERC-1271 path, and approve works directly
    for any caller. Re-rated LOW to INFORMATIONAL (PQ-19): only a holder whose account takes real code loses permit,
    and keeps approve. Bytecode evidence, so the card stays a candidate. Author and refuter agree on the mechanism;
    reader''s correction on the refuter''s objection: whose is operator, not users, since only the live owner''s
    withdrawAllFees moves the ETH it holds, with the refuter''s checks.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts 0xddafbaef unless the recovered address is the owner (bytecode 60015afa...ddafbaef), and a direct approve returns true; a valid permit I ran at the block succeeds"
  claims: "75824feb86c59c3c5c22733bec07e606e339adb206768581fbfd152fed754f3e"
related: []
---

## What happens

This PNKSTRs token lets a holder approve a spender with an ECDSA permit signature or with a direct approve call. Permit accepts a signature only if it recovers to the holder, so a holder whose account takes real code can no longer use it; an EIP-7702 delegation keeps working.

## Evidence

- The token's [bytecode](https://etherscan.io/address/0xcd36e345497ad76485d99d2a537c5b98a9832ee9#code) has permit, which recovers the signer with ecrecover and reverts unless it equals the holder.
- The same [bytecode](https://etherscan.io/address/0xcd36e345497ad76485d99d2a537c5b98a9832ee9#code) has a standard approve that the holder calls directly, with no signature.

## Reviewer notes

### Mechanism

Unverified code. permit (selector 0xd505accf) builds the EIP-712 digest with the Permit typehash 0x6e71edae... and the domain separator, then calls the ecrecover precompile (address 1) with all remaining gas and compares the returned address with the owner argument; on mismatch it reverts with InvalidPermit (0xddafbaef), else it stores the allowance and emits Approval. approve (0x095ea7b3) sets the caller's allowance without any signature. The layout matches a Solady-style ERC20.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery forwards all remaining gas (GAS before STATICCALL at 0x1551), so nothing fixed breaks under EIP-8151.
- Ruled out: no direct path: approve(address,uint256) from an arbitrary holder returns true at the block.
- Ruled out: ERC-1271: no isValidSignature selector (0x1626ba7e) appears in the code; permit only compares the recovered address.
- Ruled out: a replay: the dossier lists none and no recovery is on record for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

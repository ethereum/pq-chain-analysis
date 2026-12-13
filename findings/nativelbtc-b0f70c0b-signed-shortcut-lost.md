---
id: nativelbtc-b0f70c0b-signed-shortcut-lost
format: 2
title: BTC.b permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their account to real code lose permit; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0f70c0bd6fd87dbeb7c10dc692a2a6106817072'
  name: NativeLBTC
  project: lombard-finance
  code: verified
  code_url: https://etherscan.io/address/0x1b53b6279bcba8428013aa9aad1bad6d4dd80cf4#code
  proxy_of: '0x1b53b6279bcba8428013aa9aad1bad6d4dd80cf4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcee83a2bef5c7a72994826e55940c56d39e70095'
value:
  usd: 44
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve instead of permit, or add an ERC-1271 path, before they move their accounts
  to real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x1b53b6279bcba8428013aa9aad1bad6d4dd80cf4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1b53b6279bcba8428013aa9aad1bad6d4dd80cf4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fee-1271
  source: '0x1b53b6279bcba8428013aa9aad1bad6d4dd80cf4'
  file: contracts/libs/EIP1271SignatureUtils.sol
  lines:
  - 29
  - 32
  has: IERC1271(signer).isValidSignature(digest, signature)
  says: the contract already asks signers with real code through ERC-1271 for fee approvals
  for:
  - action
- id: symbol
  call: '0xb0f70c0bd6fd87dbeb7c10dc692a2a6106817072'
  fn: symbol()(string)
  is: BTC.b
  says: the token at this address is BTC.b
  for:
  - what
- id: supply
  call: '0xb0f70c0bd6fd87dbeb7c10dc692a2a6106817072'
  fn: totalSupply()(uint256)
  is: 14769160423
  says: the token has holders at the block
  for:
  - notes
- id: not-paused
  call: '0xb0f70c0bd6fd87dbeb7c10dc692a2a6106817072'
  fn: paused()(bool)
  is: false
  says: transfers and approvals are not paused at the block
  for:
  - notes
- id: team
  source: '0x1b53b6279bcba8428013aa9aad1bad6d4dd80cf4'
  file: contracts/LBTC/NativeLBTC.sol
  line: 16
  has: This contract is part of the Lombard.Finance protocol
  says: the verified source names Lombard Finance as its team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57-b0f70c0b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BTC.b (Lombard NativeLBTC) proxy running 0x1b53b627: OpenZeppelin permit, not overridden, ECDSA
    only with no ERC-1271 or code-size check, beside a direct approve; not paused. The fee-approval path in mintWithFee
    asks code accounts through ERC-1271 (ruled out); consortium proofs belong to the Consortium''s own card. Re-rated
    LOW to INFORMATIONAL, PQ-19; project lombard-finance; whose empty. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OpenZeppelin permit not overridden, ECDSA only; approve direct; not paused; fee-approval path asks code accounts through ERC-1271 (ruled out)"
  claims: "a74d11a1fa0a8aa6fc6dcef86cd39d5060ba2d8b33a8ae10fddec180d26a1931"
related: []
---

## What happens

BTC.b lets a holder approve a spender with a permit signed by ECDSA. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. The same holder still approves by calling approve directly, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x1b53b6279bcba8428013aa9aad1bad6d4dd80cf4#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

The proxy runs NativeLBTC (implementation 0x1b53b627). permit (ERC20PermitUpgradeable, lines 49-72) builds the EIP-712 hash, recovers the signer with ECDSA.recover and reverts unless it equals owner; there is no ERC-1271 branch. Under EIP-8151 recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (ERC20Upgradeable, lines 155-159) sets the caller's allowance with no signature, so the act stays open by a direct call. The token is live at the block: totalSupply 14,769,160,423 (147.69 BTC.b, 8 decimals) and transfers not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: mintWithFee's fee approval: it goes through EIP1271SignatureUtils.checkSignature (lines 24-42), which asks a recipient with real code through ERC-1271 and uses ECDSA only for accounts with no code or an EIP-7702 delegation (lines 44-57), so it does not break.
- Ruled out: the consortium's mint proofs are checked by the separate consortium contract (NativeLBTC line 474, checkProof), not here.
- Ruled out: a pause closing the path: paused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

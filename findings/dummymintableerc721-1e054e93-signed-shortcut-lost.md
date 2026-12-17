---
id: dummymintableerc721-1e054e93-signed-shortcut-lost
format: 2
title: ZestyFrens users lose signed approvals after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Migration to real code stops signed approvals under EIP-8151; users retain direct approvals.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e054e938baca37bebe0f4e1b481edcd599e0701'
  name: DummyMintableERC721
  code: verified
  code_url: https://etherscan.io/address/0x1e054e938baca37bebe0f4e1b481edcd599e0701#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to switch to direct approval calls before moving their accounts to real code.
evidence_level: source
checks:
- id: name
  call: '0x1e054e938baca37bebe0f4e1b481edcd599e0701'
  fn: name()(string)
  is: ZestyFrens
  says: The deployed collection identifies itself as ZestyFrens.
  for:
  - what
- id: supply
  call: '0x1e054e938baca37bebe0f4e1b481edcd599e0701'
  fn: totalSupply()(uint256)
  is: 0
  says: The collection has no issued tokens at the pinned block.
  for:
  - notes
- id: relay
  source: '0x1e054e938baca37bebe0f4e1b481edcd599e0701'
  file: DummyMintableERC721.sol
  lines:
  - 2032
  - 2066
  has: verify(userAddress, metaTx, sigR, sigS, sigV)
  says: The relay verifies the named user, increments their nonce and self-calls with the user appended.
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1e054e938baca37bebe0f4e1b481edcd599e0701'
  file: DummyMintableERC721.sol
  lines:
  - 2088
  - 2104
  has: ecrecover(
  says: Verification requires ECDSA recovery to equal the named user, without ERC-1271.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approval
  source: '0x1e054e938baca37bebe0f4e1b481edcd599e0701'
  file: DummyMintableERC721.sol
  lines:
  - 1390
  - 1395
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: Operator approval uses the effective caller, with no signature requirement on a direct call.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: context
  source: '0x1e054e938baca37bebe0f4e1b481edcd599e0701'
  file: DummyMintableERC721.sol
  lines:
  - 2153
  - 2174
  has: sender = msg.sender;
  says: Self-calls use the appended user; other calls use the actual caller.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: override
  source: '0x1e054e938baca37bebe0f4e1b481edcd599e0701'
  file: DummyMintableERC721.sol
  lines:
  - 2213
  - 2220
  has: return ContextMixin.msgSender();
  says: The deployed contract routes ERC721 sender checks through ContextMixin.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct
  call: '0x1e054e938baca37bebe0f4e1b481edcd599e0701'
  data: '0xa22cb46500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: A read-only direct setApprovalForAll call succeeds without a signature at the pinned block.
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1e054e93, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-150, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: The constructor-deployed collection relays user signatures and retains direct operator approval
    through its effective-sender override. Zero supply does not gate this path, and pinned direct approval succeeds.
    PQ-19 INFORMATIONAL replaces LOW because users must migrate before losing the shortcut; prepare direct approvals.
    No corrections.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The relay requires user recovery, while direct approvals use the same effective caller and state update; pinned reads and constructor source establish this collection."
  claims: "47c4f445ce9481005df45726e55bd92f6858e9fbe3650940e6f390109a8846e5"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The relay requires user recovery, while direct approvals use the same effective caller and state update; pinned reads and constructor source establish this collection."
  claims: "47c4f445ce9481005df45726e55bd92f6858e9fbe3650940e6f390109a8846e5"
related: []
---

## What happens

ZestyFrens accepts signed operator approvals through its relay. Under EIP-8151, users who move to real code lose this shortcut but retain direct approvals. EIP-7702 delegations remain compatible.

## Evidence

- The [relay](https://etherscan.io/address/0x1e054e938baca37bebe0f4e1b481edcd599e0701#code) requires recovery of the named user's signature before calling the requested function.
- [Operator approvals](https://etherscan.io/address/0x1e054e938baca37bebe0f4e1b481edcd599e0701#code) also accept a direct call from the user without signature recovery.

## Reviewer notes

### Mechanism

executeMetaTransaction constructs the user's nonce-bound request, requires verify, increments the nonce and calls this contract with the user address appended. verify compares ecrecover with the named user. The final _msgSender override uses ContextMixin: self-calls extract the appended user; direct calls use msg.sender. setApprovalForAll checks that the operator differs from the user, then writes the operator approval and emits its event. No pause, role, supply, allocation or external-contract guard applies to this approval path. At block 26438999, name() is ZestyFrens and totalSupply() is 0; the approval path remains callable, as the read-only direct-call check shows. The finding does not assert token holdings or active relay traffic.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 fallback: the complete verify body uses ecrecover and has no contract-signature branch.
- Ruled out: Signature-only approvals: setApprovalForAll and the sender override preserve direct calls.
- Ruled out: A permanently closed approval path: the source has no global gate and the pinned direct eth_call succeeds despite totalSupply being 0.
- Ruled out: Fixed recovery gas: the source uses Solidity ecrecover without an explicit gas stipend. The dossier contains no replay evidence for a separate sender-gas issue.
- Ruled out: Implementation-only classification: dossier facts identify a non-proxy deployment; its name getter responds and its approval function is callable. No inference of historical relay use is made.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

---
id: orderdelegate-0bb05f5a-rotate-signer-before-migrating
format: 2
title: Order delegate's 1271 answers trust a delegate fixed at deployment
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the delegate's account takes code, and the delegate is fixed at construction with no setter.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0bb05f5a1802bcc07483fea67f74ce71771f9892"
  name: OrderDelegate
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0bb05f5a1802bcc07483fea67f74ce71771f9892#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Redeploy the delegate with a new signing delegate, or keep the delegate's account a plain key, before any migration.
evidence_level: source
checks:
- id: name
  source: "0x0bb05f5a1802bcc07483fea67f74ce71771f9892"
  file: OrderDelegate.sol
  line: 21
  has: contract OrderDelegate is
  says: the verified contract names itself OrderDelegate, over an ERC-1271-delegating base
  for: [name]
- id: recover
  source: "0x0bb05f5a1802bcc07483fea67f74ce71771f9892"
  file: ERC1271Delegated.sol
  line: 49
  has: isValidSignatureNowCalldata(signingDelegate, hash, signature)
  says: the contract's ERC-1271 answers accept only signatures of the stored signing delegate
  for: [what, evidence-1]
- id: fixed
  source: "0x0bb05f5a1802bcc07483fea67f74ce71771f9892"
  file: ERC1271Delegated.sol
  lines: [29, 32]
  has: signingDelegate = _signingDelegate
  says: the delegate is fixed in the constructor with no setter, so a migration needs a new deployment
  for: [what, action, justification]
- id: delegate
  call: "0x0bb05f5a1802bcc07483fea67f74ce71771f9892"
  fn: signingDelegate()(address)
  is: "0xd6bb3f9718d4f30ed2851c713275def7529d1411"
  says: the stored signing delegate at the block
  for: [what, evidence-2]
- id: delegate-code
  code: "0xd6bb3f9718d4f30ed2851c713275def7529d1411"
  is: empty
  says: the signing delegate's account holds no code at the block, so today it is a plain key
  for: [what, evidence-2, justification]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L495
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: the 1271 answers delegate to the stored signingDelegate (ERC1271Delegated.sol line 49), the delegate is set only in the constructor with no setter anywhere in OrderDelegate.sol or its base (the only functions are isValidSignature, pause, transfer, transferToken), and at block 26590000 the node reads signingDelegate() as 0xd6bb3f9718d4f30ed2851c713275def7529d1411 with empty code \u2014 a plain key. Nothing breaks until that account takes real code: a PQ-17 migration notice, INFORMATIONAL."
  claims: "a65ff24aea279cda0aeb7720162325ad7d63ca9ef2b4f1d6a2f9a1e75c6ada83"
related: []
---

## What happens

A verified order delegate answers ERC-1271 checks only with signatures of the signing delegate fixed at its construction, with no setter; the delegate may be an EOA or a contract.

## Evidence

- The [verified code](https://etherscan.io/address/0x0bb05f5a1802bcc07483fea67f74ce71771f9892#code) accepts a signature only when `isValidSignatureNowCalldata(signingDelegate, …)` passes, and the base fixes the delegate in its constructor.
- `signingDelegate()` reads 0xd6bb3f97…1411 at block 26,590,000, and that account holds no code — a plain key today ([the account](https://etherscan.io/address/0xd6bb3f9718d4f30ed2851c713275def7529d1411)).

## Reviewer notes

### Mechanism

OrderDelegate (OZ AccessManaged) executes order logic on behalf of its users under an AccessManager authority (authority() reads 0xe167330e…, a 9,017-byte manager): its ERC-1271 identity, which off-chain order flows can check, is answered by the ERC1271Delegated base with OZ SignatureChecker against the stored `signingDelegate` (the sweep's eq_storage). The delegate is constructor-fixed; under EIP-8151 its account with real code stops the answers with no in-place re-key.

### Checks

- Sourcify full match; paused() reads false at the block
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- No check establishes which order flow consults the ERC-1271 answers; the notice does not depend on it — any flow that checks them trusts the same fixed delegate.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from verified source (task #536, rows 421 to 500).
- 2026-12-14: #2434: read the signing delegate's code at the block — empty, so it is a plain key today; the remaining question (which flow consults the 1271 answers) has no check and does not change the notice; confirmed (parithosh:01a25f3a-cd7a, Zhipu (GLM)).

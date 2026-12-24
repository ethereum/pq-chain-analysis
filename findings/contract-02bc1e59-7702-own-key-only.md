---
id: contract-02bc1e59-7702-own-key-only
format: 2
title: Sweep wallet account stops sweeping if the account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account's key holder gives it real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02bc1e59c04a9dc6c4b4709cf261c4be171bb799'
  code: verified
  code_url: https://etherscan.io/address/0xe0758d9549b8072505292fb5a3df5d654b25b13f#code
  copies: 1520
  family: '0x6b8ea8f6a27209430608c6c6cf29c6766f28f3c921ae395b0cbd7f600601c230'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the account on its EIP-7702 delegation, or sweep it empty, before its key holder gives it real code.
evidence_level: source
checks:
- id: deleg
  code: '0x02bc1e59c04a9dc6c4b4709cf261c4be171bb799'
  is: delegation
  target: '0xe0758d9549b8072505292fb5a3df5d654b25b13f'
  says: the account is an EOA delegated by EIP-7702 to DelegatedSweepWallet
  for:
  - action
  - justification
  - what
- id: recover
  source: '0xe0758d9549b8072505292fb5a3df5d654b25b13f'
  file: src/DelegatedSweepWallet.sol
  lines:
  - 59
  - 61
  has: require(signer == address(this), "BAD_SIG");
  says: the sweep signature must recover to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyhub
  source: '0xe0758d9549b8072505292fb5a3df5d654b25b13f'
  file: src/DelegatedSweepWallet.sol
  lines:
  - 26
  - 41
  has: require(msg.sender == HUB, "ONLY_HUB");
  says: sweepTokenToCollector takes calls only from the immutable HUB
  for:
  - evidence-1
  - what
- id: sweep
  source: '0xe0758d9549b8072505292fb5a3df5d654b25b13f'
  file: src/DelegatedSweepWallet.sol
  lines:
  - 63
  - 77
  has: '(bool ok, ) = collector.call{value: amount}("");'
  says: a valid sweep sends ETH or tokens out of the account
  for:
  - action
- id: hub
  call: '0x02bc1e59c04a9dc6c4b4709cf261c4be171bb799'
  fn: HUB()(address)
  args: []
  is: '0x4587Cee778cc72869ED3c443dC48F4DeFCa3CDD9'
  says: the hub fixed in the delegate code
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x02bc1e59c04a9dc6c4b4709cf261c4be171bb799'
  is: '535919118000'
  says: the account holds some ETH at the block
  for:
  - what
- id: tx
  tx: '0x1c01005944365bf4f4cb154a014c6e71990dd85b0ec4bb72c75b380890c69326'
  to: '0x4587cee778cc72869ed3c443dc48f4defca3cdd9'
  ok: true
  says: a successful hub transaction
  for:
  - evidence-2
- id: swept
  logs: '0x02bc1e59c04a9dc6c4b4709cf261c4be171bb799'
  topic: '0xcd150de3f7e3c2d6bdf0014e57204b6572cdd54278a50ff780a56c68b8f1d547'
  from: 26061257
  to: 26061257
  count: 1
  says: this account emitted TokenSwept in that transaction's block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-02bc1e59, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the account is a delegated EOA whose key holder can still move its ETH and tokens directly;
    the card should say that through the delegate code only the fixed hub can sweep, with the account''s own signature
    (the card was edited after this answer)'
- who: reader-76, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-20 migration notice, delegated sweep wallet accepts only the account''s
    own ECDSA signature. Reader corrected what-1 per the refuter''s one objection: the key holder can still move
    funds directly; only within the delegate code is sweeping limited to the hub.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 7702 delegation to sweep code; sweepTokenToCollector onlyHub and requires recovery to address(this), no 1271; hub sweep tx cited; key holder still moves funds directly"
  claims: "75579c36a0182a6049fb067237b3e686698f48d9c989b57468f08a273ab608f0"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (8 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "f06371ffa74a86148542aa4428a5a6311b303c1bf045a8e3f631c07f0b5832d8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1,520, the accounts on the delegate at block 26,590,000, each read on the node and in its list. Judgment unchanged."
  claims: "ded26eff1f980b2ff753c5b713ffbce8556ab47cdac6e181e712096446f20584"
related: []
---

## What happens

Its key holder can move funds directly. In its sweep wallet code only a fixed hub can sweep, with a signature that recovers to the account. As a delegation this keeps working. If the account takes real code, its signatures stop counting and what it holds is locked.

## Evidence

- [sweepTokenToCollector](https://etherscan.io/address/0xe0758d9549b8072505292fb5a3df5d654b25b13f#code) takes calls only from the hub and requires the signature to recover to the account itself.
- [A hub transaction](https://etherscan.io/tx/0x1c01005944365bf4f4cb154a014c6e71990dd85b0ec4bb72c75b380890c69326) swept this account's USDT to a collector through this code.

## Reviewer notes

### Mechanism

The address is an EOA with an EIP-7702 delegation to DelegatedSweepWallet (0xe0758d95...). sweepTokenToCollector (lines 33-80) is onlyHub (msg.sender == immutable HUB, lines 26-29; HUB() reads 0x4587cee7... at the block), checks deadline and the stored nonce, hashes chain id, address(this), HUB, token, collector, amount, isNative, nonce and deadline, and requires ECDSA.recover of the eth-signed hash to equal address(this) (lines 59-61). There is no stored key and no ERC-1271 path. Under EIP-8151 the recovery still returns the account while it holds a delegation indicator; if the account took this logic as real code, recover would return nothing, the require fails, and since an account with real code cannot send transactions, nothing moves what it holds (535,919,118,000 wei at the block). The last sweep through this account was in block 26,061,257: the hub swept USDT from 13 delegated accounts, this one included (its TokenSwept log).

### Checks

- Header facts: this address alone, at block 26,438,999; 1,520 accounts delegate to this code at block 26,590,000.
- Ruled out: a direct path: the code has only sweepTokenToCollector and receive; while delegated the EOA key can also send transactions itself, which real code would end (EIP-3607).
- Ruled out: an ERC-1271 or stored-key path: none in the source (lines 1-81).
- Ruled out: breaks by itself under EIP-8151: the account holds a delegation indicator at the block, which still recovers; no replays are listed for this code.
- Ruled out: who holds the account key is not shown: the sweep transaction was sent by 0x0c9b69b6... with the accounts' authorizations, which suggests the sweep operator, but nothing on chain proves it, so whose stays empty.
- Ruled out: other copies (57 addresses run this code per the study) are their own rows; this card is this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 57 -> 1,520, every account on the delegate at block 26,590,000 (#3670).

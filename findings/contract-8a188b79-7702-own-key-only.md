---
id: contract-8a188b79-7702-own-key-only
format: 2
title: Account's ETH locks if it takes its Simple7702Account logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a188b7911bf69116d3e8757376113ea62fe9b96'
  code: verified
  code_url: https://etherscan.io/address/0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3#code
  copies: 121
  family: '0xf450103660af1dadb052965b27144db1d5e84eb302dd9d4ed9e6dcd0bd980eaf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell the holder to keep the EIP-7702 delegation, or move to logic with another key, before taking real code.
evidence_level: source
checks:
- id: deleg
  code: '0x8a188b7911bf69116d3e8757376113ea62fe9b96'
  is: delegation
  target: '0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3'
  says: the account's code is an EIP-7702 delegation to the verified Simple7702Account logic
  for:
  - action
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x8a188b7911bf69116d3e8757376113ea62fe9b96'
  is: 24
  says: 'the account has a nonce of 24: it is an EOA that has sent transactions'
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8a188b7911bf69116d3e8757376113ea62fe9b96'
  is: '24286917942000'
  says: the account holds ETH
  for:
  - evidence-3
  - what
- id: recover
  source: '0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3'
  file: 7702eip.sol
  line: 47
  has: return ECDSA.recover(hash, signature) == address(this);
  says: a signature counts only if it recovers to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: validate
  source: '0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3'
  file: 7702eip.sol
  line: 39
  has: _checkSignature(userOpHash, userOp.signature)
  says: user operations are validated with that check
  for:
  - evidence-1
  - what
- id: isvalid
  source: '0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3'
  file: 7702eip.sol
  lines:
  - 42
  - 44
  has: _checkSignature(hash, signature)
  says: ERC-1271 answers come from that check
  for:
  - evidence-1
  - what
- id: exec
  source: '0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3'
  file: 7702eip.sol
  lines:
  - 50
  - 56
  has: msg.sender == address(this) ||
  says: execute is open only to the account itself or the EntryPoint
  for:
  - evidence-2
  - what
- id: deployed
  selector: '0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3'
  fn: isValidSignature(bytes32,bytes)
  says: the deployed logic has the ERC-1271 function of this source
  for:
  - notes
- id: forward
  call: '0x8a188b7911bf69116d3e8757376113ea62fe9b96'
  fn: FORWARD_TO()(address)
  is: '0x8DD5e6816ecBb59535f8c28F611Cb3F8fB20216c'
  says: the deployed logic has the FORWARD_TO immutable of this source variant
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a188b79, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Account''s ETH locks if it takes its Simple7702Account logic as real code. This account runs Simple7702Account
    logic through an EIP-7702 delegation, which keeps working. Its user operations and ERC-1271 answers count only
    if the signature recovers to the account itself. As real code it could not sign, and EIP-3607 blocks it from
    sending: its ETH locks. Filed INFORMATIONAL PQ-20 (7702-own-key-only), impact funds-locked, whose None. Refuter:
    agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 7702eip.sol line 47 accepts only ECDSA.recover==address(this), used by userop validation (39) and isValidSignature (42-44); execute is limited to self or EntryPoint (50-56)."
  claims: "541f38ff8b1cfb5d776bed416cae2001b3643f505959e1b93121b58610a93589"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (9 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "0eb119ea00b6d1efad6c17dfa10597013900895b41462c10cf399df73e51dba3"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 121, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "5ce331cb19799bced41f6e2a24c2532ba823d8f43fd99157defdf612e399e6b7"
related: []
---

## What happens

This account runs Simple7702Account logic through an EIP-7702 delegation, which keeps working. Its user operations and ERC-1271 answers count only if the signature recovers to the account itself. As real code it could not sign, and EIP-3607 blocks it from sending: its ETH locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3#code) accepts a signature only when ECDSA recovers the account's own address; no stored key stands beside it.
- Its [execute functions](https://etherscan.io/address/0x7e6cf01e1879e4f7cd451269c4bb2f00afe0ace3#code) run calls only for the account itself or the EntryPoint.
- The [account](https://etherscan.io/address/0x8a188b7911bf69116d3e8757376113ea62fe9b96) delegates to this logic and holds ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 24) whose code is the EIP-7702 indicator to a verified Simple7702Account variant at 0x7e6c...e3 (no stored owner or signer; immutables only: FORWARD_TO, and the EntryPoint v0.8 constant). _checkSignature (7702eip.sol line 47) is true only when ECDSA.recover of the hash equals address(this); _validateSignature (line 39) uses it for user operations and isValidSignature (lines 42-44) answers from it. execute and executeBatch (BaseAccount 47-63) pass _requireForExecute (lines 50-56): the account itself or EntryPoint v0.8. This variant adds receive, which forwards incoming ETH to the immutable FORWARD_TO (lines 71-72); the account's own balance stays and is moved out only by the account's own transactions or user operations. As a delegation the account keeps signing under EIP-8151; as real code it could sign nothing through this logic and EIP-3607 stops its own transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 121 accounts delegate to this code.
- Ruled out: a stored key or ERC-1271 fallback beside the own-address check: _checkSignature (line 47) compares only with address(this), and the logic has no owner storage.
- Ruled out: a direct path for another party: execute and executeBatch accept only the account itself or the EntryPoint (lines 50-56).
- Ruled out: not in use: the account has nonce 24 and holds ETH (checks nonce, bal); this card describes this address alone, the other 121 addresses running this code are their own rows.
- Ruled out: an implementation never used alone: this address is the delegating account, not the logic.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 122 -> 121, every account on the delegate at block 26,438,999 (#3670).

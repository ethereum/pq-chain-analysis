---
id: erc20impl-c84c961d-signed-shortcut-lost
format: 2
title: AUSD holders whose accounts take real code can no longer approve a sweep
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed sweep, and only by moving its account to real code; direct transfers
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc84c961db83f1fc4d0d478a497c77e41103c0c88'
  name: ERC20Impl
  code: verified
  code_url: https://etherscan.io/address/0xc84c961db83f1fc4d0d478a497c77e41103c0c88#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the sweeper submit each holder's sweep signature before that holder's account takes real code, or move
  balances by transfer.
evidence_level: source
checks:
- id: recover
  source: '0xc84c961db83f1fc4d0d478a497c77e41103c0c88'
  file: ERC20Proxy.sol
  line: 356
  has: address from = ecrecover(sweepMsg, _vs[i], _rs[i], _ss[i]);
  says: enableSweep recovers each signer of the sweep message with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sweep-body
  source: '0xc84c961db83f1fc4d0d478a497c77e41103c0c88'
  file: ERC20Proxy.sol
  lines:
  - 359
  - 366
  has: erc20Store.setBalance(from, 0);
  says: the recovered address is marked as swept and its own balance is moved
  for:
  - action
  - evidence-1
  - what
  - whose
- id: only-sweeper
  source: '0xc84c961db83f1fc4d0d478a497c77e41103c0c88'
  file: ERC20Proxy.sol
  lines:
  - 347
  - 348
  has: onlySweeper
  says: only the sweeper may call enableSweep
  for:
  - evidence-1
  - what
- id: batch
  source: '0xc84c961db83f1fc4d0d478a497c77e41103c0c88'
  file: ERC20Proxy.sol
  lines:
  - 323
  - 332
  has: uint256 senderBalance = erc20Store.balances(msg.sender);
  says: batchTransfer moves the caller's own balance with no signature
  for:
  - evidence-2
  - justification
  - what
- id: proxy-impl
  call: '0x5f27ea7a819b452c0e49114563c26f509491f21e'
  fn: erc20Impl()(address)
  is: '0xc84c961db83f1fc4d0d478a497c77e41103c0c88'
  says: the AUSD token runs its logic at this address
  for:
  - evidence-2
  - what
- id: proxy-transfer
  selector: '0x5f27ea7a819b452c0e49114563c26f509491f21e'
  fn: transfer(address,uint256)
  says: the token has a direct transfer function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc84c961db83f1fc4d0d478a497c77e41103c0c88'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc84c961db83f1fc4d0d478a497c77e41103c0c88'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0xc84c961db83f1fc4d0d478a497c77e41103c0c88'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at the block
  for:
  - what
- id: sweeper
  call: '0xc84c961db83f1fc4d0d478a497c77e41103c0c88'
  fn: sweeper()(address)
  is: '0x36b3442f5a7b7cebbf222bc75239a11dd6d874cc'
  says: the sweeper is set at the block
  for:
  - evidence-1
- id: sweeper-code
  code: '0x36b3442f5a7b7cebbf222bc75239a11dd6d874cc'
  is: empty
  says: the sweeper and custodian account has no code
  for:
  - justification
- id: replay
  source: '0xc84c961db83f1fc4d0d478a497c77e41103c0c88'
  file: ERC20Proxy.sol
  lines:
  - 377
  - 385
  has: if (sweptSet[from]) {
  says: once enableSweep has recorded a holder, replaySweep sweeps that holder again with no signature
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-c84c961d, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: signing before migrating is not enough, since recovery happens when the sweeper submits;
    the card should say: have the sweeper submit enableSweep before the account takes real code (replaySweep then
    works without a signature), or transfer the balance directly (the card was edited after this answer)'
- who: reader-11, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC20Impl (source from EthereumHistory, marked verified by the tool), live logic of the Atlant AUSD
    proxy 0x5f27...f21e: enableSweep recovers the holder itself from a sweep signature and moves that holder''s
    own balance, with no stored or fixed key; direct transfers stay open. Moved from fixed-signer to signed-shortcut-lost
    (PQ-19, INFORMATIONAL, from HIGH). Total supply 0 at the block. Refuter disagreed on the action: a holder''s
    signature is recovered only when the sweeper submits it, so signing early does not help; I rewrote the action
    to have the sweeper submit the signature before the holder migrates (replaySweep then needs none, source lines
    377-385, new check ''replay''), and resubmitted.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: source lines show enableSweep recovers the holder and moves its balance, direct transfer exists, replaySweep needs no signature once recorded"
  claims: "cda62a34cb2376362ed214ef88e41478827757ff6a935d2ff248dde997b7995a"
related: []
---

## What happens

This token's logic lets its sweeper move a holder's whole balance once the holder has signed a fixed sweep message with ECDSA. A holder whose account takes real code can no longer give that signature; its direct transfers still work. The token has no supply at this block.

## Evidence

- [enableSweep](https://etherscan.io/address/0xc84c961db83f1fc4d0d478a497c77e41103c0c88#code) recovers each signer with ecrecover and moves that signer's balance; only the sweeper may call it.
- [batchTransfer](https://etherscan.io/address/0xc84c961db83f1fc4d0d478a497c77e41103c0c88#code) and the token's transfer let a holder move its own balance without a signature.

## Reviewer notes

### Mechanism

ERC20Impl is the logic behind the Atlant dollar (AUSD) token at 0x5f27ea7a819b452c0e49114563c26f509491f21e, whose erc20Impl() points here. enableSweep (lines 347-375), callable only by the sweeper, recovers each signature over sweepMsg (keccak of this address and "sweep", fixed at deployment) with ecrecover, marks the recovered address in sweptSet and moves its whole store balance to _to. replaySweep (lines 377-400) later sweeps addresses already in sweptSet without a new signature. The recovered address is the holder whose balance moves; it is not compared with any stored key. Under EIP-8151 a holder whose account has real code recovers to nothing, so it can no longer be added to sweptSet; an EIP-7702 delegation still recovers. The holder keeps its direct paths: transfer on the token (which calls transferWithSender here) and batchTransfer here. The sweeper and custodian are the same account, 0x36b3442f5a7b7cebbf222bc75239a11dd6d874cc, an account without code. totalSupply() is 0 at the block, so no balance can be swept today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed or stored signer key, the row's earlier claim: the recovered address is the holder itself (lines 356-366), and the code compares it with nothing but zero; completeUnlock and a custodian signer set belong to a different contract.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has neither the 1626ba7e nor the 20c13b0b selector.
- Ruled out: a gas amount fixed in the code: the source is Solidity 0.5 ecrecover, which forwards the remaining gas; no replay is listed in the dossier.
- Ruled out: a signature checked later on chain that another party relied on: the signature is checked in the same call that sweeps, and the holder can move its balance itself until then.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

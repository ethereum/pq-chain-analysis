---
id: contract-8608a089-rotate-signer-before-migrating
format: 2
title: MEV meta-transaction wallet owner must act before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner's signature stops counting if its account takes real code, and the wallet accepts no owner
  that has code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8608a089a9ec9a5483faa12a56e987901aad27ce'
  name: "MevWalletV1"
  code: verified
  code_url: https://etherscan.io/address/0x8608a089a9ec9a5483faa12a56e987901aad27ce#code
  copies: 2
  family: 4e559de50b0c624c6d2f2cbc523b90c8
  admin: '0xee8ae1f1b4b1e1956c8bda27eebce54cf0bb5eab'
value:
  usd: 9023
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner move the funds out of this wallet, with a signed meta-transaction, before its account takes
  real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x0000000000c08718718b974d644b098c19bd0064'
  file: contracts/MevWalletV1.sol
  line: 102
  has: address signer = ecrecover(h, v, r, s);
  says: the signer of a meta-transaction is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0000000000c08718718b974d644b098c19bd0064'
  file: contracts/MevWalletV1.sol
  lines:
  - 104
  - 106
  has: if (signer != owner) revert WrongSigner(signer);
  says: the recovered signer must equal the stored owner, or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: mevtx
  source: '0x0000000000c08718718b974d644b098c19bd0064'
  file: contracts/MevWalletV1.sol
  lines:
  - 210
  - 212
  has: check712(to, data, value, delegate, tip, maxBaseFee, timing, n, v, r, s);
  says: mevTx checks the signature first, before anything runs
  for:
  - action
  - evidence-1
  - what
- id: exec
  source: '0x0000000000c08718718b974d644b098c19bd0064'
  file: contracts/MevWalletV1.sol
  lines:
  - 181
  - 185
  has: '(success, data) = to.call{value: value}(data);'
  says: a meta-transaction that passes runs a call with ETH from the wallet
  for:
  - action
  - what
- id: nocontract
  source: '0x0000000000c08718718b974d644b098c19bd0064'
  file: contracts/MevWalletV1.sol
  lines:
  - 75
  - 80
  has: require(s == 0, "No contract owner");
  says: transferOwnership rejects a new owner whose extcodesize is not zero
  for:
  - action
  - evidence-2
  - justification
- id: clone
  bytecode: '0x8608a089a9ec9a5483faa12a56e987901aad27ce'
  has: 6ec08718718b974d644b098c19bd00645af4
  says: the wallet's code delegatecalls the constant address 0x0000000000c08718718b974d644b098c19bd0064
  for:
  - what
- id: owner
  call: '0x8608a089a9ec9a5483faa12a56e987901aad27ce'
  fn: owner()(address)
  is: '0xee8ae1f1b4b1e1956c8bda27eebce54cf0bb5eab'
  says: the stored owner
  for:
  - what
- id: ownercode
  code: '0xee8ae1f1b4b1e1956c8bda27eebce54cf0bb5eab'
  is: empty
  says: the owner is a plain account with no code
  for:
  - what
- id: nonce
  call: '0x8608a089a9ec9a5483faa12a56e987901aad27ce'
  fn: nonce()(uint256)
  is: '0'
  says: the wallet's meta-transaction counter is zero, so none has succeeded
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8608a089a9ec9a5483faa12a56e987901aad27ce'
  is: '5000000000000000000'
  says: the wallet holds 5 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8608a089, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MevWalletV1 clone (verified): the stored owner (a plain account) signs meta-transactions recovered
    with ecrecover; the only owner-gated function is transferOwnership and fallback/receive are empty, so no direct
    owner path moves value: PQ-17; the wallet holds about 1.2 MevWeth to cover the gas draw, so the signed exit
    is runnable; the wallet rejects any new owner that has code, including an EIP-7702 delegation (noted for the
    lead: it cannot be handed to a post-quantum smart account). whose unestablished. INFORMATIONAL PQ-17; refuter
    agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks ok: mevTx ecrecovers and requires signer==owner (l.102-106); only onlyOwner function is transferOwnership, no direct fund-moving path"
  claims: "b113afceb011a9d1e52f9ee15294e0d1fd69fc8129f58bd38bd9a1f4775bdf1b"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the meta-transaction's owner-bound ecrecover check, the code-less stored owner and the 5 ETH the signature-only path moves are read in the verified source at the block"
  claims: "64f70a8c67dc49ff658eb4cf6e11ce5808611b923fd06477dfee01630632b95c"
related: []
---

## What happens

This wallet holds 5 ETH and runs a call when its owner signs a meta-transaction. It recovers the signer with ECDSA and compares it with the stored owner, a plain account; if that account takes real code, the signature stops matching. No meta-transaction has run yet.

## Evidence

- [mevTx](https://etherscan.io/address/0x0000000000c08718718b974d644b098c19bd0064#code) recovers the signer with ecrecover and reverts unless it is the stored owner.
- [transferOwnership](https://etherscan.io/address/0x0000000000c08718718b974d644b098c19bd0064#code) rejects any new owner that has code.

## Reviewer notes

### Mechanism

The wallet is a 40-byte clone that delegatecalls the constant address 0x0000000000c08718718b974d644b098c19bd0064 (MevWalletV1); state is the clone's own. mevTx (lines 198-230) calls check712, which ecrecovers the EIP-712 hash (line 102) and reverts unless the result equals the stored owner (104-106). No ERC-1271 path exists. initialize and transferOwnership (39-47, 72-81) reject any owner with extcodesize above zero, which also rejects an EIP-7702 delegation, so the wallet cannot be handed to a post-quantum smart account. An owner whose account keeps only an EIP-7702 delegation still recovers. The owner can call transferOwnership directly (onlyOwner, line 62) but only to an account with no code; funds move only through mevTx (execute, 178-185).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the owner is never asked as a contract; check712 only ecrecovers.
- Ruled out: A direct call by the owner that moves funds: none exists; transferOwnership changes the owner only, so this is not a signed-shortcut case.
- Ruled out: Use: the wallet's nonce is 0, so no meta-transaction has succeeded; the dossier shows no calls in 90 days. It holds 5 ETH, so it is not retired.
- Ruled out: The other clone of this code (the study counts 2) has its own owner and state; not read here.
- Ruled out: Who funded the wallet is not shown by any check, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

---
id: rexroarissue1-bd53415f-rotate-signer-before-migrating
format: 2
title: NFT allowlist mint stops if its signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code, and the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd53415f6135019386f9e64b6811c4728a43655b'
  name: RexRoarIssue1
  code: verified
  code_url: https://etherscan.io/address/0xbd53415f6135019386f9e64b6811c4728a43655b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83739a8ec78f74ed2f1e6256fea391db01f1566f'
value:
  usd: 263
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbd53415f6135019386f9e64b6811c4728a43655b'
  file: contracts/project/kometh/rexroar/RexRoarIssue1.sol
  line: 276
  has: return ECDSA.recover(digest, _sign);
  says: the private-sale signature is recovered with ECDSA only
  for:
  - evidence-1
  - what
- id: compare
  source: '0xbd53415f6135019386f9e64b6811c4728a43655b'
  file: contracts/project/kometh/rexroar/RexRoarIssue1.sol
  lines:
  - 158
  - 170
  has: signer ==
  says: privateSaleMint requires the recovered address to equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xbd53415f6135019386f9e64b6811c4728a43655b'
  file: contracts/project/kometh/rexroar/RexRoarIssue1.sol
  lines:
  - 311
  - 313
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0xbd53415f6135019386f9e64b6811c4728a43655b'
  fn: owner()(address)
  is: '0x83739a8ec78f74ed2f1e6256fea391db01f1566f'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x83739a8ec78f74ed2f1e6256fea391db01f1566f'
  min: 268
  says: the owner is an account that has sent transactions
  for:
  - justification
- id: signer
  call: '0xbd53415f6135019386f9e64b6811c4728a43655b'
  fn: signer()(address)
  is: '0xf4c363b4acfb4526f236b5b8c5168e080a3128d1'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0xf4c363b4acfb4526f236b5b8c5168e080a3128d1'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: stage
  call: '0xbd53415f6135019386f9e64b6811c4728a43655b'
  fn: stage()(uint8)
  is: 2
  says: the sale is in stage 2, Public
  for:
  - what
- id: stagecheck
  source: '0xbd53415f6135019386f9e64b6811c4728a43655b'
  file: contracts/project/kometh/rexroar/RexRoarIssue1.sol
  line: 155
  has: require(stage == Stage.Private || stage == Stage.Mint, "STAGE_NMATCH");
  says: signed mints need the Private or Mint stage
  for:
  - what
- id: setstage
  source: '0xbd53415f6135019386f9e64b6811c4728a43655b'
  file: contracts/project/kometh/rexroar/RexRoarIssue1.sol
  line: 304
  has: function setStage(Stage _stage) external onlyOwner {
  says: the owner can change the stage
  for:
  - what
- id: withdraw
  source: '0xbd53415f6135019386f9e64b6811c4728a43655b'
  file: contracts/project/kometh/rexroar/RexRoarIssue1.sol
  lines:
  - 352
  - 358
  has: sendValue(payable(WALLET_A), walletABalance);
  says: the owner withdraws the contract's ETH to two fixed wallets
  for:
  - whose
- id: wallets
  source: '0xbd53415f6135019386f9e64b6811c4728a43655b'
  file: contracts/project/kometh/rexroar/RexRoarIssue1.sol
  lines:
  - 36
  - 39
  has: 0x83739A8Ec78f74Ed2f1e6256fEa391DB01F1566F;
  says: one of the two payout wallets is the owner
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bd53415f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RexRoarIssue1 mints to the allowlist only on a signature from one stored signer, which the owner
    (a live key) replaces with setSigner; signed mints are closed until the owner reopens them: INFORMATIONAL under
    PQ-17 (was LOW); whose operator. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateSaleMint/delegateMint require signer == ECDSA.recover (RexRoarIssue1.sol:158-170, 276); stage()=2 Public reopenable by live owner via setStage; setSigner (311) lets owner rotate"
  claims: "8d6523a07f0421a3a3fb1195aa76428956f7240cb65594f2290e0bdd8c71ad79"
related: []
---

## What happens

This NFT sale mints allowlisted buyers on an ECDSA signature from one stored signer key. Its stage is public at this block, so signed mints are closed until the owner reopens them. If the signer's account takes real code, signed mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [privateSaleMint and delegateMint](https://etherscan.io/address/0xbd53415f6135019386f9e64b6811c4728a43655b#code) require the ECDSA-recovered address to equal the stored signer; setSigner lets the owner replace it.

## Reviewer notes

### Mechanism

privateSaleMint (lines 147-186) and delegateMint (lines 191-231) require stage Private or Mint, then require signer == _verifyPrivateSale(...), which hashes an EIP-712 PrivateSale message and returns ECDSA.recover(digest, sig) (line 276; OpenZeppelin ECDSA calls ecrecover, line 169). There is no ERC-1271 path. signer is a storage variable set in the constructor and by setSigner (lines 311-313, onlyOwner). At block 26,438,999 stage() is 2 (Public), so both signed paths revert on the stage check; the owner (an EOA with nonce 268) can reopen them with setStage (line 304) and can replace the signer with setSigner. The signer 0xf4c363b4acfb4526f236b5b8c5168e080a3128d1 has no code and nonce 0 (never sent a transaction, presumed live). The contract's ETH is mint proceeds that withdrawAll (owner only) splits between two fixed team wallets.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: _verifyPrivateSale only calls ECDSA.recover (lines 254-277).
- Ruled out: path closed for good: the stage is Public, but the owner is a live EOA and setStage can reopen the private stages.
- Ruled out: something failing with nobody migrating: the recovery forwards all gas through Solidity's ecrecover; the dossier lists no replays and no calls in 90 days.
- Ruled out: a direct path for buyers: mintTo (lines 135-142) lets the owner or an authorized address mint without a signature, but buyers have no unsigned allowlist path; publicSaleMint is a separate open sale.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

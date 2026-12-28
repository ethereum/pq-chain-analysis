---
id: bridgeqanx-aaa4940a-fixed-signer
format: 2
title: "QANX bridge users can't be paid once the bridge's one signer takes real code"
status: confirmed
severity: CRITICAL
justification: "If the key takes real code, no QANX bridge user can be paid from the 584,440 held; no function replaces the key."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  name: BridgeQANX
  code: verified
  code_url: https://etherscan.io/address/0xaaa4940aa878d932d3482bf1de332e1d50c15aaa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: "Pay users out through a new bridge before the signer's account takes real code; setSigner reverts for every caller."
evidence_level: source
checks:
- id: recover
  source: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  file: BridgeQANX.sol
  line: 44
  has: return amount < signers[ecrecover(txid, v, r, s)];
  says: verifySignature recovers the signer with ecrecover and compares it with the stored signer limit
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  file: BridgeQANX.sol
  line: 81
  has: require(verifySignature(txid, signature, amount), "ERR_SIG");
  says: bridgeWithdraw requires verifySignature to pass before it transfers
  for:
  - evidence-1
  - what
- id: payout
  source: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  file: BridgeQANX.sol
  line: 88
  has: require(_qanx.transfer(beneficiary, amount - fee), "ERR_TXN");
  says: bridgeWithdraw transfers QANX to the beneficiary after the check
  for:
  - what
- id: no-1271
  bytecode: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer-limit
  storage: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  slot: '0x5261b3be18c0f5561f631648756d030cffb29dd5aea0ed6b3ceb58bcdae99203'
  is: '580000'
  says: the signer entry for 0x68e8198d5b3b3639372358542b92eb997c5c314a is 580,000 at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x68e8198d5b3b3639372358542b92eb997c5c314a'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-guard
  source: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  file: BridgeQANX.sol
  line: 22
  has: require(signer != address(0) && signers[msg.sender] == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
  says: setSigner requires the caller's own signer limit to be the maximum uint256
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-reverts
  call: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  fn: setSigner(address,uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x68e8198d5b3b3639372358542b92eb997c5c314a'
  reverts: true
  says: setSigner called from the signer account reverts at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: old-signer-now
  storage: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  slot: '0x332e7475efdedcb30973e8b77495336e23550d2d10684760ed8fb90efffe343f'
  is: '0'
  says: the earlier signer 0xa08e4106629e6958046a8eda215a0c54ad47f02c has limit 0 at the block
  for:
  - notes
- id: setter-reverts-old
  call: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  fn: setSigner(address,uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0xa08e4106629e6958046a8eda215a0c54ad47f02c'
  reverts: true
  says: setSigner called from 0xa08e4106629e6958046a8eda215a0c54ad47f02c reverts at the block
  for:
  - notes
- id: deployer-max
  storage: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  slot: '0x5261b3be18c0f5561f631648756d030cffb29dd5aea0ed6b3ceb58bcdae99203'
  is: '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  at: 13521516
  says: the constructor gave the deployer the maximum limit at deployment
  for:
  - notes
- id: deployer-max-before
  storage: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  slot: '0x5261b3be18c0f5561f631648756d030cffb29dd5aea0ed6b3ceb58bcdae99203'
  is: '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  at: 15732204
  says: the deployer's limit was the maximum just before its setSigner call
  for:
  - notes
- id: deployer-limit-after
  storage: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  slot: '0x5261b3be18c0f5561f631648756d030cffb29dd5aea0ed6b3ceb58bcdae99203'
  is: '580000'
  at: 15732205
  says: the deployer's setSigner call lowered its limit to 580,000
  for:
  - notes
- id: old-signer-after
  storage: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  slot: '0x332e7475efdedcb30973e8b77495336e23550d2d10684760ed8fb90efffe343f'
  is: '5000000000000000000000000'
  at: 13521534
  says: the first setSigner call gave 0xa08e4106629e6958046a8eda215a0c54ad47f02c a 5e24 limit
  for:
  - notes
- id: old-signer-zero
  storage: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  slot: '0x332e7475efdedcb30973e8b77495336e23550d2d10684760ed8fb90efffe343f'
  is: '0'
  at: 14800942
  says: the second setSigner call set 0xa08e4106629e6958046a8eda215a0c54ad47f02c to 0
  for:
  - notes
- id: tx-deploy
  tx: '0x5287d0631abc3ef44082388ebfbc8d4062251ab53843b36cbfb37bacdbde4758'
  ok: true
  says: the contract's creation transaction succeeded at block 13,521,516
  for:
  - notes
- id: tx-set-1
  tx: '0x6edde45ee1d94baeb2805ffe4ec30cbbd1b91f8307b157e944fb2d017874d809'
  to: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  ok: true
  says: a setSigner transaction to the contract succeeded at block 13,521,534
  for:
  - notes
- id: tx-set-2
  tx: '0x61d16a2db8e7169b9c013400c4231ca148eba0608cc482d75afb26fe248a3fee'
  to: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  ok: true
  says: a setSigner transaction to the contract succeeded at block 14,800,942
  for:
  - notes
- id: tx-set-3
  tx: '0x503ad522dd786f60002abfe76853e33505332374f8df922134416e23dc4479f8'
  to: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  ok: true
  says: a setSigner transaction to the contract succeeded at block 15,732,205
  for:
  - notes
- id: qanx-balance
  call: '0xaaa7a10a8ee237ea61e8ac46c50a8db8bcc1baaa'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  is: '584440954876311090750302'
  says: the contract holds 584,440.95 QANX at the block
  for:
  - evidence-3
- id: fee-info
  call: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  fn: getFeeInfo()(uint256[2])
  is:
  - 2
  - '32447935700063454248530298'
  says: the fee is 2 percent and feesCollected is 32,447,935.7 QANX
  for:
  - notes
- id: withdraw-fees-reverts
  call: '0xaaa4940aa878d932d3482bf1de332e1d50c15aaa'
  fn: withdrawFees(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x68e8198d5b3b3639372358542b92eb997c5c314a'
  reverts_with: 'ERC20: transfer amount exceeds balance'
  says: withdrawFees called by the signer reverts because the contract holds less QANX than feesCollected
  for:
  - notes
- id: "who-sends"
  source: "0xaaa4940aa878d932d3482bf1de332e1d50c15aaa"
  file: "BridgeQANX.sol"
  line: 78
  has: "bytes32 txid = keccak256(abi.encode(msg.sender, depositChainId, block.chainid, _nonces[msg.sender][depositChainId][block.chainid]++, beneficiary, amount));"
  says: "bridgeWithdraw acts for its sender: bridge users send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-aaa4940a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to root issue fixed-signer (PQ-17, INFORMATIONAL): BridgeQANX''s only active signer key cannot
    be rotated because setSigner requires the caller''s limit to be max uint256 while the signer''s limit is 580,000
    (max was lowered at block 15,732,205), so the key is fixed. At block 26,438,999 verifySignature is ecrecover-only
    with no ERC-1271 path, the signer has no code, signed withdrawals are capped under 580,000 base units, and withdrawFees
    reverts; the contract holds 584,440.95 QANX. EIP-8151 makes bridgeWithdraw revert ERR_SIG once the signer account
    takes real code; an EIP-7702 delegation keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: verifySignature recovers ecrecover against signer limits; signer 0x68e8 limit 580,000 cannot call setSigner (needs max uint), signer code-less, no ERC-1271; holds 584,440.95 QANX."
  claims: "aa62ac295e4f41642d1f38a33e2d223e7592631e2c4c69c692b7dab3df6b8769"
- who: "skylenet:T-01a2bd7a-e8a0-70eb-9fba-4af11aa7fb49, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature, setSigner guard/reverts, signer limit 580,000, balance and tx history checked; key fixed, no setter; unfixed third-party fits."
  claims: "4aca4dcf5eccc7e5180ba84520b53b8a2df350832d9d748762676557b3fb06bf"
related: []
---

## What happens

BridgeQANX holds 584,440.95 QANX and pays bridge users only on a signature from its one listed signer. If that account takes real code, no payout can pass again and users can't make it vouch. Nobody can add a signer or upgrade. That signer may already sign for at most 580,000 wei per payout.

## Evidence

- [verifySignature](https://etherscan.io/address/0xaaa4940aa878d932d3482bf1de332e1d50c15aaa#code) recovers the signer with ecrecover and accepts it when the amount is below its stored limit; the code never asks the signer.
- [setSigner](https://etherscan.io/address/0xaaa4940aa878d932d3482bf1de332e1d50c15aaa#code) requires the caller's own limit to be the maximum; signer 0x68E8…314a is limited to 580,000 wei, so its call reverts.
- The [contract](https://etherscan.io/address/0xaaa4940aa878d932d3482bf1de332e1d50c15aaa#code) holds 584,440.95 QANX at the block; [0x68E8…314a](https://etherscan.io/address/0x68e8198d5b3b3639372358542b92eb997c5c314a) has no code.

## Reviewer notes

### Mechanism

bridgeWithdraw (BridgeQANX.sol line 75) builds txid from msg.sender, depositChainId, block.chainid, the caller's nonce, beneficiary and amount (line 78) and calls verifySignature (line 81). verifySignature (line 27) splits r and vs, masks s, derives v and returns amount < signers[ecrecover(txid, v, r, s)] (line 44); signers is the slot-0 mapping (line 13). The constructor sets signers[msg.sender] to the maximum uint256 (line 17). setSigner (line 21) requires signers[msg.sender] == that maximum (line 22) and writes signers[signer] = limit (line 23). At block 26,438,999 signers[0x68e8198d5b3b3639372358542b92eb997c5c314a] is 580,000 and that account has no code; signers[0xa08e4106629e6958046a8eda215a0c54ad47f02c] is 0. setSigner called from either reverts. The three setSigner transactions on record set 0xa08e… to 5e24, then 0, and the deployer to 580,000; none sets the maximum. Neither ERC-1271 selector is in the code. Under EIP-8151 ecrecover returns no address for an account with real code, so bridgeWithdraw reverts ERR_SIG; a delegated account still recovers. Amended text: bridge users need the key's signature and lose the withdrawal when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated CRITICAL: the QANX held is paid only on this signature, with no admin, setter or exit. The limit of 580,000 wei per payout already keeps most of it out of reach; that is its state today, which never decides the rating.

### Checks

- Ruled out: a direct path to the held QANX: withdrawFees from the deployer reverts with ERC20: transfer amount exceeds balance because feesCollected (32,447,935.7 QANX) exceeds the contract's QANX balance (584,440.95 QANX).
- Ruled out: a higher withdrawal limit: amount < signers[recovered], and the signer's entry is 580,000, so that signer's withdrawals are under 580,000 wei per call.
- Ruled out: the signed path is not closed at the block: the signer account has no code and its entry is nonzero, so its signatures are accepted for amounts below 580,000 wei.
- Ruled out: a fixed gas amount: verifySignature forwards all gas to ecrecover (line 44), so the gas change alone does not break it.
- Ruled out: a proxy or upgrade path: the tool found no proxy slots and no upgrade selector; the address holds the QANX itself.
- Ruled out: a copy in use: the dossier has no copies; this address is the one holding the QANX and the one with the transaction history.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL: the QANX held is paid to users only on one signer's signature, with no admin, setter or exit (the census on #6058).

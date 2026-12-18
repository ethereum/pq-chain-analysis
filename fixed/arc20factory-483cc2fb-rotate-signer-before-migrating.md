---
id: arc20factory-483cc2fb-rotate-signer-before-migrating
format: 2
title: Token bridge stops minting if one of its signers moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; the owner can swap that signer out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x483cc2fbc0cb4f1961847078baaf9c684df09ceb'
  name: ARC20Factory
  code: verified
  code_url: https://etherscan.io/address/0x483cc2fbc0cb4f1961847078baaf9c684df09ceb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2f0237da8a4196772a243d47443eb27f64743622'
value:
  usd: 162
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner swap a signer out with removeSigner and addSigner before that signer's account takes real
  code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x483cc2fbc0cb4f1961847078baaf9c684df09ceb'
  file: factory.sol
  lines:
  - 92
  - 93
  has: address signer = ecrecover(digest, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover and the recovered address must be authorized
  for:
  - evidence-1
  - justification
  - what
- id: all
  source: '0x483cc2fbc0cb4f1961847078baaf9c684df09ceb'
  file: factory.sol
  line: 84
  has: require(v.length == signers.length, "invalid signatures");
  says: mint takes exactly one signature per stored signer
  for:
  - evidence-1
  - justification
  - what
- id: count
  storage: '0x483cc2fbc0cb4f1961847078baaf9c684df09ceb'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signer list holds three addresses
  for:
  - what
- id: mintcall
  source: '0x483cc2fbc0cb4f1961847078baaf9c684df09ceb'
  file: factory.sol
  line: 100
  has: ARC20(token).mint(to, amount);
  says: after the signatures pass, the factory mints the token
  for:
  - what
- id: remove
  source: '0x483cc2fbc0cb4f1961847078baaf9c684df09ceb'
  file: factory.sol
  lines:
  - 139
  - 157
  has: function removeSigner(address account) external onlyOwner {
  says: the owner can remove a signer, which shrinks the list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add
  source: '0x483cc2fbc0cb4f1961847078baaf9c684df09ceb'
  file: factory.sol
  lines:
  - 129
  - 137
  has: function addSigner(address account) external onlyOwner {
  says: the owner can add a signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x483cc2fbc0cb4f1961847078baaf9c684df09ceb'
  fn: owner()(address)
  is: '0x2f0237da8a4196772a243d47443eb27f64743622'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x2f0237da8a4196772a243d47443eb27f64743622'
  is: 25
  says: the owner has sent 25 transactions, so its key is live
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x2f0237da8a4196772a243d47443eb27f64743622'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: fee
  source: '0x483cc2fbc0cb4f1961847078baaf9c684df09ceb'
  file: factory.sol
  line: 106
  has: require(msg.value >= fee, "invalid ether");
  says: burns pay an ETH fee to the factory
  for:
  - whose
- id: withdraw
  source: '0x483cc2fbc0cb4f1961847078baaf9c684df09ceb'
  file: factory.sol
  line: 114
  has: function withdraw(address to) external onlyOwner {
  says: only the owner can withdraw the ETH held
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x483cc2fbc0cb4f1961847078baaf9c684df09ceb'
  is: '90000000000000000'
  says: the factory holds 0.09 ETH of fees
  for:
  - whose
- id: tx
  tx: '0xd41f748f611d4bdf18f6f5b8d148f1c6a8f5acb023d30c0ed738c2c162a2cac5'
  to: '0x483cc2fbc0cb4f1961847078baaf9c684df09ceb'
  ok: true
  says: a mint with three signatures succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-483cc2fb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ARC20 factory (verified): mint needs ECDSA signatures from all three stored signers (no code); open,
    no flag, pause or window; idle 90 days. The live owner (25 txs) can removeSigner and addSigner. 0.09 ETH burn
    fees, owner-withdrawn (operator). PQ-17, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ARC20 factory (verified): mint needs ECDSA signatures from all three stored signers (no code); open, no flag, pause or window; idle 90 days. The live owner (25 txs) can removeSigner and addSigner. ..."
  claims: "37f950c7082449e8e8e1407c0a2648eeef402d0c4074c3e437725e6848f76f2c"
related: []
---

## What happens

This factory mints its bridged tokens only when every one of its three stored signers signs with ECDSA. If one signer's account takes real code, every mint fails until the owner removes that signer; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x483cc2fbc0cb4f1961847078baaf9c684df09ceb#code) needs one signature per stored signer, each recovered with ecrecover and required to be authorized.
- The [owner](https://etherscan.io/address/0x2f0237da8a4196772a243d47443eb27f64743622), an account that has sent 25 transactions, can remove and add signers.
- A [mint](https://etherscan.io/tx/0xd41f748f611d4bdf18f6f5b8d148f1c6a8f5acb023d30c0ed738c2c162a2cac5) carrying three signatures succeeded.

## Reviewer notes

### Mechanism

mint (factory.sol, lines 83-103) requires v.length == signers.length, marks the EIP-712 digest used, and recovers each signature with ecrecover; each recovered address must be authorized and distinct, then the factory calls ARC20.mint, which only the factory may call. At block 26,438,999 the signer list holds three addresses (slot 7 length 3; signers(0..2) all authorized), each an account with no code and nonce 0, so presumed live. There is no pause, cap or window on mint; only replay protection by digest. addSigner and removeSigner (lines 129-157) are onlyOwner; the owner is an account without code with nonce 25. Removing a signer shrinks the list, so the remaining signers' signatures pass alone. The ETH held comes from burn fees (line 106) and only the owner can withdraw it (line 114).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: mint has none (lines 90-98).
- Ruled out: a signature another party already relies on (rechecked later): if a signer migrates, the owner removes it and the other signers' existing signatures still pass, since the count check follows the list length.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the gas available.
- Ruled out: a sender gas-limit failure: the dossier lists no replays and no calls in the last 90 days; the example mint used a 231,682 gas limit, not measured under the change.
- Ruled out: copies: the dossier lists no other address running this code; the ARC20 token 0x2b70026c8469187e07e3f82b498036df266d10ef (electron, total supply 4,000e18) names this address as its factory.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: mevwalletv1-2ea66a66-rotate-signer-before-migrating
format: 2
title: MevWalletV1 clone checks signatures against a stored owner
status: candidate
severity: INFORMATIONAL
justification: The recovered signer is compared with the stored owner, an address with no code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ea66a667e258594a05c94345775a02c5fb1b74c'
  name: MevWalletV1
  code: bytecode
  code_url: https://etherscan.io/address/0x2ea66a667e258594a05c94345775a02c5fb1b74c#code
  copies: 1
  admin: '0xee8ae1f1b4b1e1956c8bda27eebce54cf0bb5eab'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0x00000000004096437c84e1b0927d5ed44f45f6b3'
  file: contracts/MevWalletV1.sol
  line: 6
  has: contract MevWalletV1 is Mevitize {
  says: the implementation declares contract MevWalletV1
  for:
  - name
  - what
- id: clone
  bytecode: '0x2ea66a667e258594a05c94345775a02c5fb1b74c'
  has: 4096437c84e1b0927d5ed44f45f6b3
  says: the runtime code embeds the implementation address without its leading zero bytes
  for:
  - name
  - what
- id: mev-header
  source: '0x00000000004096437c84e1b0927d5ed44f45f6b3'
  file: contracts/MevWalletV1.sol
  line: 199
  has: function mevTx(
  says: mevTx is declared here
  for:
  - what
- id: call-line
  source: '0x00000000004096437c84e1b0927d5ed44f45f6b3'
  file: contracts/MevWalletV1.sol
  line: 213
  has: check712(to, data, value, delegate, tip, maxBaseFee, timing, n, v, r, s);
  says: mevTx calls check712
  for:
  - what
- id: check-header
  source: '0x00000000004096437c84e1b0927d5ed44f45f6b3'
  file: contracts/MevWalletV1.sol
  line: 86
  has: function check712(
  says: check712 is declared here
  for:
  - evidence-1
- id: recover-line
  source: '0x00000000004096437c84e1b0927d5ed44f45f6b3'
  file: contracts/MevWalletV1.sol
  line: 102
  has: address signer = ecrecover(h, v, r, s);
  says: check712 recovers a signer with ecrecover
  for:
  - what
- id: compare-line
  source: '0x00000000004096437c84e1b0927d5ed44f45f6b3'
  file: contracts/MevWalletV1.sol
  line: 106
  has: if (signer != owner) revert WrongSigner(signer);
  says: the recovered address is compared with owner
  for:
  - evidence-1
  - justification
  - what
- id: owner-read
  call: '0x2ea66a667e258594a05c94345775a02c5fb1b74c'
  fn: owner()(address)
  is: '0xee8ae1f1b4b1e1956c8bda27eebce54cf0bb5eab'
  says: owner() reads this address
  for:
  - justification
  - what
- id: owner-code
  code: '0xee8ae1f1b4b1e1956c8bda27eebce54cf0bb5eab'
  is: empty
  says: the owner account has no code
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0xee8ae1f1b4b1e1956c8bda27eebce54cf0bb5eab'
  min: 1
  says: the owner account has sent transactions
  for:
  - what
- id: wallet-nonce
  call: '0x2ea66a667e258594a05c94345775a02c5fb1b74c'
  fn: nonce()(uint256)
  is: '1'
  says: the wallet nonce reads 1
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2ea66a667e258594a05c94345775a02c5fb1b74c'
  is: '0'
  says: the ETH balance reads 0
  for:
  - what
- id: transfer-header
  source: '0x00000000004096437c84e1b0927d5ed44f45f6b3'
  file: contracts/MevWalletV1.sol
  line: 72
  has: function transferOwnership(address newOwner) public onlyOwner {
  says: transferOwnership is declared with onlyOwner
  for:
  - notes
- id: owner-modifier
  source: '0x00000000004096437c84e1b0927d5ed44f45f6b3'
  file: contracts/MevWalletV1.sol
  line: 65
  has: require(msg.sender == owner || msg.sender == address(this));
  says: onlyOwner requires the caller to be owner or the wallet itself
  for:
  - notes
- id: no-1271
  bytecode: '0x00000000004096437c84e1b0927d5ed44f45f6b3'
  has: 1626ba7e
  absent: true
  says: the implementation runtime code holds no 1626ba7e sequence
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x2ea66a66, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: remark: action is empty; a notice normally says what to do first, but the author states nobody is
    sure of the fix'
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The recovered signer is compared with the stored owner, an address with
    no code. (candidate); the refuter was agree, with these remarks the reader accepted as wording or stated limits:
    remark: action is empty; a notice normally says what to do first, but the author states nobody is sure of the
    fix.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: check712 (line 102-106) ecrecovers and compares with owner; owner() reads a codeless address with nonce 66; wallet nonce 1, balance 0."
  claims: "53be406e0dc75f8365bd436d132cbaedc27e7b68cfa5fd18b7048961165d9cff"
related: []
---

## What happens

mevTx on this MevWalletV1 clone recovers a signer and compares it with owner. owner() reads an address with no code that has sent transactions. The wallet nonce reads 1 and its ETH balance reads 0.

## Evidence

- [check712](https://etherscan.io/address/0x00000000004096437c84e1b0927d5ed44f45f6b3#code) compares the recovered address with owner at line 106.

## Reviewer notes

### Mechanism

Checks name-line, clone, mev-header, call-line, recover-line and compare-line show the clone runs MevWalletV1, mevTx calls check712, and check712 compares the ecrecover result with owner. owner-read, owner-code and owner-nonce show the stored owner. transfer-header and owner-modifier show the setter and its guard line.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271: the implementation's runtime code has no 1626ba7e byte sequence.

### Questions

- mevTx also requires a base fee, timing window, value and nonce taken from the caller's arguments, and a subsidize modifier; none of these is read here, so the state of the signed path is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

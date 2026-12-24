---
id: transferdelegate-ffbb5230-7702-own-key-only
format: 2
title: TransferDelegate account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0xffbb52300531f808041305492b6474e8d9070569'
  name: TransferDelegate
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xf9b681edbe2260b5e508c78ad56878432cd548fc#code
  proxy_of: null
  copies: 11038
  family: '0x0cbcae59c26008edd8dfba20412a7a37be9b9654186b6f19094cbce8a3341dbf'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xffbb52300531f808041305492b6474e8d9070569'
  is: delegation
  target: '0xf9b681edbe2260b5e508c78ad56878432cd548fc'
  says: the account's code is an EIP-7702 delegation to 0xf9b681ed
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xffbb52300531f808041305492b6474e8d9070569'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xffbb52300531f808041305492b6474e8d9070569'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: name
  source: '0xf9b681edbe2260b5e508c78ad56878432cd548fc'
  file: TransferDelegate.sol
  has: contract TransferDelegate is SignerERC7702 {
  says: the verified logic is TransferDelegate
  for:
  - name
  - what
  line: 9
- id: sig
  source: '0xf9b681edbe2260b5e508c78ad56878432cd548fc'
  file: TransferDelegate.sol
  has: bool valid = _rawSignatureValidation(digest.toEthSignedMessageHash(), signature);
  says: a signed transfer checks its signature
  for:
  - evidence-1
  - what
  line: 27
- id: own
  source: '0xf9b681edbe2260b5e508c78ad56878432cd548fc'
  file: SignerERC7702.sol
  has: return address(this) == recovered && err == ECDSA.RecoverError.NoError;
  says: the signature must recover to the account itself
  for:
  - what
  - evidence-1
  - justification
  - action
  line: 23
- id: self
  source: '0xf9b681edbe2260b5e508c78ad56878432cd548fc'
  file: TransferDelegate.sol
  has: require(msg.sender == address(this), "Invalid authority");
  says: the unsigned transfer runs only when the account calls itself
  for:
  - evidence-2
  - what
  line: 38
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: n90
  nonce: '0xffbb52300531f808041305492b6474e8d9070569'
  at: 25942000
  is: 0
  says: the account's nonce was 0 ninety days before the block
  for:
  - notes
- id: gas
  source: '0xf9b681edbe2260b5e508c78ad56878432cd548fc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: address signer = ecrecover(hash, v, r, s);
  line: 148
  says: OpenZeppelin ECDSA calls ecrecover with no fixed gas budget
  for:
  - notes
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed transfer needs recovery to address(this) (SignerERC7702.sol:23); unsigned transfer needs msg.sender == address(this) (TransferDelegate.sol:38); node ok"
  claims: "053515efcdc2e258320ee4967756367ef16a3482d6ad05d73f473fbd5303f48f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (572 to 11,038) and family (now keyed by the delegate) changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "dd4354e93ab3768fbe42b9b21d33c9fda8ada6666cd98590d336534925d7a55c"
related: []
---

## What happens

This account runs TransferDelegate through an EIP-7702 delegation, which keeps working. A transfer runs only with a signature that recovers to the account itself, or when it calls itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [verified logic](https://etherscan.io/address/0xf9b681edbe2260b5e508c78ad56878432cd548fc#code) moves funds on a signature only when it recovers the account's own address.
- Its [unsigned transfer](https://etherscan.io/address/0xf9b681edbe2260b5e508c78ad56878432cd548fc#code) runs only when the account calls itself; no owner or stored key exists.
- The [account](https://etherscan.io/address/0xffbb52300531f808041305492b6474e8d9070569) delegates to this logic, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to TransferDelegate 0xf9b681edbe2260b5e508c78ad56878432cd548fc (verified). transfer(token, amount, to, signature) requires _rawSignatureValidation (line 27), which accepts only a signature that recovers to address(this) (SignerERC7702 line 23); transfer(token, amount, to) requires msg.sender == address(this) (line 38). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 572 new accounts delegating to 0xf9b681edbe2260b5e508c78ad56878432cd548fc; XATU's code changes show 11,038 accounts on it at the block.
- Ruled out: another key, owner or module: every signed path compares the recovered address with address(this) only; the unsigned path requires msg.sender == address(this).
- Ruled out: breaks-by-itself: OpenZeppelin ECDSA.recover forwards all gas to the precompile.
- In use: nonce 0 at block 25,942,000 (90 days before) and 1 at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #557, row 76 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): every path that moves value needs the own key or a call from the account itself, and the nonce moved in the 90 days.
- 2026-12-24: copies 572 -> 11,038, every account on the delegate at block 26,590,000 (#3670).

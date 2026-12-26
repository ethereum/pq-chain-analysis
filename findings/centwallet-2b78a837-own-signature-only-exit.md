---
id: centwallet-2b78a837-own-signature-only-exit
format: 2
title: Cent wallets lock if all linked keys take real code and no admin calls them
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; an admin sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  name: CentWallet
  code: verified
  code_url: https://etherscan.io/address/0x2b78a837c37549539c62ab54a235a8e19fea812f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 70053
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Tell wallet holders to withdraw, or link a key without real code, before moving their linked keys to real code.
evidence_level: source
checks:
- id: deposit
  source: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  file: CentWallet.sol
  line: 74
  has: wallets[walletID].balance += msg.value;
  says: deposits are credited to a wallet
  for:
  - what
  - whose
- id: escrow
  call: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  fn: getEscrowBalance()(uint256)
  args: []
  is: '0'
  says: nothing is in the admins' escrow
  for:
  - what
  - whose
- id: wd-admin
  source: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  file: CentWallet.sol
  line: 170
  has: uint8[] v, bytes32[] r, bytes32[] s) onlyAdmin public
  says: withdraw is sent by an admin
  for:
  - what
- id: wd-sig
  source: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  file: CentWallet.sol
  lines:
  - 187
  - 189
  has: getWithdrawDigest(walletID, recipient, value, nonce), v[i], r[i], s[i]
  says: withdraw recovers the signer of the withdraw digest
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wd-linked
  source: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  file: CentWallet.sol
  line: 196
  has: wallet.linked[signer] &&
  says: the signer must be linked to the wallet
  for:
  - evidence-1
  - justification
  - what
- id: link-sig
  source: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  file: CentWallet.sol
  line: 107
  has: if (wallet.linked[signer] || walletID == getWalletDigest(nameIDs[i], signer)) {
  says: a new key is linked only on a linked or root key's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  file: CentWallet.sol
  line: 246
  has: return ecrecover(prefixedMessage, v, r, s);
  says: signatures are recovered with ecrecover
  for:
  - what
- id: no-1271
  bytecode: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  is: '38820242678360842553'
  says: the contract holds 38.82 ETH
  for:
  - what
- id: link-admin
  source: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  file: CentWallet.sol
  line: 87
  has: uint8[] v, bytes32[] r, bytes32[] s) onlyAdmin public
  says: link is sent by an admin, so a holder cannot link a new key itself
  for:
  - what
  - justification
  - notes
- id: admin-gate
  source: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  file: CentWallet.sol
  line: 21
  has: require(isAdmin[msg.sender]);
  says: onlyAdmin admits only addresses marked as admins as the sender
  for:
  - what
  - justification
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: admin-pay
  source: '0x2b78a837c37549539c62ab54a235a8e19fea812f'
  file: CentWallet.sol
  line: 197
  has: recipient.send(value)
  says: withdraw pays only the signed recipient and pays the admin nothing
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-2b78a837, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CentWallet (38.82 ETH): a wallet pays out only on the ECDSA signature of a key linked to that
    wallet, so a key holder that moves its account to real code locks its own balance. Re-rated HIGH to INFORMATIONAL,
    PQ-16. No calls in the 90 days. Refuter agreed with no objection; it noted the admin submits users'' signed
    debit vouchers later, a possible separate PQ-15 issue, added by the reader as its own row.'
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and link are onlyAdmin (lines 21, 87, 170); withdraw needs a linked signer (196), link a linked or root signer (107), by ecrecover (246); node reads pass"
  claims: "38214779d7808614fb08c4d8046aed1853087e43a7aca27fe0b4f248cf2e7b0c"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: an admin sends withdraw and link; withdraw pays only the signed recipient and pays the admin nothing, so the admin is a set party that earns nothing and no-vouch stays"
  claims: "bd3123e025b8c195e6d24edfd0b7bc2ef1e43b5ca9faa4f5bae3ee9ae093b65b"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "bd3123e025b8c195e6d24edfd0b7bc2ef1e43b5ca9faa4f5bae3ee9ae093b65b"
related: []
---

## What happens

It holds 38.82 ETH in user wallets. An admin pays out, or links a new key, only on the ECDSA signature of a linked key or the root key; the admin is a set party and earns nothing. If all of a wallet's keys have real code, they cannot vouch in the admin's call; warming does not help.

## Evidence

- [withdraw and link](https://etherscan.io/address/0x2b78a837c37549539c62ab54a235a8e19fea812f#code) accept only an ecrecover signature from a key linked to the wallet or the wallet's root key.

## Reviewer notes

### Mechanism

deposit credits msg.value to a wallet (line 74). withdraw is onlyAdmin (line 170): it recovers the signer with ecrecover over the withdraw digest (lines 187-189, 246) and pays only if wallet.linked[signer] (line 196). link is onlyAdmin (line 87) and adds a key only on a signature from a key already linked or from the root key (line 107). The admins' escrow is 0 at the block. Under the amended text the sender of withdraw and link is always an admin (onlyAdmin, line 21; lines 170 and 87), never the holder. The admin is a set party that earns nothing: withdraw pays only the signed recipient (check admin-pay), and link adds a key only. The admin loses nothing if the check fails, so the holder cannot count on a vouch and no-vouch stays under the owner's sender ruling; warming does not help because the recovery fails on the missing vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the runtime code has no isValidSignature selector.
- Ruled out: Same act by direct call: withdraw and link are onlyAdmin (lines 21, 87, 170), so a holder cannot send them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: #3673: kept with unfixed: no-vouch under the lead's ruling: only an admin sends withdraw and link, so the holder's linked keys cannot be made to vouch.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: an admin sends and earns nothing; stays no-vouch.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.


---
id: walletsimple-8aa60020-wallets-fixed-signers
format: 2
title: Wallet locks if all three of its signers move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if all three signers move to real code; their keys, fixed at creation, cannot be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5'
  name: WalletSimple
  code: verified
  code_url: https://etherscan.io/address/0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5#code
  copies: 2
  family: f8a92c9c2dd6f772683f3ae3d8ae2920
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Move the wallet's funds to a new wallet before the last of its three signers moves its account to real code.
evidence_level: source
checks:
- id: onlysigner
  source: '0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5'
  file: WalletSimple.sol
  line: 156
  has: if (!isSigner(msg.sender)) {
  says: a send must be called by one of the signers
  for:
  - what
- id: recover
  source: '0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5'
  file: WalletSimple.sol
  line: 335
  has: return ecrecover(operationHash, v, r, s);
  says: the co-signer is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: issigner
  source: '0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5'
  file: WalletSimple.sol
  line: 290
  has: if (!isSigner(otherSigner)) {
  says: the recovered co-signer must be one of the signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: notself
  source: '0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5'
  file: WalletSimple.sol
  line: 294
  has: if (otherSigner == msg.sender) {
  says: the co-signer must differ from the caller
  for:
  - action
  - what
- id: fixed
  source: '0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5'
  file: WalletSimple.sol
  line: 125
  has: Signers CANNOT be changed once they are set
  says: the source states the signers cannot be changed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5'
  file: WalletSimple.sol
  lines:
  - 129
  - 135
  has: signers = allowedSigners;
  says: the constructor sets exactly three signers
  for:
  - evidence-2
  - justification
  - what
- id: s0
  call: '0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x0dab45a61b92e0d71ecfdfc1455a30303e16fe0a'
  says: first signer
  for:
  - notes
- id: s1
  call: '0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xeab49395e91d56fcd9e3fb43e4ddb494d56cf284'
  says: second signer
  for:
  - notes
- id: s2
  call: '0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0xea34cc4a37d1450a72c522556ba07460a6eb2d8e'
  says: third signer
  for:
  - notes
- id: c0
  code: '0x0dab45a61b92e0d71ecfdfc1455a30303e16fe0a'
  is: empty
  says: the first signer has no code
  for:
  - notes
- id: c1
  code: '0xeab49395e91d56fcd9e3fb43e4ddb494d56cf284'
  is: empty
  says: the second signer has no code
  for:
  - notes
- id: c2
  code: '0xea34cc4a37d1450a72c522556ba07460a6eb2d8e'
  is: empty
  says: the third signer has no code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: seq
  call: '0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5'
  fn: getNextSequenceId()(uint256)
  is: '1'
  says: no sequence id was ever stored, so no send has succeeded
  for:
  - what
- id: safe
  call: '0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5'
  fn: safeMode()(bool)
  is: 'false'
  says: safe mode is off
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-8aa60020, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HIGH to INFORMATIONAL PQ-17: WalletSimple signers fixed in the constructor; locks only if all
    three signers migrate, since a signer with code can still be the caller. Author and refuter agree; verify_card
    accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers set only in the constructor (WalletSimple.sol:129-135, 125); sends need onlySigner caller plus an ecrecover'd co-signer (lines 156, 290, 294, 335); node reads match."
  claims: "60fc6bf625a38b9cbc962f475ecf6e5ba01b6429d950e9fbf03cfbdf2260aebb"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose and a signer sends: sendMultiSig and sendMultiSigToken accept only a signer as caller (WalletSimple.sol:155-160,198,230), and a signer whose account has real code can still be that caller with no signature; the co-signer's wallet vouches for its signature from its own code, called first in the same transaction by the calling signer, before the ecrecover check (WalletSimple.sol:290-294,335); outgoing ETH uses call.value with all gas (WalletSimple.sol:205), and signers are fixed in the constructor (WalletSimple.sol:134)."
related: []
---

## What happens

This 2-of-3 wallet sends funds when one signer calls it with another signer's ECDSA signature. The three signers are fixed at creation. If all three accounts take real code, no signature counts and funds lock; an EIP-7702 delegation keeps working. It holds nothing and has never sent funds.

## Evidence

- The [verified source](https://etherscan.io/address/0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5#code) recovers the co-signer with ecrecover and requires it to be one of the three signers.
- The [source](https://etherscan.io/address/0x8aa60020ae9b4bcdcc9538d2aea4c4c638e094a5#code) sets the three signers only in the constructor: they cannot be changed once set.

## Reviewer notes

### Mechanism

sendMultiSig and sendMultiSigToken are onlySigner (lines 155-160): msg.sender must be one of the three stored signers, and a signer whose account has real code can still be the caller. verifyMultiSig (lines 266-300) recovers the co-signer with ecrecover (line 335), requires isSigner(otherSigner) (line 290) and otherSigner != msg.sender (line 294). Under EIP-8151 a co-signer whose account has real code recovers to nothing, so a send needs at least one signer still signing with ECDSA from an account without real code, plus another signer as caller. The constructor (lines 129-135) sets exactly three signers; no other function writes signers, and the source states they cannot be changed (line 125). There is no proxy and no ERC-1271 path. At block 26,438,999 the three signers are accounts without code, the wallet holds 0 ETH, getNextSequenceId is 1 (no send has succeeded, since any successful send stores a sequence id of at least 1), and safeMode is off. The wallet's nonce is 6: it has created five Forwarder contracts, which forward ETH to it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a co-signer with code: recoverAddressFromSignature (lines 316-336) uses only ecrecover.
- Ruled out: a setter or upgrade path for the signers: signers is written only in the constructor (lines 129-135); the tool found no proxy.
- Ruled out: one or two signers migrating: a signer with real code still qualifies as the caller through onlySigner, so the wallet keeps working while one signer still signs with ECDSA from an account without real code; the old note said it breaks beyond one.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's built-in with all gas forwarded (line 335).
- Ruled out: flushForwarderTokens and activateSafeMode need only the caller to be a signer, with no signature; they do not move funds out of the wallet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

---
id: integraltoken-d502f487-signed-shortcut-lost
format: 2
title: ITGR holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  name: IntegralToken
  code: verified
  code_url: https://etherscan.io/address/0xd502f487e1841fdc805130e13eae80c61186bc98#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff030beb0335432e156a0ee55bd87850eaad228e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 65
impact: liveness
action: Tell holders that delegateWithSignature stops once their account takes real code; a direct delegate call
  keeps working.
evidence_level: source
checks:
- id: bysig-fn
  selector: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  fn: delegateWithSignature(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has delegateWithSignature
  for:
  - what
- id: delegate-fn
  selector: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  fn: delegate(address)
  says: the deployed code has a direct delegate
  for:
  - action
  - evidence-2
  - what
- id: bysig-recover
  source: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  file: IntegralToken.sol
  line: 221
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateWithSignature recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-nonce
  source: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  file: IntegralToken.sol
  line: 223
  has: require(nonce == nonces[signatory]++, 'IT_INVALID_NONCE');
  says: the recovered address must be the signer whose own nonce is used
  for:
  - notes
- id: bysig-acts
  source: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  file: IntegralToken.sol
  line: 224
  has: _delegateFrom(signatory, newDelegate);
  says: the delegate changed is the recovered signer's own
  for:
  - evidence-1
  - what
- id: delegate-body
  source: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  file: IntegralToken.sol
  lines:
  - 189
  - 192
  has: _delegateFrom(msg.sender, newDelegate);
  says: delegate changes the caller's own delegate with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-3
  - what
- id: live-signed
  call: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  fn: delegateWithSignature(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 0
  - 2000000000
  - 27
  - '0xd3ee9c16c677cfe8ea5640f42b01d99d586efd681f1f98d69bb5487a404e63bd'
  - '0x65fffb423e5a6efbc0400aa9b35e9694ef62143a417194443c77c96da9be7004'
  from: '0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC'
  is: 0x
  says: a delegation signed by a fresh key is accepted when another address submits it, so the signed path runs
  for:
  - what
- id: live-direct
  call: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  from: '0xFf030bEb0335432e156A0Ee55Bd87850eAaD228E'
  is: 0x
  says: the owner contract, an account with real code, delegates by the direct call
  for:
  - evidence-2
  - what
- id: supply
  call: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  fn: totalSupply()(uint256)
  is: 299976344295486958415010843
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  fn: symbol()(string)
  is: ITGR
  says: the token's symbol is ITGR
  for:
  - what
- id: blacklist-set
  source: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  file: IntegralToken.sol
  line: 240
  has: function setBlacklisted(address account, bool _isBlacklisted) external
  says: the owner sets the blacklist one account at a time
  for:
  - notes
- id: blacklist-guard
  source: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  file: IntegralToken.sol
  line: 213
  has: require(!isBlacklisted[msg.sender] && !isBlacklisted[newDelegate], 'IT_BLACKLISTED');
  says: the blacklist guards the signed call
  for:
  - notes
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns the recovered address only for empty code or an EIP-7702 delegation indicator
  for:
  - what
- id: blacklist-guard-direct
  source: '0xd502f487e1841fdc805130e13eae80c61186bc98'
  file: IntegralToken.sol
  line: 190
  has: require(!isBlacklisted[msg.sender] && !isBlacklisted[newDelegate], 'IT_BLACKLISTED');
  says: the direct delegate call carries the same blacklist check
  for:
  - notes
- id: owner-code
  code: '0xff030beb0335432e156a0ee55bd87850eaad228e'
  is: contract
  bytes: 170
  says: the address that calls delegate in the check is a contract with real code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d502f487, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: IntegralToken (ITGR) 0xd502f487, verified source read at the block: there is no stored signing key
    (setMinter writes isMinter, a mint permission, lines 74-78), so the row''s root issue is not rotate-signer;
    the live signed path is delegateWithSignature (lines 205-225), which recovers the holder''s own ECDSA signature
    and acts on that holder''s vote delegation, beside the direct delegate (lines 189-192). A fresh key''s delegation
    is accepted when another address submits it, and delegate succeeds from an owner contract with code; neither
    ERC-1271 selector is present and the blacklist guards both forms. PQ-19 migration notice, INFORMATIONAL rather
    than the study''s LOW: a holder loses only the signed way by moving its own account to real code, and delegate
    keeps working. The refuter re-read the source, the selectors and the calls and agreed with no objection, including
    the move. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateWithSignature recovers with ecrecover and acts on the signer's own delegation, a fresh key's delegation is accepted at the block, and delegate works from a contract with code."
  claims: "e4ac96c2e6e6509469db60eaf1527cb5fe8d0fdceb5848719332c5440dae8d0a"
related: []
---

## What happens

ITGR lets a holder delegate its votes by an ECDSA-signed message anyone can submit, or by a direct call. The signed path is open: a fresh key's delegation is accepted. Once the holder's account takes real code, the signed form stops; an EIP-7702 delegation still signs, and the direct call works.

## Evidence

- [delegateWithSignature](https://etherscan.io/address/0xd502f487e1841fdc805130e13eae80c61186bc98#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0xd502f487e1841fdc805130e13eae80c61186bc98#code) delegates the caller's own votes with no signature, and a call from an account that has real code goes through.
- [The code](https://etherscan.io/address/0xd502f487e1841fdc805130e13eae80c61186bc98#code) holds neither ERC-1271 selector, so an account with real code has no other way in through a signature.

## Reviewer notes

### Mechanism

delegateWithSignature (IntegralToken.sol, line 205) builds the EIP-712 digest over the chain id and this address, recovers the signer on line 221, requires the signer's own nonce on line 223, and calls _delegateFrom(signatory, newDelegate) on line 224, so the delegate changed is the signer's own. delegate (line 189) calls the same _delegateFrom with msg.sender and no signature. No function asks the signer's account: neither ERC-1271 selector is present. Under EIP-8151 ecrecover returns nothing for an account with real code, so the signed call reverts at line 222 while the direct call still works; an EIP-7702 delegation still recovers. The path is open at the block: a delegation signed by a fresh key is accepted, and the owner's blacklist (setBlacklisted, line 240) is set per account, not as a pause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with real code: neither selector is in the code, and delegateWithSignature has no such branch.
- Ruled out: another signed function left out of this card: the source calls ecrecover only in delegateWithSignature.
- Ruled out: a signed path closed at the block: a delegation signed by a fresh key is accepted in a call at the pinned block, so the path runs.
- Ruled out: a direct call that is a different act: delegate calls the same _delegateFrom with msg.sender, and a call from the owner contract (170 bytes of code) goes through.
- Ruled out: a blacklist that closes the path for holders at large: setBlacklisted is per account and sits on both the signed and the direct form.
- Ruled out: a break with nobody migrating: the source calls the built-in ecrecover with no gas amount, and the dossier holds no replay of this contract, so nothing here is shown to fail on activation day.
- Ruled out: a duplicate: no card in findings/ or triage/ names this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

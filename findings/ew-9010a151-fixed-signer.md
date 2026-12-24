---
id: ew-9010a151-fixed-signer
format: 2
title: EtherWrapped claim signer cannot be replaced and must not take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9010a15184da16e3a7c5b4aa50094dfe3bb36989'
  name: EW
  code: verified
  code_url: https://etherscan.io/address/0x9010a15184da16e3a7c5b4aa50094dfe3bb36989#code
  copies: 1
  upgradeable: 'no'
  admin: '0x42960c7f91e7aca98f374296df900cb4d6b09601'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 27
impact: liveness
unfixed: third-party
action: Keep the authority account free of real code while claims are wanted, or deploy a replacement with a new
  signer first.
evidence_level: source
checks:
- id: claim
  source: '0x9010a15184da16e3a7c5b4aa50094dfe3bb36989'
  file: token.sol
  lines:
  - 224
  - 229
  has: require(!_claims[to] && verify(authority, to, _amount, signature), "Failed Authentication");
  says: claim mints to the caller once, only when the authority's signature verifies
  for:
  - evidence-1
  - what
  - whose
- id: compare
  source: '0x9010a15184da16e3a7c5b4aa50094dfe3bb36989'
  file: token.sol
  line: 251
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: the recovered address is compared with the signer passed in, the authority
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9010a15184da16e3a7c5b4aa50094dfe3bb36989'
  file: token.sol
  line: 259
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - justification
  - what
- id: written
  source: '0x9010a15184da16e3a7c5b4aa50094dfe3bb36989'
  file: token.sol
  line: 198
  has: authority = 0x42960c7F91E7aCA98f374296Df900Cb4d6B09601;
  says: the constructor writes the authority
  for:
  - action
  - evidence-1
  - justification
  - what
- id: slot9
  storage: '0x9010a15184da16e3a7c5b4aa50094dfe3bb36989'
  slot: '0x9'
  is: '0x00000000000000000000000042960c7f91e7aca98f374296df900cb4d6b09601'
  says: the authority at the block is 0x42960c7f…9601
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x9010a15184da16e3a7c5b4aa50094dfe3bb36989'
  fn: owner()(address)
  is: '0x42960c7f91e7aca98f374296df900cb4d6b09601'
  says: the owner is the same address as the authority
  for:
  - evidence-2
- id: auth-code
  code: '0x42960c7f91e7aca98f374296df900cb4d6b09601'
  is: empty
  says: the authority is an account without code
  for:
  - action
  - evidence-2
- id: no-transfer-owner
  selector: '0x9010a15184da16e3a7c5b4aa50094dfe3bb36989'
  fn: transferOwnership(address)
  absent: true
  says: the contract has no transferOwnership
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x9010a15184da16e3a7c5b4aa50094dfe3bb36989'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x9010a15184da16e3a7c5b4aa50094dfe3bb36989'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - what
- id: no-1271-oz
  bytecode: '0x9010a15184da16e3a7c5b4aa50094dfe3bb36989'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the code
  for:
  - what
- id: claim-tx
  tx: '0x4ac68a1576f9db480d71f3eabf01a29a4af7af2d28b5d7e60d18bb0d8d237af3'
  to: '0x9010a15184da16e3a7c5b4aa50094dfe3bb36989'
  ok: true
  says: a claim call to this contract succeeded
  for:
  - evidence-3
- id: who-sends
  source: '0x9010a15184da16e3a7c5b4aa50094dfe3bb36989'
  file: 'token.sol'
  line: 225
  has: 'address to = _msgSender();'
  says: 'claim pays its sender, who brings the signature'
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
reviews:
- who: r-9010a151, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EtherWrapped (verified): claim mints only with the authority''s ECDSA signature (no ERC-1271 selector
    in any form, no code-size branch); the authority in slot 9 is written only by the constructor (line 198), with
    no proxy, delegatecall or transferOwnership, and renounceOwnership(address) and grantPermissions write other
    slots, so nothing can replace it. The authority has no code and has sent 33 transactions; claim is open (per-caller
    flag only). Moved to fixed-signer, PQ-17, INFORMATIONAL (from the study''s LOW under rotate-signer). The refuter
    agreed on every part.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (token.sol:224-229) needs ecrecover == authority, written only in the constructor (198); no transferOwnership or setter; no cap, flag or window on claim."
  claims: "074ecaebdfead4d989f367a9b6d6ac980c0ad9e0d6add1de73b3d813bdc9d770"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants need the key's signature and lose the claim; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "105f50b2f6187928fc283e3ce4a32afbe2c4a9363f4e070f6108b0acbf50adf7"
related: []
---

## What happens

EtherWrapped mints a claimed amount to its caller once, when the authority signs that amount with ECDSA. The authority is set at deployment, and no function replaces it. If the authority's account takes real code, every claim fails. Claimants can't make the key vouch.

## Evidence

- [claim](https://etherscan.io/address/0x9010a15184da16e3a7c5b4aa50094dfe3bb36989#code) mints once per caller when the recovered address equals the authority, which only the constructor sets.
- The authority, [0x4296…9601](https://etherscan.io/address/0x42960c7f91e7aca98f374296df900cb4d6b09601), is also the owner and is an account without code.
- A real [claim](https://etherscan.io/tx/0x4ac68a1576f9db480d71f3eabf01a29a4af7af2d28b5d7e60d18bb0d8d237af3) succeeded through this signed path.

## Reviewer notes

### Mechanism

claim(uint256,bytes) (token.sol, lines 224-229) takes msg.sender as the recipient, requires that it has not claimed and that verify(authority, to, amount, signature) holds, then marks it claimed and mints the amount. verify (lines 244-252) hashes the recipient and amount as an eth_sign message and compares the ecrecover result (line 259) with authority. authority sits in storage slot 9 and is written only in the constructor (line 198); the code has no other write to it. The owner (slot 5) is the same address. The contract has no transferOwnership; its renounceOwnership(address) (lines 214-216) writes only _ownershipId, a transfer filter, not the owner or the authority. Under EIP-8151 ecrecover returns no address for an account with real code, so every claim signature fails; a delegated account still recovers. No cap, flag or window guards claim, so the path stays open as long as the authority signs. Under the amended EIP-8151 only the key's own code could vouch for its signature. Claimants lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rotation (the old placement): no function writes authority, and renounceOwnership(address) does not hand over ownership (lines 214-216); transferOwnership's selector is absent.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e, 0x20c13b0b nor 0x0b135d3f is in the code.
- Ruled out: a closed path: claim has no cap, pause or window, and the authority (nonce 33) is an account without code at the block.
- Ruled out: a rated issue: the recovery uses Solidity's ecrecover with all gas forwarded, and the dossier lists no replay; nothing breaks unless the authority migrates.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).

---
id: moonietoken-a6f7645e-signed-shortcut-lost
format: 2
title: MNY holders whose accounts take real code lose relayed signed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path stops for holders whose accounts take real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6f7645ed967faf708a614a2fca8d4790138586f'
  name: MoonieToken
  code: verified
  code_url: https://etherscan.io/address/0xa6f7645ed967faf708a614a2fca8d4790138586f#code
  copies: 2
  family: 738af748291f20b92d35667a91df8441
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell MNY holders to call the token directly, not through signed relayed calls, once their accounts take
  real code.
evidence_level: source
checks:
- id: entry
  source: '0xa6f7645ed967faf708a614a2fca8d4790138586f'
  file: MoonieToken.sol
  line: 1300
  has: function executeMetaTransaction(
  says: the token has a relayed meta-transaction entry point
  for:
  - evidence-1
  - what
- id: verify
  source: '0xa6f7645ed967faf708a614a2fca8d4790138586f'
  file: MoonieToken.sol
  lines:
  - 1365
  - 1366
  has: ecrecover(
  says: verify compares the named user with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xa6f7645ed967faf708a614a2fca8d4790138586f'
  file: MoonieToken.sol
  lines:
  - 1328
  - 1329
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check the token calls itself with the user's address appended, so the call runs as that user
  for:
  - evidence-1
  - what
- id: direct
  source: '0xa6f7645ed967faf708a614a2fca8d4790138586f'
  file: MoonieToken.sol
  line: 1398
  has: sender = msg.sender;
  says: for any caller other than the token itself, the sender is the plain caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xa6f7645ed967faf708a614a2fca8d4790138586f'
  file: MoonieToken.sol
  line: 255
  has: _transfer(_msgSender(), recipient, amount);
  says: transfer moves the caller's own tokens
  for:
  - action
  - evidence-2
  - what
  - whose
- id: no1271
  selector: '0xa6f7645ed967faf708a614a2fca8d4790138586f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - what
- id: supply
  call: '0xa6f7645ed967faf708a614a2fca8d4790138586f'
  fn: totalSupply()(uint256)
  is: '2000000000000000000000000000'
  says: 2 billion MNY are held by its holders
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a6f7645e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MoonieToken (MNY): executeMetaTransaction (lines 1300-1333) runs a holder''s call for a relayer only
    when ecrecover returns the holder, no ERC-1271 or code-size test; direct calls use msg.sender (line 1398). A
    holder whose account takes real code loses only the relayed path: PQ-19, INFORMATIONAL (the old row said LOW).
    The relayed path is open and nothing can pause it; all 2 billion MNY are holders''. Refuter agreed on every
    part. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction checks ecrecover == user (MoonieToken.sol:1365) and self-calls with the user appended; direct callers act as themselves (1398); no ERC-1271"
  claims: "f0072cf54e7c27b6c9e035f0e229e57e7f0f3c5164735f453a659276d6c9fd08"
related: []
---

## What happens

The MNY token lets a relayer run a holder's call, such as a transfer, when the holder signs it with ECDSA. A holder whose account moves to real code can no longer sign these calls; an EIP-7702 delegation keeps working. The holder can still send the same call directly.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xa6f7645ed967faf708a614a2fca8d4790138586f#code) requires that ECDSA recovers the named user, then runs the call as that user.
- [msgSender](https://etherscan.io/address/0xa6f7645ed967faf708a614a2fca8d4790138586f#code) is the plain caller for a direct call, so a holder's own transfer needs no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1300-1332) builds a MetaTransaction from the user's nonce, requires verify (lines 1356-1371), which compares the named userAddress with ecrecover of the EIP-712 hash, bumps the nonce and calls the token itself with the user's address appended (lines 1328-1329). _msgSender (line 1463) uses ContextMixin.msgSender, which reads the appended address only when the caller is the token itself (line 1387) and is otherwise msg.sender (line 1398). transfer, approve and transferFrom use _msgSender (e.g. line 255), so the holder's own direct call does the same without a signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails for that holder only.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the runtime code has no isValidSignature selector 0x1626ba7e and verify uses ecrecover only (lines 1364-1370).
- Ruled out: a rated issue: the recovery forwards all gas (plain ecrecover), no other party gives value on chain against a held signature, and the dossier lists no replays.
- Ruled out: a proxy or upgrade: the tool reads the address as not upgradeable and not a proxy.
- Ruled out: the copy of this code (one more address) is not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

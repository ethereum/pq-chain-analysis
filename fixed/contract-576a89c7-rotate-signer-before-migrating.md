---
id: contract-576a89c7-rotate-signer-before-migrating
format: 2
title: Henesis custody wallet keys rotatable; both migrating would lock its ETH
status: candidate
severity: INFORMATIONAL
justification: Either key signs a payout; migrating a key loses only its signature, since a self-call can set new
  keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363'
  code: decompiled
  code_url: code/0x3907e7da7b9f909e2d217412b3a38e60b35bfd33989311f9563c5d9ab95a1da3.sol
  proxy_of: '0x769afe5a4775b56fae0a1882e62ca3faea5fef84'
  copies: 249
  family: 1d086d30fcf0ee03b9a546727ffe508a
  upgradeable: 'no'
value:
  usd: 17396
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Have one of the keys sign a self-call to the key-setter before both keys move to real code.
evidence_level: bytecode
checks:
- id: accountkey
  call: '0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363'
  fn: accountKey()(address)
  is: '0x3ddCf3f173a42654aEB56c4C66a7031E44d80888'
  says: stored account key (slot 1)
  for:
  - what
- id: backupkey
  call: '0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363'
  fn: backupKey()(address)
  is: '0x701f962f1dFeb12Cc04bBE73dC15a9F651E034e6'
  says: stored backup key (slot 2)
  for:
  - what
- id: realtx
  tx: '0xe5736429851eccb1db180e4afe9602a433d20626709470fa8adf64d0aa7a81b8'
  to: '0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363'
  ok: true
  says: a real signed operation succeeded
  for:
  - evidence-1
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363'
  is: '9640000000000000000'
  says: the wallet holds 9.64 ETH
  for:
  - notes
- id: c0
  code: '0x3ddcf3f173a42654aeb56c4c66a7031e44d80888'
  is: empty
  says: the account key has no code
  for:
  - notes
- id: c1
  code: '0x701f962f1dfeb12cc04bbe73dc15a9f651e034e6'
  is: empty
  says: the backup key has no code
  for:
  - notes
- id: gate
  bytecode: '0x769afe5a4775b56fae0a1882e62ca3faea5fef84'
  has: 3360009081526003602052604090205460ff168061120d575060015473ffffffffffffffffffffffffffffffffffffffff1633145b8061122f575060025473ffffffffffffffffffffffffffffffffffffffff1633145b611297
  says: the signed-execute function admits only a caller in the slot-3 allow-list, the account key or the backup
    key
  for:
  - evidence-1
  - justification
  - what
- id: sigcheck
  bytecode: '0x769afe5a4775b56fae0a1882e62ca3faea5fef84'
  has: 60015490915073ffffffffffffffffffffffffffffffffffffffff8083169116148061149b575060025473ffffffffffffffffffffffffffffffffffffffff8281169116145b80156114bd575073ffffffffffffffffffffffffffffffffffffffff81163314155b611523
  says: the recovered signer must be the account key or the backup key, and must not be the caller
  for:
  - justification
  - what
- id: selfonly
  bytecode: '0x769afe5a4775b56fae0a1882e62ca3faea5fef84'
  has: 3073ffffffffffffffffffffffffffffffffffffffff871614611388
  says: the signed operation's target must equal the wallet's own address, so every operation is a self-call
  for:
  - evidence-1
  - what
- id: setkeys
  bytecode: '0x769afe5a4775b56fae0a1882e62ca3faea5fef84'
  has: 5b3330146116af576040517f08c379a000000000000000000000000000000000000000000000000000000000815260206004820152600760248201527f2177616c6c6574
  says: selector 0x72494bd6 begins with require(msg.sender == address(this))
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setkeys-body
  bytecode: '0x769afe5a4775b56fae0a1882e62ca3faea5fef84'
  has: 5b6001805473ffffffffffffffffffffffffffffffffffffffff8481167fffffffffffffffffffffffff0000000000000000000000000000000000000000928316811790935560028054918516919092168117909155
  says: and then writes its two address arguments into slot 1 (accountKey) and slot 2 (backupKey)
  for:
  - action
  - evidence-2
  - what
- id: setkeys-self
  call: '0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363'
  data: '0x72494bd6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363'
  is: 0x
  says: called by the wallet itself, the key setter succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setkeys-other
  call: '0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363'
  data: '0x72494bd6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '!wallet'
  says: any other caller is refused
  for:
  - evidence-2
  - what
- id: gasfwd
  bytecode: '0x769afe5a4775b56fae0a1882e62ca3faea5fef84'
  has: 602081039080840390855afa
  says: the recovery is a STATICCALL forwarding all remaining gas
  for:
  - notes
- id: no1271a
  selector: '0x769afe5a4775b56fae0a1882e62ca3faea5fef84'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a key through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x769afe5a4775b56fae0a1882e62ca3faea5fef84'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-576a89c7-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Henesis custody wallet: a signed operation can call the wallet itself to run 0x72494bd6, which rewrites
    accountKey and backupKey, so a key holder rotates to a fresh key before migrating; only both keys moving to
    code unprepared lock it. Moved to rotate-signer-before-migrating, PQ-17, INFORMATIONAL. Only a stored allow-list
    or the two keys may call (the first draft''s ''anyone may relay'' was wrong). The first refuter found both points;
    the author rewrote the card and a second refuter agreed.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the key holders lose; either key or the allow-listed caller sends the transaction, and the transaction first calls the signing key's wallet, which vouches for its signature; a signed self-call can also set new keys."
related: []
---

## What happens

This wallet pays out on an ECDSA signature from its account key or backup key, relayed by an allow-listed caller as a self-call. A self-call signed by either key can also set new keys, so a holder rotates its key before migrating; only an unprepared move of both keys at once would lock the funds.

## Evidence

- [A real payout](https://etherscan.io/tx/0xe5736429851eccb1db180e4afe9602a433d20626709470fa8adf64d0aa7a81b8) recovered the account key's signature; its payload is a self-call, as every signed operation must target the wallet itself.
- [Selector 0x72494bd6](https://etherscan.io/address/0x769afe5a4775b56fae0a1882e62ca3faea5fef84#code), reachable only by the wallet calling itself, overwrites the stored account key and backup key.

## Reviewer notes

### Mechanism

An EIP-1167 clone of a fixed implementation. The signed-execute function (0x4867ba15) admits a caller in a stored allow-list (slot 3) or either key (bytecode 'gate'), recovers an ECDSA signature over the operation and requires it to be the account key or the backup key while differing from the caller ('sigcheck', reverting '!signingKey'); it then requires the operation's target to equal the wallet's own address ('selfonly', reverting '!this' otherwise), so every signed operation is a self-call: the wallet calls itself with the operation's data, and inside that call msg.sender is the wallet's own address. A real 2026 payout matches this shape: it recovered the account key and targeted the wallet itself. Selector 0x72494bd6, in the same implementation, begins with require(msg.sender == address(this), '!wallet') ('setkeys') and then writes its two address arguments into slot 1 (accountKey) and slot 2 (backupKey) ('setkeys-body'); called directly from the wallet's own address it succeeds ('setkeys-self'), and from any other caller it reverts '!wallet' ('setkeys-other'). Because a signed operation is always a self-call, a valid signature from either key can therefore reach 0x72494bd6 and rotate both keys before migrating; only if both keys move to real code without first using this path would the wallet's signed path lock.

### Checks

- Header facts: this address alone, at block 26,438,999; 249 addresses run this code.
- Ruled out: the keys being fixed with no replacement path: selector 0x72494bd6 is reachable precisely because every signed operation is a self-call, and it directly overwrites both key slots.
- Ruled out: an ERC-1271 path for a key with code: the implementation has neither ERC-1271 selector.
- Ruled out: the caller substituting for the missing signature: being in the allow-list only passes the caller gate; the signature check is independent and still requires a key's ECDSA signature.
- Ruled out: a fixed gas amount for the recovery: the recovery is a STATICCALL forwarding all remaining gas ('gasfwd').
- Ruled out: that this card speaks for every copy: the 248 other addresses running this clone have their own keys and balances; each in use is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

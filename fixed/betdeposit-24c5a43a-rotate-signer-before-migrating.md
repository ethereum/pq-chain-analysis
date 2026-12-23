---
id: betdeposit-24c5a43a-rotate-signer-before-migrating
format: 2
title: Bet deposit payouts stop if its signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account moves to real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9'
  name: BetDeposit
  code: verified
  code_url: https://etherscan.io/address/0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 656
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setPublicKey before moving that key's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9'
  file: contracts/AddictionBets.sol
  line: 55
  has: return _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the signature is recovered with ECDSA and must equal the given signer; there is no other path
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9'
  file: contracts/AddictionBets.sol
  line: 71
  has: require(_verifySignature(publicKey, hash, signature), "Invalid signature");
  says: withdraw requires a signature by the stored key
  for:
  - evidence-1
  - what
- id: withdrawtok
  source: '0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9'
  file: contracts/AddictionBets.sol
  line: 94
  has: require(_verifySignature(publicKey, hash, signature), "Invalid signature");
  says: withdrawTokens requires a signature by the stored key
  for:
  - what
- id: paycaller
  source: '0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9'
  file: contracts/AddictionBets.sol
  line: 77
  has: payable(msg.sender).transfer(amount);
  says: a signed withdrawal pays the caller
  for:
  - evidence-1
  - whose
- id: deposit
  source: '0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9'
  file: contracts/AddictionBets.sol
  line: 48
  has: function deposit () public payable {}
  says: anyone can deposit ETH
  for:
  - whose
- id: setkey
  source: '0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9'
  file: contracts/AddictionBets.sol
  lines:
  - 40
  - 42
  has: publicKey = _key;
  says: setPublicKey replaces the stored signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9'
  file: contracts/AddictionBets.sol
  line: 36
  has: require(msg.sender == owner);
  says: only the owner can call setPublicKey
  for:
  - evidence-2
- id: owner
  storage: '0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9'
  slot: 0
  is: '0x4ea3a2c8b3567ea524cd4893f13060026ac7b7a4'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x4ea3a2c8b3567ea524cd4893f13060026ac7b7a4'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x4ea3a2c8b3567ea524cd4893f13060026ac7b7a4'
  is: 187
  says: the owner has sent 187 transactions, so its key is live
  for:
  - justification
- id: key
  storage: '0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9'
  slot: 1
  is: '0x3b9f5697480e08b0097496b62ec5d7b6ef920617'
  says: the stored signing key at the block
  for:
  - what
- id: keycode
  code: '0x3b9f5697480e08b0097496b62ec5d7b6ef920617'
  is: empty
  says: the signing key's account has no code today, so it still signs
  for:
  - what
- id: wtx
  tx: '0xf6cc83fde602e5011c82723f40194c29d0793cd29aaf57105728b77766154d3d'
  to: '0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9'
  ok: true
  says: a signed withdrawal to this address succeeded
  for:
  - evidence-3
- id: deptx
  tx: '0xac7cf3739c4f46fbc9b618b26555cebae85795ce999104b8286cebf750a58232'
  to: '0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9'
  ok: true
  says: a user other than the owner deposited ETH
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9'
  is: '363645464008563019'
  says: the contract holds about 0.36 ETH
  for:
  - what
  - whose
- id: eththen
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9'
  is: '363645464008563019'
  at: 20962825
  says: the balance was the same just after the last deposit, on 14 October 2024
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-24c5a43a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BetDeposit (verified): withdrawals pay users only with an ECDSA signature by the stored key (slot
    1, an account with no code); no ERC-1271 path, and only the owner, a live account with no code (187 transactions),
    can replace it with setPublicKey. A key that takes real code stops payouts until then: a migration notice (PQ-17),
    re-rated from the old LOW to INFORMATIONAL, impact liveness (the owner''s emergencyReturn can also move the
    balance). Dormant: its ETH has not moved since October 2024. It also holds 10 unpriced ADD tokens. The refuter
    agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw/withdrawTokens require ECDSA.recover == publicKey (AddictionBets.sol:55,71,94), no ERC-1271; owner (no code, nonce 187) can replace it via setPublicKey (:40)"
  claims: "ba2e78ffdf766be6700391b818ec8444da700547cd8842e9cb33bcf50183102f"
related: []
---

## What happens

BetDeposit pays users in ETH or tokens against withdrawals signed with ECDSA by one stored key. Its ETH has not moved since October 2024. If that key's account takes real code, payouts stop until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0x24c5a43a0d5afd8d4a1afd9d262af6b0d43a5fa9#code) pays the caller only if the signature recovers to the stored key, with no ERC-1271 path.
- The [owner](https://etherscan.io/address/0x4ea3a2c8b3567ea524cd4893f13060026ac7b7a4), an account without code, can replace the key with setPublicKey.
- [A signed withdrawal](https://etherscan.io/tx/0xf6cc83fde602e5011c82723f40194c29d0793cd29aaf57105728b77766154d3d) shows the path in use.

## Reviewer notes

### Mechanism

withdraw and withdrawTokens (AddictionBets.sol, lines 58-102) hash the caller, a deadline, the caller's nonce and the amount, and require _verifySignature(publicKey, ...) (line 55: ECDSA.recover of the eth-signed hash must equal publicKey). On success they pay the caller in ETH (transfer, line 77) or in the stored token (line 100) and bump the caller's nonce. publicKey sits in slot 1 (0x3b9f...0617 at the block, an account with no code and nonce 0, so an off-chain signing key). setPublicKey (line 40, onlyOwner) replaces it; the owner in slot 0 is 0x4ea3...b7a4, an account with no code and nonce 187, so live. The owner can also sweep ETH (emergencyReturn) and tokens (emergencyReturnToken) by direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignature compares ECDSA.recover only (line 55).
- Ruled out: a fixed gas amount to the precompile: OpenZeppelin's recover uses the ecrecover builtin, which forwards all gas; the scanner found no constant gas.
- Ruled out: a direct path for users: withdraw and withdrawTokens are the only user payouts and both need the key's signature; only the owner can sweep funds without it.
- Ruled out: own-signature exit: the recovered address is compared with the stored key, not with the caller.
- Ruled out: a signature checked later after others relied on it: the signature is checked in the same call that pays out.
- Ruled out: dormancy: no call in the 90 days to the block (dossier); the last recovery the public table holds is at block 18,284,788, but the path stays open because the key is set and the caller supplies the deadline.
- Ruled out: the stored token (slot 2, 0x5c9c...f9f7, symbol ADD): the address holds 10 ADD, not priced by the tool, not counted in the value.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

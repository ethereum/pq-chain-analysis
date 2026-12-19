---
id: winkies-e1bda0c3-signed-shortcut-lost
format: 2
title: Winkies holders lose signed token grants once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder who moves to real code; transfer and approve keep working, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe1bda0c3bfa2be7f740f0119b6a34f057bd58eba'
  name: Winkies
  code: verified
  code_url: https://etherscan.io/address/0xe1bda0c3bfa2be7f740f0119b6a34f057bd58eba#code
  copies: 1
  upgradeable: 'no'
  admin: '0x972c3e576f5a76bae673e626ce3da30c92372eee'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Tell holders whose accounts will take real code to move tokens with transfer or approve; an EIP-7702 delegation
  keeps grants working.
evidence_level: source
checks:
- id: guards
  source: '0xe1bda0c3bfa2be7f740f0119b6a34f057bd58eba'
  file: contracts/Winkies.sol
  lines:
  - 81
  - 82
  has: 'require(!nonceUsed[from][nonce], "Winki: nonce already used");'
  says: the grant needs only a passed start block and a nonce unused by the signer
  for:
  - what
- id: recover
  source: '0xe1bda0c3bfa2be7f740f0119b6a34f057bd58eba'
  file: contracts/Winkies.sol
  line: 88
  has: hashThatShouldBeSigned.recover(proof) == from,
  says: the recovered signer must equal the from account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xe1bda0c3bfa2be7f740f0119b6a34f057bd58eba'
  file: contracts/Winkies.sol
  line: 93
  has: _transfer(from, to, amount);
  says: a valid grant moves from's tokens to the named account
  for:
  - evidence-1
  - what
  - whose
- id: ecrecover
  source: '0xe1bda0c3bfa2be7f740f0119b6a34f057bd58eba'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  line: 59
  has: address signer = ecrecover(hash, v, r, s);
  says: recover uses the ecrecover precompile, ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xe1bda0c3bfa2be7f740f0119b6a34f057bd58eba'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 115
  - 116
  has: _transfer(_msgSender(), recipient, amount);
  says: a holder moves its own tokens by direct call
  for:
  - action
  - justification
  - what
- id: approve
  source: '0xe1bda0c3bfa2be7f740f0119b6a34f057bd58eba'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 134
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: a holder can approve a spender by direct call
  for:
  - action
  - justification
  - what
- id: nopause
  selector: '0xe1bda0c3bfa2be7f740f0119b6a34f057bd58eba'
  fn: paused()
  absent: true
  says: the token has no pause flag
  for:
  - notes
- id: tx
  tx: '0x218f7bc2f9e8b5863475d7ceb8bde54f40f2ac76ea21a3782696543970872eaf'
  to: '0xe1bda0c3bfa2be7f740f0119b6a34f057bd58eba'
  ok: true
  says: a claimOffchainGrant transaction succeeded
  for:
  - evidence-2
- id: nonce
  call: '0xe1bda0c3bfa2be7f740f0119b6a34f057bd58eba'
  fn: nonceUsed(address,uint256)(bool)
  args:
  - '0xa7281f294f7254cb1a8fbd40cd15d015504314aa'
  - 0
  is: true
  says: that grant's nonce is marked used
  for:
  - evidence-2
- id: holder
  call: '0xe1bda0c3bfa2be7f740f0119b6a34f057bd58eba'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa7281f294f7254cb1a8fbd40cd15d015504314aa'
  is: '7433315723300371056377'
  says: tokens sit in holders' own accounts
  for:
  - whose
- id: supply
  call: '0xe1bda0c3bfa2be7f740f0119b6a34f057bd58eba'
  fn: totalSupply()(uint256)
  is: '7500000000000000000000000000'
  says: the supply equals the cap, so the owner cannot mint more
  for:
  - notes
- id: cap
  call: '0xe1bda0c3bfa2be7f740f0119b6a34f057bd58eba'
  fn: cap()(uint256)
  is: '7500000000000000000000000000'
  says: the cap at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-e1bda0c3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; Winkies claimOffchainGrant is ECDSA only (line 88), transfer/approve
    direct; live. A notice: the signer can already void an unclaimed grant by transferring. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimOffchainGrant ecrecover vs from (line 88), no 1271; transfer/approve direct; live (start block and nonce only)"
  claims: "df84e4153d606f9ba809c3ae32c3b564caee22cb7f3c2423666100bfddcdecf4"
related: []
---

## What happens

Winkies lets a holder sign a grant that anyone can submit to move the holder's tokens to a named account after a set block. The grant is checked with ECDSA only, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working, and transfer and approve stay open.

## Evidence

- [claimOffchainGrant](https://etherscan.io/address/0xe1bda0c3bfa2be7f740f0119b6a34f057bd58eba#code) recovers the signer with ECDSA and moves tokens only if it equals the `from` account.
- A [grant claim](https://etherscan.io/tx/0x218f7bc2f9e8b5863475d7ceb8bde54f40f2ac76ea21a3782696543970872eaf) succeeded through this function.

## Reviewer notes

### Mechanism

claimOffchainGrant (Winkies.sol lines 73-94) requires validity <= block.number (line 81) and an unused nonce for from (line 82), builds the eth-signed hash of (from, to, amount, validity, nonce), recovers it with OpenZeppelin 3.x ECDSA.recover, which calls the ecrecover builtin (ECDSA.sol line 59), and requires the result to equal from (line 88); it then marks the nonce and calls _transfer(from, to, amount) (line 93). There is no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for a from account with real code, so its grants revert. The holder can still move the same tokens itself with transfer (ERC20.sol lines 115-116) or let a spender do it with approve (line 134). The path's only guards are the start block and the per-signer nonce; the code has no pause selector. The example transaction at block 15,975,021 succeeded and set nonceUsed for its signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the Solidity ecrecover builtin forwards the remaining gas, so nothing breaks with nobody migrating.
- Ruled out: a rated rechecked signature: a grantee holding an unclaimed grant relies on the signer, but the signer can already void it without migrating by moving its tokens away with transfer, so this stays a notice.
- Ruled out: owner functions: the owner (a contract at 0x972c3e576f5a76bae673e626ce3da30c92372eee) can only mint, and the supply equals the cap at the block; no owner function touches grants.
- Ruled out: copies and proxies: the dossier lists one address with this code, no proxy pointing here and no dependents; this address is called directly (21 transactions in the 90 days to the block per the dossier).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

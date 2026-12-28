---
id: etfcover-f769e899-fixed-signer
format: 2
title: "Cover payouts lock if ETFCover's one signer takes real code"
status: confirmed
severity: CRITICAL
justification: "ETH that cover buyers pay in leaves only on this fixed key's signature; no owner path or update exists."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf769e8993f10be2fc0032863f2c63336cc21478c'
  name: ETFCover
  code: verified
  code_url: https://etherscan.io/address/0xf769e8993f10be2fc0032863f2c63336cc21478c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc47b3410c1203b8f6701642bb84ae8cd1c78d82d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Keep the claim signer's account free of real code while claims are wanted, or deploy a new contract with
  a replaceable signer.
evidence_level: source
checks:
- id: recover
  source: '0xf769e8993f10be2fc0032863f2c63336cc21478c'
  file: browser/cover.sol
  line: 186
  has: require(recover(hash, signature)==generateCheckCover(hash));
  says: claim requires the recovered signer to equal the address generateCheckCover returns
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xf769e8993f10be2fc0032863f2c63336cc21478c'
  file: browser/cover.sol
  line: 160
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: pure
  source: '0xf769e8993f10be2fc0032863f2c63336cc21478c'
  file: browser/cover.sol
  line: 170
  has: function generateCheckCover(bytes32 hash) internal pure returns(address){
  says: the signer comes from a pure function that reads no storage
  for:
  - action
  - evidence-1
  - justification
  - what
- id: const
  source: '0xf769e8993f10be2fc0032863f2c63336cc21478c'
  file: browser/cover.sol
  lines:
  - 173
  - 180
  has: uint256 a = 0x32EBEF3F2DD7DE04F3DD2029023C6159499AD;
  says: the signer address is a constant in the code, returned as address(a)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xf769e8993f10be2fc0032863f2c63336cc21478c'
  file: browser/cover.sol
  line: 193
  has: TransferHelper.safeTransferETH(msg.sender, amount);
  says: a passing claim sends ETH to the caller
  for:
  - what
- id: cap
  source: '0xf769e8993f10be2fc0032863f2c63336cc21478c'
  file: browser/cover.sol
  lines:
  - 189
  - 190
  has: amount = address(this).balance;
  says: the amount paid is capped at the contract's balance
  for:
  - evidence-3
  - what
- id: receive
  source: '0xf769e8993f10be2fc0032863f2c63336cc21478c'
  file: browser/cover.sol
  lines:
  - 165
  - 166
  has: receive () external payable {}
  says: anyone can send ETH to the contract
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf769e8993f10be2fc0032863f2c63336cc21478c'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-3
  - what
- id: scode
  code: '0x00032ebef3f2dd7de04f3dd2029023c6159499ad'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-2
- id: snonce
  nonce: '0x00032ebef3f2dd7de04f3dd2029023c6159499ad'
  is: 0
  says: the signer's account has never sent a transaction
  for:
  - evidence-2
- id: "who-sends"
  tx: "0xc3d83570471236f62bcf9920c2a4dab72d5bc91d4c01617aab7ba2c2b98fc3f5"
  to: "0xf769e8993f10be2fc0032863f2c63336cc21478c"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: paid-out
  tx: "0xc3d83570471236f62bcf9920c2a4dab72d5bc91d4c01617aab7ba2c2b98fc3f5"
  to: "0xf769e8993f10be2fc0032863f2c63336cc21478c"
  ok: true
  says: "one signed claim emptied it: 14.437 ETH"
  for:
  - what
  - notes
- id: paid-in
  tx: "0x12c8ffec0aa0d687c3ef449bc627d75b0b8aa54cbac7fb85c56be69c1e63a214"
  ok: true
  says: "a buyer's payment to the sale contract sent ETH on to ETFCover"
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-f769e899, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ETFCover (verified): claim pays ETH only when the signer equals 0x0003...99ad, returned by a
    pure function whose loop never runs, so it is fixed; no setter (the only owner function is transferOwnership),
    no ERC-1271. Holds 0 ETH, so dormant until someone sends ETH. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration
    notice). Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ETFCover (verified): claim pays ETH only when the signer equals 0x0003...99ad, returned by a pure function whose loop never runs, so it is fixed; no setter (the only owner function is transferOwner..."
  claims: "6a545bd72ed480c0993712fe25c721402ebedca70226da12bd727d5a733036dc"
- who: "skylenet:T-01a2bd7a-e8a0-70eb-9fba-4af11aa7fb49, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover, pure constant signer, 65-byte/low-s and balance cap checked; loop guard verified; signer code/nonce and zero ETH; fixed key, unfixed fits."
  claims: "117223cff8f6282dfe2ebb2816b6fcef905e3792ba951eb8a4287bf59374ffb6"
related: []
---

## What happens

ETFCover collects ETH from cover sales and pays it out only to a caller with a signature by one address fixed in its code. If that account takes real code, no payout can be made again: claimants can't make it vouch, and the owner has no way to take the ETH out. It holds no ETH at the block.

## Evidence

- [claim](https://etherscan.io/address/0xf769e8993f10be2fc0032863f2c63336cc21478c#code) requires the ECDSA signer to equal an address that a pure function returns as a constant.
- [The signer's account](https://etherscan.io/address/0x00032ebef3f2dd7de04f3dd2029023c6159499ad) has no code and has sent no transaction.
- [The contract](https://etherscan.io/address/0xf769e8993f10be2fc0032863f2c63336cc21478c) holds 0 ETH, and a claim pays at most its balance.

## Reviewer notes

### Mechanism

claim (lines 183-194) checks that the hash is the signed-message hash of the caller and amount, recovers the signer with ecrecover (lines 120-164, 65-byte signatures only, low s) and requires it to equal generateCheckCover (lines 170-181), an internal pure function that returns address(0x32EBEF3F2DD7DE04F3DD2029023C6159499AD), i.e. 0x00032ebef3f2dd7de04f3dd2029023c6159499ad. Its loop does not run: k & s is 0xf692646201a0000 at entry, above 0x4e9b. The amount paid is the signed total minus what the caller claimed before, capped at the contract's balance (lines 187-193). The contract accepts ETH from anyone (lines 165-166); buyers' payments arrived through the sale contract 0x72e662fb, and one signed claim paid 14.437 ETH. The owner (an EOA with nonce 33) has only transferOwnership; no function sets the signer or withdraws ETH. Who holds the signer's key is not established; its account has never sent a transaction, so it is presumed live. At the block the contract holds 0 ETH, so the signed path is dormant until someone sends it ETH. Amended text: claimants can't make the key vouch, and nothing replaces it: unfixed third-party (patterns.md PQ-17). Rated CRITICAL: no other function sends ETH, so whatever is paid in locks for good. What an address holds today never decides the rating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claim compares only the ecrecover result (lines 160, 186).
- Ruled out: a setter or upgrade for the signer: generateCheckCover is pure and returns a constant (lines 170-181); the contract is not a proxy and the owner can only transfer ownership (lines 109-113).
- Ruled out: a failure with nobody migrating: recovery is a plain ecrecover with all gas forwarded, no fixed gas amount.
- Ruled out: a path closed for good: the signer has no code and nonce 0, and anyone can fund the contract (lines 165-166), so claims can resume.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL: buyers' ETH leaves only on the signature.

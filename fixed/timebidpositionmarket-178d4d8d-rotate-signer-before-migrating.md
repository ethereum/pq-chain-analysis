---
id: timebidpositionmarket-178d4d8d-rotate-signer-before-migrating
format: 2
title: Timebid purchases stop if the signing key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Purchases stop if the signer takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x178d4d8df85d3ea7b8305e027983b454c509a530'
  name: TimebidPositionMarket
  code: verified
  code_url: https://etherscan.io/address/0x178d4d8df85d3ea7b8305e027983b454c509a530#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4d684328b21af4bbd6d469c7adb1659a3437051c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner call setAuthorizationSigner with a new key before the current signer's account takes real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x178d4d8df85d3ea7b8305e027983b454c509a530'
  file: contracts/TimebidPositionMarket.sol
  line: 120
  has: address recoveredSigner = ECDSA.recoverCalldata(intentDigest(intent), authorization);
  says: the signature is recovered with ECDSA and no ERC-1271 path exists
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x178d4d8df85d3ea7b8305e027983b454c509a530'
  file: contracts/TimebidPositionMarket.sol
  line: 121
  has: if (recoveredSigner != authorizationSigner) revert InvalidAuthorization(recoveredSigner);
  says: the purchase reverts unless the recovered address is the stored key
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x178d4d8df85d3ea7b8305e027983b454c509a530'
  file: contracts/TimebidPositionMarket.sol
  lines:
  - 161
  - 166
  has: function setAuthorizationSigner(address newSigner) external onlyOwner {
  says: setAuthorizationSigner replaces the stored key and only the owner can call it
  for:
  - action
  - justification
  - what
- id: ownerimm
  source: '0x178d4d8df85d3ea7b8305e027983b454c509a530'
  file: contracts/TimebidPositionMarket.sol
  line: 36
  has: address public immutable owner;
  says: the owner is fixed at deployment
  for:
  - action
  - what
- id: transfer
  source: '0x178d4d8df85d3ea7b8305e027983b454c509a530'
  file: contracts/TimebidPositionMarket.sol
  line: 128
  has: usdt.safeTransferFrom(intent.buyer, intent.seller, sellerAmount);
  says: the USDT of a purchase moves from the buyer to the seller and the treasury
  for:
  - notes
- id: owner
  call: '0x178d4d8df85d3ea7b8305e027983b454c509a530'
  fn: owner()(address)
  is: '0x4d684328b21af4bbd6d469c7adb1659a3437051c'
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x4d684328b21af4bbd6d469c7adb1659a3437051c'
  is: empty
  says: the owner account holds no code
  for:
  - notes
- id: ownernonce
  nonce: '0x4d684328b21af4bbd6d469c7adb1659a3437051c'
  is: 8
  says: the owner account has sent 8 transactions
  for:
  - notes
- id: signer
  call: '0x178d4d8df85d3ea7b8305e027983b454c509a530'
  fn: authorizationSigner()(address)
  is: '0xfb43120c5dfc5130fcb733c7047b0e2e4ba05ef4'
  says: the stored key at the block
  for:
  - what
- id: signercode
  code: '0xfb43120c5dfc5130fcb733c7047b0e2e4ba05ef4'
  is: empty
  says: the stored key's account holds no code at the block
  for:
  - notes
- id: tx
  tx: '0x2895dac36cd5590c55fc8c05ff1e4c0686cd41ab87782f28bfc3d333012e9c8d'
  to: '0x178d4d8df85d3ea7b8305e027983b454c509a530'
  ok: true
  says: a call to the contract succeeded
  for:
  - evidence-2
- id: sel
  selector: '0x178d4d8df85d3ea7b8305e027983b454c509a530'
  fn: executePurchase((bytes32,bytes32,address,address,address,uint256,uint256),bytes)
  says: the contract has the function that call selected (0xccc37683)
  for:
  - evidence-2
- id: paused
  call: '0x178d4d8df85d3ea7b8305e027983b454c509a530'
  fn: paused()(bool)
  is: 'false'
  says: purchases are open
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x178d4d8df85d3ea7b8305e027983b454c509a530'
  is: '0'
  says: the contract holds no ETH
  for:
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x178d4d8df85d3ea7b8305e027983b454c509a530'
  is: '0'
  says: the contract holds no USDT
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-178d4d8d, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Timebid purchases stop if the signing key''s account moves to real code. Timebid''s position market
    completes a USDT purchase only when its stored authorization key has signed it. If that key''s account takes
    real code, its signatures stop counting and purchases revert until the owner sets a new key. An EIP-7702 delegation
    keeps working. Have the owner call setAuthorizationSigner with a new key before the current signer''s account
    takes real INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule):
    whose set to null (no check shows whose money it is).'
related: []
---

## What happens

Timebid's position market completes a USDT purchase only when its stored authorization key has signed it. If that key's account takes real code, its signatures stop counting and purchases revert until the owner sets a new key. An EIP-7702 delegation keeps working.

## Evidence

- [executePurchase](https://etherscan.io/address/0x178d4d8df85d3ea7b8305e027983b454c509a530#code) recovers the signer with ECDSA and reverts unless it equals the stored key.
- [Its one call in the last 90 days](https://etherscan.io/tx/0x2895dac36cd5590c55fc8c05ff1e4c0686cd41ab87782f28bfc3d333012e9c8d) was a purchase that went through; it is not paused and holds no funds.

## Reviewer notes

### Mechanism

executePurchase (TimebidPositionMarket.sol, lines 97-141) recovers the signer of the EIP-712 PurchaseIntent with ECDSA.recoverCalldata (line 120) and reverts unless it equals the stored authorizationSigner (line 121). Only msg.sender == intent.buyer may call, and the USDT moves from the buyer by transferFrom (lines 128-129). setAuthorizationSigner (lines 161-166) replaces the stored key; it is onlyOwner, and owner is an immutable set in the constructor (line 36, 86). At the block the owner is an account with no code and 8 transactions, the signer is an account with no code and no transactions, the contract is not paused and holds no ETH or USDT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for a signer with code: executePurchase has none (lines 120-121).
- Ruled out: A direct path without the signature: executePurchase is the only purchase function and always checks the signature.
- Ruled out: Upgrade or proxy: the address is not a proxy and has no upgrade function; only the owner can change signer and treasury.
- Ruled out: Another copy of this code: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
